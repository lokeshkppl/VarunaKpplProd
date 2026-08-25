tableextension 70051 CustLedgerEntryTableExt extends "Cust. Ledger Entry"
{
    fields
    {
        field(50000; "Advance Payment"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        // field(50001; "LUT No."; Code[20])
        // {
        //     DataClassification = ToBeClassified;
        // }

        field(70002; "Bank Clearing Date"; Date)
        {
            DataClassification = ToBeClassified;
        }


        field(50004; "UTR No."; Code[30])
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