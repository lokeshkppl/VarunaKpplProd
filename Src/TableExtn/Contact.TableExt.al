tableextension 50130 "Contact Tableext" extends Contact
{
    fields
    {
        // Add changes to table fields here
        field(50000; "Vendor Posting Group"; Code[20])
        {
            TableRelation = "Vendor Posting Group".Code;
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