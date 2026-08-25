page 50004 Stg_VIL_Mst_DivisionMaster
{
    ApplicationArea = All;
    Caption = 'Stg_VIL_Mst_DivisionMaster';
    PageType = List;
    SourceTable = Stg_VIL_Mst_DivisionMaster;
    UsageCategory = Lists;
    DeleteAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(DivisionId; Rec.DivisionId)
                {
                    ToolTip = 'Specifies the value of the DivisionId field.', Comment = '%';
                }
                field("Code"; Rec."Code")
                {
                    ToolTip = 'Specifies the value of the Code field.', Comment = '%';
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
                }

                field(ACTIVEFLAG; Rec.ACTIVEFLAG)
                {
                    ToolTip = 'Specifies the value of the Blocked field.', Comment = '%';
                }

                field("Entry By"; Rec."Entry By")
                {
                    ToolTip = 'Specifies the value of the Entry By field.', Comment = '%';
                }
                field(EntryDT; Rec.EntryDT)
                {
                    ToolTip = 'Specifies the value of the EntryDT field.', Comment = '%';
                }
                field(Error; Rec.Error)
                {
                    ApplicationArea = all;
                }
                field("Error Message"; Rec."Error Message")
                {
                    ApplicationArea = all;
                }
                field("Dim Created"; Rec."Dim Created") { ApplicationArea = all; }
                field("Dim No"; Rec."Dim No")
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
            // action("Process Entry")
            // {
            //     Image = Process;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     ApplicationArea = all;
            //     trigger OnAction()
            //     var
            //         Integration: Codeunit "Staning Table Data Process";
            //     begin
            //         Integration.Stg_VIL_Mst_DivisionMaster();
            //     end;
            // }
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
                    Integration.ProcessDivisionTransaction();
                    ;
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
                    Stg_VIL_Mst_DivisionMaster: Record Stg_VIL_Mst_DivisionMaster;
                    SelectionFilterManagement: Codeunit SelectionFilterManagement;
                begin
                    CurrPage.SetSelectionFilter(Stg_VIL_Mst_DivisionMaster);
                    if Stg_VIL_Mst_DivisionMaster.FindSet() then begin
                        repeat
                            if Stg_VIL_Mst_DivisionMaster."Dim Created" then
                                Error('Reprocessing is not possible once the Dimension has been Created.');
                            if not Stg_VIL_Mst_DivisionMaster.Error then
                                Error('Please process the entries first.');
                            Stg_VIL_Mst_DivisionMaster.Error := false;
                            Stg_VIL_Mst_DivisionMaster."Error Message" := '';
                            Stg_VIL_Mst_DivisionMaster.Modify();
                        until Stg_VIL_Mst_DivisionMaster.Next() = 0;
                        Integration.ProcessDivisionTransaction();
                    end;
                    CurrPage.Update();
                end;
            }

        }
    }
}

