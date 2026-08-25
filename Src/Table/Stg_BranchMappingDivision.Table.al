table 50009 Stg_BranchMappingDivision
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "SR No."; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; "locId"; Code[20]) { }
        field(3; "Company Id"; Text[250]) { }
        field(4; "Default Company Id"; Code[20]) { }
        field(5; "Active Flag"; Boolean) { }
        field(6; CreatedBy; Code[50]) { }
        field(7; CreatedOn; DateTime) { }
        field(8; "compid"; Code[20]) { }
        field(9; LastUpdatedOn; DateTime) { }
        field(25; Error; Boolean)
        {
        }
        field(26; "Error Message"; Text[1024])
        {
        }
        field(27; "Branch Created"; Boolean) { }
        field(28; "Branch No."; Code[20]) { }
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