table 50045 "Sub Group- 1"
{
    DataClassification = ToBeClassified;
    LookupPageId = "Sub Group- 1";
    DrillDownPageId = "Sub Group- 1";
    fields
    {
        field(1; "Code"; Code[30])
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Sub Class"; Code[10])
        {
            TableRelation = "FA Subclass";
        }
    }

    keys
    {
        key(Key1; Code,"Sub Class")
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