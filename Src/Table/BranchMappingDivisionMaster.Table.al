table 50081 "Branch Mapping Division Master"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "SR No."; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; "locId"; Code[20]) { }
        field(3; "Company Id"; Integer) { }
        field(4; "Default Company Id"; Code[20]) { }
        field(5; "Active Flag"; Boolean) { }
        field(6; CreatedBy; Code[50]) { }
        field(7; CreatedOn; DateTime) { }
        field(8; "compid"; Code[20]) { }
        field(9; LastUpdatedOn; DateTime) { }

    }

    keys
    {
        key(Key1; locId)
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