table 50210 "Consigner Consignee Master"

{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "ConsiConseId"; Code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(2; Name; Text[200]) { }
        field(3; "Address Id"; Code[5]) { }
        field(4; "isActive"; Boolean) { }
        field(5; "Updated By"; Code[50]) { }
        field(6; "Updated On"; DateTime) { }
        field(7; CreatedBy; Code[50]) { }
        field(8; CreatedOn; DateTime) { }
    }

    keys
    {
        key(Key1; ConsiConseId)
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