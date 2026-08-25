pageextension 70070 ApplyBankAccLedgerEntries extends "Apply Bank Acc. Ledger Entries"
{
    layout
    {
        // Add changes to page layout here
        addafter("External Document No.")
        {
            field("Cheque No.";Rec."Cheque No.")
            {
                ApplicationArea = all;
            }
            field("StgCheque NO."; Rec."StgCheque NO.")
            {
                ApplicationArea = ALL;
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