tableextension 50009 DimensionValueEXT extends "Dimension Value"
{
    fields
    {
        // Add changes to table fields here
        field(50000; "Staging Code"; Integer)
        {
            DataClassification = ToBeClassified;
            CaptionClass = Rec."Dimension Code";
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