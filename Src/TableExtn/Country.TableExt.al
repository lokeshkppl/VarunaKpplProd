tableextension 50180 "Country/Region Tableext" extends "Country/Region"
{
    fields
    {
        field(50000; "Country Id"; Integer)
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