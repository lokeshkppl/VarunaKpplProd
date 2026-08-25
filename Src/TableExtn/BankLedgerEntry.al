tableextension 50005 MyExtension extends "Bank Account Ledger Entry"
{
    fields
    {
        // Add changes to table fields here
        field(50001; "vendor Bank Account No"; Text[30]) { }
        field(50002; "Vendor Ifsc Code"; Text[20]) { }
        field(60000; "Driver Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('DRIVER'),
                                                          Blocked = CONST(false));
        }
        field(60001; "Manual Driver Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('MANUAL DRIVER'),
                                                          Blocked = CONST(false));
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