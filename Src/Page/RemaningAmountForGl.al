page 50028 "Remaning Amount"
{
    PageType = List;
    ApplicationArea = All;
    Caption = 'Remaning Utility';
    Editable = true;
    DeleteAllowed = true;
    UsageCategory = Lists;
    SourceTable = 50027;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Document Type"; Rec."Document Type")
                {
                }
                field("Document No."; Rec."Document No.") { }
                field("Gl No."; Rec."Gl No.") { }
                field(Description; Rec.Description) { }
                field(Quantity; Rec.Quantity) { }
                field(Amount; Rec.Amount) { }
                field("Shortcut Dimension Code 1"; Rec."Shortcut Dimension Code 1") { }
                field("Shortcut Dimension Code 2"; Rec."Shortcut Dimension Code 2") { }
                field("Shortcut Dimension Code 3"; Rec."Shortcut Dimension Code 3") { }
                field("Budget Type"; Rec."Budget Type") { ApplicationArea = all; }

            }
        }
        area(Factboxes)
        {

        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {

                trigger OnAction()
                begin

                end;
            }
        }
    }
}