pageextension 50090 "Customer List Pageext" extends "Customer List"
{
    layout
    {
        // Add changes to page layout here
        addafter(Name)
        {
            field("Customer ID"; Rec."Customer ID")
            {
                ApplicationArea = all;
            }
            field(CustActive; Rec.CustActive)
            {
                ApplicationArea = all;
            }
        }
    }



    actions
    {
        // Add changes to page actions here
    }
    // trigger OnOpenPage()
    // begin
    //     Cust.SetRange("Customer ID", 0);
    //     Cust.DeleteAll();
    // end;

    var
        myInt: Integer;
        Cust: Record Customer;
}