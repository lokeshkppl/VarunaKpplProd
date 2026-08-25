tableextension 50700 InvPostBufferTableExt extends "Invoice Post. Buffer"
{
    fields
    {
        field(50000; IsGen; Boolean)
        {

        }
        field(50058; "Loc Rec"; Code[20]) { }
        field(50059; "Location"; Code[20]) { }
        field(50060; "Doc Type"; Code[20]) { }
        field(50062; "Vehicle No."; Code[20])
        {
            Caption = 'Vehicle No.';
        }
        field(50063; "Driver Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(50064; "Manual Driver Code"; Code[10]) { }
        field(60002; "FA Sub Class 1"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(60003; "FA Sub Class 2"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(60004; "Asset Old No."; Code[20])
        {
        }
        field(60005; "Asset Old Description"; text[50])
        {
        }
    }
}
