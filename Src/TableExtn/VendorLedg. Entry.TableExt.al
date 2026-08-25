tableextension 50091 "dvndorledgerEntry" extends "Vendor Ledger Entry"
{
    fields
    {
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