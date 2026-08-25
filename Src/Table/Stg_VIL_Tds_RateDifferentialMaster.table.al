table 50014 Stg_VIL_Tds_RateDiffMaster
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "PkTds Id"; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; "PAN No"; Code[20]) { }
        field(3; BusinessVolume; Decimal) { }
        field(4; RateOfTds; Decimal) { }
        field(5; "Valid From"; Date) { }
        field(6; "Valid Upto"; Date) { }
        field(7; EntryBy; Code[50]) { }
        field(8; EntryOn; DateTime) { }
        field(9; "Updated By"; Code[50]) { }
        field(10; "Updated On"; DateTime) { }
        field(11; TdsType; Text[30]) { }
        field(12; SpecifiedPerson; Text[30]) { }
        field(13; "Certificate No."; Code[20]) { }
        field(14; Error; Boolean)
        {
        }
        field(15; "Error Message"; Text[1024])
        {
        }
        field(16; "TDS Created"; Boolean) { }
        field(17; "TDS No."; Code[20]) { }
    }

    keys
    {
        key(Key1; "PkTds Id")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }
    var
        myInt: Integer;

    trigger OnInsert()
    begin
       
    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}