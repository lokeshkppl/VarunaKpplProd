page 50018 Stg_VIL_Mst_Country
{
    ApplicationArea = All;
    Caption = 'Stg_VIL_Mst_Country';
    PageType = List;
    SourceTable = Stg_VIL_Mst_Country;
    UsageCategory = Lists;
   
    DeleteAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Country Code"; Rec."Country Code")
                {
                    ToolTip = 'Specifies the value of the Country Code field.', Comment = '%';
                }
                field("Country Id"; Rec."Country Id")
                {
                    ToolTip = 'Specifies the value of the Country Id field.', Comment = '%';
                }
                field("Country Name"; Rec."Country Name")
                {
                    ToolTip = 'Specifies the value of the Country Name field.', Comment = '%';
                }
                field(EntryBy; Rec.EntryBy)
                {
                    ToolTip = 'Specifies the value of the EntryBy field.', Comment = '%';
                }
                field(EntryDate; Rec.EntryDate)
                {
                    ToolTip = 'Specifies the value of the EntryDate field.', Comment = '%';
                }
                field("Updated By"; Rec."Updated By")
                {
                    ToolTip = 'Specifies the value of the Updated By field.', Comment = '%';
                }
                field("Updated On"; Rec."Updated On")
                {
                    ToolTip = 'Specifies the value of the Updated On field.', Comment = '%';
                }
                field(Error; Rec.Error) { ApplicationArea = all; }

                field("Error Message"; Rec."Error Message") { ApplicationArea = all; }
                field("Country Created"; Rec."Country Created")
                {
                    ApplicationArea = all;
                }
                field("Country No."; Rec."Country No.")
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
                begin
                    Integration.ProcessCountryTransaction();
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

                    Stg_VIL_Mst_Country: Record Stg_VIL_Mst_Country;
                begin
                    CurrPage.SetSelectionFilter(Stg_VIL_Mst_Country);
                    if Stg_VIL_Mst_Country.FindSet() then begin
                        repeat
                            if Stg_VIL_Mst_Country."Country Created" then
                                Error('Reprocessing is not possible once the Country has been Created.');
                            if not Stg_VIL_Mst_Country.Error then
                                Error('Please process the entries first.');
                            Stg_VIL_Mst_Country.Error := false;
                            Stg_VIL_Mst_Country."Error Message" := '';
                            Stg_VIL_Mst_Country.Modify();
                        until Stg_VIL_Mst_Country.Next() = 0;
                        Integration.ProcessCountryTransaction();
                    end;
                    CurrPage.Update();
                end;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        UpdatedBy := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec."Updated By");
        if Rec_userMaster.FindFirst() then begin
            UpdatedBy := Rec_userMaster.Name;
        end;
        EntryByName := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec.EntryBy);
        if Rec_userMaster.FindFirst() then begin
            EntryByName := Rec_userMaster.Name;
        end;
    end;

    var
        UpdatedBy: Text[100];
        EntryByName: Text[100];
        Rec_userMaster: Record "User Master";
}




