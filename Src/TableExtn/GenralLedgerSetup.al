tableextension 50011 GeneralLedgerSetupEXT extends "General Ledger Setup"
{
    fields
    {
        // Add changes to table fields here
        field(50000; "IBT Raise Cr. Account"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "G/L Account"."No." where("Account Type" = const(Posting), Blocked = const(false));
        }
        field(50001; "IBT Raise Dr. Account"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "G/L Account"."No." where("Account Type" = const(Posting), Blocked = const(false));
        }
        field(50002; "Acknowledgement Vouch. Account"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "G/L Account"."No." where("Account Type" = const(Posting), Blocked = const(false));
        }
        field(50003; Token; Text[350]) { }
        field(50004; "ORM G/L Account Cr."; Code[20])
        {

            TableRelation = "G/L Account"."No." where(Blocked = const(false));
        }
        field(50075; "Staff intrest Debit"; Code[20])
        {
            TableRelation = "G/L Account"."No." where(Blocked = const(false));
        }
        field(50076; "Staff intrest Credit"; Code[20])
        {
            TableRelation = "G/L Account"."No." where(Blocked = const(false));
        }
    }

    keys
    {

    }

    fieldgroups
    {

    }

    var
        myInt: Integer;
}