pageextension 50354 GSTledgerLedger extends "GST Ledger Entry"
{
    layout
    {
        addafter("Entry No.")
        {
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