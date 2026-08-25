tableextension 70048 VendorLedgerEntryTblExt extends "Vendor Ledger Entry"
{
    fields
    {
        field(50000; "Your Reference"; Text[35])
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Cancelled Status"; Option)
        {
            OptionMembers = " ",Original,Reversal;
        }
        field(50002; "Bank Clearing Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "UTR No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }

    }

}