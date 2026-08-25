page 50009 Stg_BranchMappingDivision
{
    ApplicationArea = All;
    Caption = 'Stg_BranchMappingDivision';
    PageType = List;
    SourceTable = Stg_BranchMappingDivision;
    UsageCategory = Lists;
    
    DeleteAllowed = false;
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
                field(Error; Rec.Error) { }
                field("Error Message"; Rec."Error Message") { }
                field("Branch Created"; Rec."Branch Created")
                {
                    ApplicationArea = all;
                }
                field("Branch No."; Rec."Branch No.")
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
                    Integration.ProcessBranchMappingTransaction();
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
                    Stg_BranchMappingDivision: Record "Stg_BranchMappingDivision";
                begin
                    CurrPage.SetSelectionFilter(Stg_BranchMappingDivision);
                    if Stg_BranchMappingDivision.FindSet() then begin
                        repeat
                            if Stg_BranchMappingDivision."Branch Created" then
                                Error('Reprocessing is not possible once the Branch has been Created.');
                            if not Stg_BranchMappingDivision.Error then
                                Error('Please process the entries first.');
                            Stg_BranchMappingDivision.Error := false;
                            Stg_BranchMappingDivision."Error Message" := '';
                            Stg_BranchMappingDivision.Modify();
                        until Stg_BranchMappingDivision.Next() = 0;
                        Integration.ProcessBranchMappingTransaction();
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
        Evaluate(Zoneid, Rec."Company Id");
        if (Rec."Company Id" <> '') AND (Rec."Company Id" <> '0') then
            Rec_DimValue.SetRange("Dimension Code", 'DIVISION');
        Rec_DimValue.SetRange("Staging Code", Branchid);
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


