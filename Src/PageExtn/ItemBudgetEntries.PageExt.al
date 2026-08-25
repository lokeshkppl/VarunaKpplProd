pageextension 50211 "Item Budget Entries PageExt" extends "Item Budget Entries"
{
    layout
    {
        // Add changes to page layout here
        addafter("Entry No.")
        {
            field(Status; Rec.Status)
            {
                ApplicationArea = Basic;
                Editable = false;
            }
            field("Purchase Group"; Rec."Purchase Group")
            {
                ApplicationArea = Basic;
            }
            field("Budget Approver ID"; Rec."Budget Approver ID")
            {
                ApplicationArea = Basic;
            }
            field("Version No."; Rec."Version No.")
            {
                ApplicationArea = Basic;
                Style = Unfavorable;
                StyleExpr = true;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}