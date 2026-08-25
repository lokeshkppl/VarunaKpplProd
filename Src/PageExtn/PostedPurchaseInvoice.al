pageextension 50005 MyExtension extends "Posted Purchase Invoice"
{
    Editable = false;
    layout
    {
        // Add changes to page layout here
        addafter("Bill of Entry No.")
        {
            field("Bill Submitted By"; Rec."Bill Submitted By") { ApplicationArea = all; }
            field("Bill Receiving Date"; Rec."Bill Receiving Date") { ApplicationArea = all; }
            field("Bill Received By"; Rec."Bill Received By") { ApplicationArea = all; }
            field("Bill Submission Date"; Rec."Bill Submission Date") { ApplicationArea = all; }

            field("Paid Amount"; Rec."Paid Amount") { ApplicationArea = all; }
            field("Invoice Posting Date"; Rec."Invoice Posting Date") { ApplicationArea = all; }
            field(Type1; Rec.Type) { ApplicationArea = all; Editable = false; }
            field("Driver Code"; Rec."Driver Code")
            {
                ApplicationArea = all;
            }
            field("Manual Driver Code"; Rec."Manual Driver Code")
            {
                ApplicationArea = all;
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