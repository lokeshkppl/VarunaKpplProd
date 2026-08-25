tableextension 50000 "FA Setup Tableext" extends "FA Setup"
{
    fields
    {
        field(50000; "FA Movement No."; Code[20])
        {
            TableRelation = "No. Series";
        }
    }
}