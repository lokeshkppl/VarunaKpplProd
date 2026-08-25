table 50216 "User Master"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Id; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; "User Id"; Code[20]) { }
        field(3; "Branch Id"; Integer) { }
        field(4; Name; Text[100]) { }
        field(5; "Emp Id"; Code[20]) { }
        field(6; "Phone No"; Text[30]) { }
        field(7; Status; Text[30]) { }
        field(8; "EntryBy"; Code[50]) { }
        field(9; "EntryDate"; DateTime) { }
        field(10; LastUpdatedBy; Code[50]) { }
        field(11; LastUpdatedDate; DateTime) { }
        field(12; Gender; Text[20]) { }
        field(13; DOJ_ORG; DateTime) { }
        field(14; EmistID; Code[20]) { }
    }

    keys
    {
        key(Key1; "User Id")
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