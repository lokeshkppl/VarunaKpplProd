tableextension 70099 Bank_Acc_Recon_LineExt extends "Bank Acc. Reconciliation Line"
{
    fields
    {
        field(50000; "Bank Clearing Date"; Date)
        {
            DataClassification = ToBeClassified;
        }

        field(50001; "UTR No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        //field(50002; "StgCheque NO."; Code[20]) { }

    }

}