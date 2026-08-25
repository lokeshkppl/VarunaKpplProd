table 50112 "General Master"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Gen ID"; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Code ID"; Code[20]) { }
        field(3; "Code Type"; Code[20]) { }
        field(4; "Code Description"; Text[250]) { }
        field(11; IsActive; Boolean) { }
        field(5; "Status Code"; Code[10]) { }
        field(6; "Entry By"; Code[50]) { }
        field(7; "Date And Time"; DateTime) { }
        field(8; LastUpdatedBy; Code[50]) { }
        field(9; LastUpdatedDate; DateTime) { }
        field(10; CodeAccess; Text[10]) { }

    }

    keys
    {
        key(Key1; "Gen ID")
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