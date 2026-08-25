table 50046 "Sub Group- 2"
{
    DataClassification = ToBeClassified;
    LookupPageId = "Sub Group- 2";
    DrillDownPageId = "Sub Group- 2";
    fields
    {
        field(1; "Parent Code"; Code[30])
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Code"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Parent Code", Code)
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