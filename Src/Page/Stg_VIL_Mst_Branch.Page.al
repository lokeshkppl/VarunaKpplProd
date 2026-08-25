page 50015 Stg_VIL_Mst_Branch
{
    ApplicationArea = All;
    Caption = 'Stg_VIL_Mst_Branch';
    PageType = List;
    SourceTable = Stg_VIL_Mst_Branch;
    UsageCategory = Lists;

    DeleteAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Loc Id"; Rec."Loc Id")
                {
                    ToolTip = 'Specifies the value of the Loc Id field.', Comment = '%';
                }
                field("Loc Code"; Rec."Loc Code")
                {
                    ToolTip = 'Specifies the value of the Loc Code field.', Comment = '%';
                }
                field("Loc Name"; Rec."Loc Name")
                {
                    ToolTip = 'Specifies the value of the Loc Name field.', Comment = '%';

                }
                //field(Loc_Level; Rec.Loc_Level) { ApplicationArea = all; }
                //field("Report_Level	"; Rec."Report_Level	") { ApplicationArea = all; }

                field(ActiveFlag; Rec.ActiveFlag)
                {
                    ToolTip = 'Specifies the value of the ActiveFlag field.', Comment = '%';
                }
                field(BilledAt; Rec.BilledAt)
                {
                    ToolTip = 'Specifies the value of the BilledAt field.', Comment = '%';
                }
                field("Contact No."; Rec."Contact No.")
                {
                    ToolTip = 'Specifies the value of the Contact No. field.', Comment = '%';
                }
                field("Devision Code"; Rec."Devision Code")
                {
                    ToolTip = 'Specifies the value of the Devision Code field.', Comment = '%';
                }
                field(DimName; DimName)//alka
                {
                    ApplicationArea = all;
                }
                field("E-mail ID"; Rec."E-mail ID")
                {
                    ToolTip = 'Specifies the value of the E-mail ID field.', Comment = '%';
                }
                field(Gstin; Rec.Gstin)
                {
                    ToolTip = 'Specifies the value of the Gstin field.', Comment = '%';
                }

                field(LocAddr; Rec.LocAddr)
                {
                    ToolTip = 'Specifies the value of the LocAddr field.', Comment = '%';
                }
                field(LocAddr1; Rec.LocAddr1)
                {
                    ToolTip = 'Specifies the value of the LocAddr1 field.', Comment = '%';
                }
                field(LocAddr2; Rec.LocAddr2)
                {
                    ToolTip = 'Specifies the value of the LocAddr2 field.', Comment = '%';
                }
                field(LocCityId; Rec.LocCityId)
                {
                    ToolTip = 'Specifies the value of the LocCityId field.', Comment = '%';
                }
                field(CityName; CityName)//alka
                {
                    ApplicationArea = all;
                }
                field(LocPincode; Rec.LocPincode)
                {
                    ToolTip = 'Specifies the value of the LocPincode field.', Comment = '%';
                }
                field(LocStateId; Rec.LocStateId)
                {
                    ToolTip = 'Specifies the value of the LocStateId field.', Comment = '%';
                }
                field(Statename; Statename)//alka
                {
                    ApplicationArea = all;
                }
                field(Report_Loc; Rec.Report_Loc)
                {
                    ToolTip = 'Specifies the value of the Report_Loc field.', Comment = '%';
                }
                field(LocName; LocName)//alka
                {
                    ApplicationArea = all;
                    Caption = 'Report Location Name';
                }

                field("Updated By"; Rec."Updated By")
                {
                    ToolTip = 'Specifies the value of the Updated By field.', Comment = '%';
                }
                field(UpdatedBy; UpdatedBy)//alka
                {
                    ApplicationArea = all;
                }
                field("Updated On"; Rec."Updated On")
                {
                    ToolTip = 'Specifies the value of the Updated On field.', Comment = '%';
                }
                field(Zone_ID; Rec.Zone_ID)
                {
                    ToolTip = 'Specifies the value of the Zone_ID field.', Comment = '%';
                }
                field(ZoneName; ZoneName)//alka
                {
                    ApplicationArea = all;
                }
                field(Processed; Rec.Processed)
                {
                    ApplicationArea = all;
                }
                field(Level_Id; Rec.Level_Id) { }
                field(ReportLevel_Id; Rec.ReportLevel_Id) { }
                field(MaximumATH; Rec.MaximumATH) { }
                field(Error; Rec.Error) { }
                field("Error Message"; Rec."Error Message") { }
                field("Loc Created"; Rec."Loc Created")
                {
                    ApplicationArea = all;
                }
                field("Location No."; Rec."Location No.")
                {
                    ApplicationArea = all;
                }
                field("TAN_No."; Rec."TAN No.")
                {
                    ApplicationArea = all;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Process Entry")
            {
                Image = Process;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                var
                    Integration: Codeunit "Staning Table Data Process";
                    Stg_VIL_Mst_Branch: Record Stg_VIL_Mst_Branch;
                begin

                    Integration.ProcessBranchTransaction();
                end;

            }
            action("Re-Process Entry")
            {
                Image = Replan;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                var
                    Integration: Codeunit "Staning Table Data Process";
                    Stg_VIL_Mst_Branch: Record Stg_VIL_Mst_Branch;
                    Stg_VIL_Mst_Branch1: Record Stg_VIL_Mst_Branch;

                begin
                    CurrPage.SetSelectionFilter(Stg_VIL_Mst_Branch);
                    if Stg_VIL_Mst_Branch.FindSet() then begin
                        repeat
                            if Stg_VIL_Mst_Branch."Loc Created" then
                                Error('Reprocessing is not possible once the Location has been Created.');
                            if not Stg_VIL_Mst_Branch.Error then
                                Error('Please process the entries first.');
                            Stg_VIL_Mst_Branch.Error := false;
                            Stg_VIL_Mst_Branch."Error Message" := '';
                            Stg_VIL_Mst_Branch.Modify();
                        until Stg_VIL_Mst_Branch.Next() = 0;
                        Integration.ProcessBranchTransaction();
                    end;
                    CurrPage.Update();
                end;
            }
        }
    }
    trigger OnAfterGetRecord()
    var
        Branchid: Integer;
        Zoneid: Integer;
        Locid: Integer;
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

        Statename := '';
        Rec_State.Reset();
        Rec_State.SetRange(Code, Rec.LocStateId);
        if Rec_State.FindFirst() then begin
            if (Rec.LocStateId <> '0') AND (Rec.LocStateId <> '') then
                Statename := Rec_State.Description;
        end;

        LocName := '';
        Rec_Stg_VIL_Mst_Branch.Reset();
        Rec_Stg_VIL_Mst_Branch.SetRange("Loc Id", Rec."Loc Id");
        if Rec_Stg_VIL_Mst_Branch.FindFirst() then begin
            if Rec_Stg_VIL_Mst_Branch1.Get(Rec_Stg_VIL_Mst_Branch.Report_Loc) then
                LocName := Rec_Stg_VIL_Mst_Branch1."Loc Name";
        end;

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
}

