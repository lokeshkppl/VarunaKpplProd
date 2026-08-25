table 50219 "City Master"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Id; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; "City Id"; Code[20]) { }
        field(3; "City Name"; Text[50]) { }
        field(4; "State Id"; Code[20]) { }
        field(5; CntrlbrId; Code[10]) { }
    }

    keys
    {
        key(Key1; Id, "City Id")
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