tableextension 70005 TableExtUserSetup extends "User Setup"
{
    fields
    {
        field(70001; "High Bank Transaction"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70002; "Payment Permission"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        // Add changes to table fields here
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