tableextension 50209 "GL Account TableExt" extends "G/L Account"
{
    fields
    {
        // Add changes to table fields here
        field(50000; "Exclude From Approval"; Boolean) { }
        field(50001; "Insurance Gl"; Boolean) { }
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