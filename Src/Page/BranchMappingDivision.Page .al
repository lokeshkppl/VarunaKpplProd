page 50081 "Branch Mapping Division Master"
{
    ApplicationArea = All;
    Caption = 'Branch Mapping Division Master';
    PageType = List;
    SourceTable = "Branch Mapping Division Master";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("SR No."; Rec."SR No.")
                {
                    ToolTip = 'Specifies the value of the SR No. field.', Comment = '%';
                }
                field(compid; Rec.compid)
                {
                    ToolTip = 'Specifies the value of the compid field.', Comment = '%';
                }
                field(locId; Rec.locId)
                {
                    ToolTip = 'Specifies the value of the locId field.', Comment = '%';
                    trigger OnDrillDown()
                    var
                        rec_Loc: Record Location;
                        GetLocID: Integer;
                    begin
                        rec_Loc.Reset();
                        Evaluate(GetLocID, Rec.locId);
                        rec_Loc.SetRange("Loc Id", GetLocID);
                        if Page.RunModal(Page::"Location Card", rec_Loc) = Action::LookupOK then
                            Rec.locId := Format(rec_Loc."Loc Id");
                    end;
                }
                field(LocName; LocName)//alka
                {
                    ApplicationArea = all;
                }
                field("Active Flag"; Rec."Active Flag")
                {
                    ToolTip = 'Specifies the value of the Active Flag field.', Comment = '%';
                }
                field("Company Id"; Rec."Company Id")
                {
                    ToolTip = 'Specifies the value of the Company Id field.', Comment = '%';
                    trigger OnDrillDown()
                    var
                        Dimval: Record "Dimension Value";
                        getCompId: Integer;
                    begin
                        Dimval.Reset();
                        Dimval.SetRange("Dimension Code", 'DIVISION');
                        // Evaluate(getCompId, Rec."Company Id");
                        Dimval.SetRange("Staging Code", Rec."Company Id");
                        if Page.RunModal(Page::"Dimension Values", Dimval) = Action::LookupOK then
                            Rec."Company Id" := Dimval."Staging Code";
                    end;
                }
                field(DimName; DimName)//alka
                {
                    ApplicationArea = all;
                }
                field(CreatedBy; Rec.CreatedBy)
                {
                    ToolTip = 'Specifies the value of the CreatedBy field.', Comment = '%';
                }
                field(CreatedByName; CreatedByName)//alka
                {
                    ApplicationArea = all;
                }
                field(CreatedOn; Rec.CreatedOn)
                {
                    ToolTip = 'Specifies the value of the CreatedOn field.', Comment = '%';
                }
                field("Default Company Id"; Rec."Default Company Id")
                {
                    ToolTip = 'Specifies the value of the Default Company Id field.', Comment = '%';
                }
                field(LastUpdatedOn; Rec.LastUpdatedOn)
                {
                    ToolTip = 'Specifies the value of the LastUpdatedOn field.', Comment = '%';
                }
            }
        }
    }
    actions
    {

    }
    trigger OnAfterGetRecord()
    var
        Branchid: Integer;
        Zoneid: Integer;
    begin
        LocName := '';
        Rec_Loc.Reset();
        Evaluate(Branchid, Rec.locId);
        if (Rec.locId <> '0') and (Rec.locId <> '') then
            Rec_Loc.SetRange("Loc Id", Branchid);
        if Rec_Loc.FindFirst() then begin
            LocName := Rec_Loc.Name;
        end;

        DimName := '';
        Rec_DimValue.Reset();
        //Evaluate(Zoneid, Rec."Company Id");
        // if (Rec."Company Id" <> '') AND (Rec."Company Id" <> '0') then
        Rec_DimValue.SetRange("Dimension Code", 'DIVISION');
        Rec_DimValue.SetRange("Staging Code", Rec."Company Id");
        if Rec_DimValue.FindFirst() then begin
            DimName := Rec_DimValue.Name;
        end;


        CreatedByName := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec.CreatedBy);
        if Rec_userMaster.FindFirst() then begin
            CreatedByName := Rec_userMaster.Name;
        end;
    end;

    var
        Rec_DimValue: Record "Dimension Value";
        DimName: Text;

        Rec_Loc: Record Location;
        LocName: Text;
        CreatedByName: Text[100];
        Rec_userMaster: Record "User Master";

}



