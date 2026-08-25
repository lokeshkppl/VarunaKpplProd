table 50091 "Employee Mapping Division"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "SR No."; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Emp Id"; Code[20]) { }
        field(3; "Company Id"; Text[250]) { }
        field(4; "Default Company Id"; Code[20]) { }
        field(5; "Active Flag"; Boolean) { }
        field(6; CreatedBy; Code[50]) { }
        field(7; CreatedOn; DateTime) { }
    }

    keys
    {
        key(Key1; "Emp Id", "Default Company Id")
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