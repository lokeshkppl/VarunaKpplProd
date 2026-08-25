pageextension 50021 UpdateReferenceInvoiceNoEXT extends "Update Reference Invoice No"
{
    layout
    {
        // Add changes to page layout here
        addafter("Reference Invoice Nos.")
        {
            field("Alternate Invoice No"; Rec."Alternate Invoice No") { ApplicationArea = all; }
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}