pageextension 50016 PostedPurchaseReceiptsEXT extends "Posted Purchase Receipts"
{
    Editable = false;
    layout
    {
        // Add changes to page layout here
        addafter("No.")
        {
            field("Order No."; Rec."Order No.") { ApplicationArea = all; }
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}