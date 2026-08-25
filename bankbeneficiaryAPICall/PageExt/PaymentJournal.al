pageextension 70004 PaymentJournalEXT extends "Payment Journal"
{
    layout
    {
        // Add changes to page layout here
        addafter(Amount)
        {
            field("UTR No."; Rec."UTR No.") { ApplicationArea = all; }
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}