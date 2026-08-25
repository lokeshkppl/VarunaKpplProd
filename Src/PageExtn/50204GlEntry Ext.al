pageextension 50204 GLEntryExt extends "General Ledger Entries"
{
    layout
    {
        addafter("External Document No.")
        {
            field("Vehicle No."; Rec."Vehicle No.")
            {
                ApplicationArea = all;
            }

        }
    }

    actions
    {
        // Add changes to page actions here
        modify(ReverseTransaction)
        { Visible = false; }
    }

    var
        myInt: Integer;
}