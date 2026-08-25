pageextension 50002 "Location Pageext" extends "Location Card"
{
    Editable = true;
    layout
    {
        // Add changes to page layout here
        addafter(Name)
        {
            field("Loc Id"; Rec."Loc Id")
            {
                ApplicationArea = all;
            }
            field("Report Location"; Rec."Report Location")
            {
                ApplicationArea = all;
            }
            field(LocName; LocName)//alka
            {
                ApplicationArea = all;
                Editable = false;
                Caption = 'Report Location Name';
            }

            field(LocAdd2; Rec.LocAdd2)
            {
                ApplicationArea = all;
            }
            field(LocCityId; Rec.LocCityId)
            {
                ApplicationArea = all;
            }
            field(CityName; CityName)//alka
            {
                ApplicationArea = all;
            }
            field(ActiveFlag; Rec.ActiveFlag) { ApplicationArea = all; }
            field(BilledAt; Rec.BilledAt) { ApplicationArea = all; }
            field(Zone_ID; Rec.Zone_ID)
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                    StgBranch: Record Stg_VIL_Mst_Branch;
                    StgZone: Record "Dimension Value";
                    GetID: Integer;
                begin
                    if StgBranch.Get(Rec."Loc Id") then begin
                        if StgBranch.Zone_ID <> '' then
                            Evaluate(GetID, StgBranch.Zone_ID);
                        StgZone.SetRange("Staging Code", GetID);
                        if Page.RunModal(Page::"Dimension Value List", StgZone) = Action::LookupOK then
                            Rec.Zone_ID := Format(StgZone."Staging Code");
                    end;
                end;
            }
            field(ZoneName; ZoneName)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Devision Code"; Rec."Devision Code")
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                    StgBranch: Record Stg_VIL_Mst_Branch;
                    StgDivison: Record "Dimension Value";
                    GetID: Integer;
                begin
                    if StgBranch.Get(Rec."Loc Id", Rec.Code) then begin
                        if StgBranch."Devision Code" <> '' then
                            Evaluate(GetID, StgBranch."Devision Code");
                        StgDivison.SetRange("Staging Code", GetID);
                        if Page.RunModal(Page::"Dimension Value List", StgDivison) = Action::LookupOK then
                            Rec."Devision Code" := Format(StgDivison."Staging Code");
                    end;
                end;
            }
            field(DimName; DimName)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Updated By"; Rec."Updated By")
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                    StgBranch: Record Stg_VIL_Mst_Branch;
                    Stg_VIL_Mst_Users: Record Stg_VIL_Mst_Users;
                begin
                    if StgBranch.Get(Rec."Loc Id", Rec.Code) then begin
                        Stg_VIL_Mst_Users.SetRange("User Id", StgBranch."Updated By");
                        if Page.RunModal(Page::Stg_VIL_Mst_Users, Stg_VIL_Mst_Users) = Action::LookupOK then
                            Rec."Updated By" := Stg_VIL_Mst_Users."User Id"
                    end;
                end;
            }
            field(UpdatedBy; UpdatedBy)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Updated On"; Rec."Updated On") { ApplicationArea = all; }
            field("Petty Cash G/L Account No."; Rec."Petty Cash G/L Account No.")
            {
                ApplicationArea = all;
                TableRelation = "G/L Account";
            }

        }
    }

    actions
    {
        // Add changes to page actions here
    }

    trigger OnAfterGetRecord()
    var
        Branchid: Integer;
        Zoneid: Integer;
        Locid: Integer;
        Repid: Integer;
    begin
        DimName := '';
        Rec_DimValue.Reset();
        if (Rec."Devision Code" <> '') AND (Rec."Devision Code" <> '0') then
            Evaluate(Branchid, Rec."Devision Code");
        Rec_DimValue.SetRange("Dimension Code", 'DIVISION');
        Rec_DimValue.SetRange("Staging Code", Branchid);
        if Rec_DimValue.FindFirst() then begin
            DimName := Rec_DimValue.Name;
        end;

        CityName := '';
        Rec_SubCity.Reset();
        Rec_SubCity.SetRange(SubCityID, Rec.LocCityId);
        if Rec_SubCity.FindFirst() then begin
            CityName := Rec_SubCity."City Name";
        end;

        // Statename := '';
        // Rec_State.Reset();
        // Rec_State.SetRange(Code, Rec."Loc Id");
        // if Rec_State.FindFirst() then begin
        //     if (Rec.LocStateId <> '0') AND (Rec.LocStateId <> '') then
        //         Statename := Rec_State.Description;
        // end;

        // LocName := '';
        // Rec_Stg_VIL_Mst_Branch.Reset();
        // Rec_Stg_VIL_Mst_Branch.SetRange("Loc Id", Rec."Loc Id");//632
        // if Rec_Stg_VIL_Mst_Branch.FindFirst() then begin
        //     if Rec_Stg_VIL_Mst_Branch1.Get(Rec_Stg_VIL_Mst_Branch.Report_Loc) then
        //         LocName := Rec_Stg_VIL_Mst_Branch1."Loc Name";
        // end;

        LocName := '';
        if LocIDRec.Get(Rec."Loc Id") then//632
            if RepLocRec.Get(LocIDRec.Report_Loc) then//672
                LocName := RepLocRec."Loc Name";

        UpdatedBy := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec."Updated By");
        if Rec_userMaster.FindFirst() then begin
            UpdatedBy := Rec_userMaster.Name;
        end;

        ZoneName := '';
        Rec_DimValue.Reset();
        if (Rec.Zone_ID <> '') AND (Rec.Zone_ID <> '0') then
            Evaluate(Zoneid, Rec.Zone_ID);
        Rec_DimValue.SetRange("Dimension Code", 'ZONE');
        Rec_DimValue.SetRange("Staging Code", Zoneid);
        if Rec_DimValue.FindFirst() then begin
            ZoneName := Rec_DimValue.Name;
        end;
    end;

    var
        Rec_DimValue: Record "Dimension Value";
        DimName: Text;
        Rec_SubCity: Record Stg_VIL_Mst_SubCity;
        CityName: Text[100];
        Statename: Text[100];
        Rec_State: Record State;
        Rec_Stg_VIL_Mst_Branch: Record Stg_VIL_Mst_Branch;
        Rec_Stg_VIL_Mst_Branch1: Record Stg_VIL_Mst_Branch;
        LocName: Text;
        UpdatedBy: Text[100];
        Rec_userMaster: Record "User Master";
        ZoneName: Text;
        LocIDRec: Record Stg_VIL_Mst_Branch;
        RepLocRec: Record Stg_VIL_Mst_Branch;
}

