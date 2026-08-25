tableextension 50012 OrderAddressEXT extends "Order Address"
{
    fields
    {
        // Add changes to table fields here
        field(50000; "Active"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Address 3"; Text[200])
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