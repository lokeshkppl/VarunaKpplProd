tableextension 50013 ReferenceInvoiceNoEXT extends "Reference Invoice No."
{
    fields
    {
        // Add changes to table fields here
        field(50000; "Alternate Invoice No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
    }
    
    keys
    {
        // Add changes to keys here
    }
    
    fieldgroups
    {
        // Add changes to field groups here
    }
    
    var
        myInt: Integer;
}