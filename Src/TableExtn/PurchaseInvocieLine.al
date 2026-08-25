tableextension 50001 PurchInvoiceLine extends "Purch. Inv. Line"
{
    fields
    {
        // Add changes to table fields here
        field(50503; "Reimbursable"; Option)
        {
            OptionMembers = " ",,Yes,No;
        }
        field(50504; "Shortcut Dimension 3 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50008; "IsGen"; Boolean) { }
        field(50059; "Doc Type"; Code[20]) { }
        field(50060; "Vehicle No."; Code[20])
        { }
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