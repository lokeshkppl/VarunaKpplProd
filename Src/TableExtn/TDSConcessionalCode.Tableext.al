tableextension 50095 "TDS Concessional Code Tableext" extends "TDS Concessional Code"
{
    fields
    {
        // Add changes to table fields here
        field(50000; "PkTds Id"; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(50001; "PAN No"; Code[20]) { }
        field(50002; BusinessVolume; Decimal) { }
        field(50003; RateOfTds; Decimal) { }
        field(50004; TdsType; Text[30]) { }
        field(50005; SpecifiedPerson; Text[30]) { }
        field(50006; EntryBy; Code[50]) { }
        field(50007; EntryOn; DateTime) { }
        field(50008; "Updated By"; Code[50]) { }
        field(50009; "Updated On"; DateTime) { }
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