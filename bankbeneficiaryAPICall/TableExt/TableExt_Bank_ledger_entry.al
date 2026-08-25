tableextension 70004 BankLedgerEntryTableExt extends "Bank Account Ledger Entry"
{
    fields
    {
        // Add changes to table fields here
        field(70001; "UTR No."; Text[40])
        {
            DataClassification = ToBeClassified;
        }
        field(70002; "Bank Clearing Date"; Date)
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