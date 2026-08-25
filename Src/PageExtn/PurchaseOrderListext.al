pageextension 50004 PurchaseOrderListExt extends "Purchase Order List"
{
    layout
    {
        // Add changes to page layout here
        addafter(Amount)
        {
            field("MSME No."; Rec."MSME No.") { ApplicationArea = all; }

            field(MSME; Rec.MSME) { ApplicationArea = all; }
        }
    }

    actions
    {
        // Add changes to page actions here

    }


    var
        myInt: Integer;

   
}