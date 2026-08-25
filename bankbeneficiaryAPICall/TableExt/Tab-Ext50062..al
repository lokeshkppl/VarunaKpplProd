namespace AgricoDevelopmentSandboxTill.AgricoDevelopmentSandboxTill;

using Microsoft.Bank.Reconciliation;

tableextension 70062 "AB" extends "Ledger Entry Matching Buffer"
{
    fields
    {
        field(50000; "UTR No"; Text[30])
        {
            Caption = '';
            DataClassification = ToBeClassified;
        }
        field(50001; "StgCheque NO."; Code[50]) { }
    }
}
