namespace VarunaBranchMasterDevelopment.VarunaBranchMasterDevelopment;

page 50035 "FA_Audit List"
{
    // ApplicationArea = All;
    Caption = 'FA Audit List';
    PageType = List;
    SourceTable = FA_Audit_custom_record;
    // UsageCategory = Lists;

    CardPageId = "FA Audit Card";
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(EntryNo; Rec.EntryNo)
                {
                    ToolTip = 'Specifies the value of the EntryNo field.', Comment = '%';
                }
                field("Audit Date"; Rec."Audit Date")
                {
                    ToolTip = 'Specifies the value of the Audit Date field.', Comment = '%';
                }

                field("FA Audited"; Rec."FA Audited")
                {
                    ToolTip = 'Specifies the value of the FA Audited field.', Comment = '%';
                }
                field("FA Audited By"; Rec."FA Audited By")
                {
                    ToolTip = 'Specifies the value of the FA Audited By field.', Comment = '%';
                }
                field("FA Audited Date"; Rec."FA Audited Date")
                {
                    ToolTip = 'Specifies the value of the FA Audited Date field.', Comment = '%';
                }
                field("FA Location"; Rec."FA Location")
                {
                    ToolTip = 'Specifies the value of the FA Location field.', Comment = '%';
                }
                field("FA No."; Rec."FA No.")
                {
                    ToolTip = 'Specifies the value of the FA No. field.', Comment = '%';
                }
                field("FA Remarks"; Rec."FA Remarks")
                {
                    ToolTip = 'Specifies the value of the FA Remarks field.', Comment = '%';
                }
                field("FA Status"; Rec."FA Status")
                {
                    ToolTip = 'Specifies the value of the FA Status field.', Comment = '%';
                }
                field("Responsible Employee"; Rec."Responsible Employee")
                {
                    ToolTip = 'Specifies the value of the Responsible Employee field.', Comment = '%';
                }
            }
        }
    }
}
