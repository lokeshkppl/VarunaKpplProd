table 50223 "Customer Group"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Group ID"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Group Code"; Code[10]) { }
        field(3; "Group Name"; Text[100]) { }
        field(4; Active; Boolean) { }
        field(5; "User ID"; Code[50]) { }
        field(6; "Date & Time"; DateTime) { }
        field(7; "Is Main Group"; Boolean) { }
        field(8; "Main Grp Code"; Code[100]) { }
        field(9; Updated; Boolean) { }
       

    }

    keys
    {
        key(Key1; "Group Code")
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