namespace AgricoDevelopmentSandboxTill.AgricoDevelopmentSandboxTill;

using Microsoft.Bank.Reconciliation;

tableextension 70063 abc extends "Bank Statement Matching Buffer"
{
    fields
    {
        field(50000; "UTR"; Boolean)
        {
            Caption = '';
            DataClassification = ToBeClassified;
        }
        field(50001; "UTR Score"; Integer)
        {
            Caption = '';
            DataClassification = ToBeClassified;
        }

    }
}
