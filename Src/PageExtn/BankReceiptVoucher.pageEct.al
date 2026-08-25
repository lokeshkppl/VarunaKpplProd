pageextension 50395 BankReceiptVoucher extends "Bank Receipt Voucher"
{
    layout
    {
        addafter("Shortcut Dimension 2 Code")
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