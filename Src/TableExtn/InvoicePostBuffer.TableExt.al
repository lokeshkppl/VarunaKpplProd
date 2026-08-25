tableextension 50015 InvoicePostBufferTableExt extends "Invoice Posting Buffer"
{
    fields
    {
        field(50000; IsGen; Boolean)
        {

        }
        field(50063; "Driver Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(50064; "Manual Driver Code"; Code[10]) { }
    }
}
