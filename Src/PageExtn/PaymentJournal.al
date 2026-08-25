pageextension 50018 PaymentJornalEXT extends "Business Manager Role Center"
{

    layout
    {
        // Add changes to page layout here

    }

    actions
    {
        // Add changes to page actions here
        modify(PaymentJournals)
        {
            Visible = false;
        }
    }

    var
        myInt: Integer;
}