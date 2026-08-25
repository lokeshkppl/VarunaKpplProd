tableextension 50330 "Tds Section TableExt" extends "TDS Section"
{
    fields
    {
        // Add changes to table fields here
        field(50000; "Threshold Amount"; Decimal) { }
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