page 50298 "Darwin Salary Setup"
{
    ApplicationArea = All;
    Caption = 'Darwin Salary Setup';
    PageType = List;
    SourceTable = "Darwin Salary Setup";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Component; Rec.Component)
                {
                    ApplicationArea = all;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = ALL;
                }
                field("G/L Accounts"; Rec."G/L Accounts")
                {
                    ToolTip = 'Specifies the value of the G/L Accounts field.', Comment = '%';
                }

                field("Transaction Type (Dr. / Cr.)"; Rec."Transaction Type (Dr. / Cr.)")
                {
                    ToolTip = 'Specifies the value of the Transaction Type (Dr. / Cr.) field.', Comment = '%';
                }
                field(Consolidation; Rec.Consolidation)
                {
                    ToolTip = 'Specifies the value of the Consolidation field.', Comment = '%';
                }
                field("Basis of Consolidation"; Rec."Basis of Consolidation")
                {
                    ToolTip = 'Specifies the value of the Basis of Consolidation field.', Comment = '%';
                }

            }
        }
    }
}
