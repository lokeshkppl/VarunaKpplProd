table 50220 "Charge Master"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Charge Id"; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; "ChargeType Id"; Integer) { }
        field(3; "Charge Code"; Code[10]) { }
        field(4; "Charge Name"; Text[50]) { }
        field(5; "Operator Sign"; Text[10]) { }
        field(6; "BasedOn"; Integer) { }
        field(7; "AccCode"; Code[10]) { }
        field(8; Narration; Text[100]) { }
        field(9; SGstApplicable; Boolean) { }
        field(10; IsActive; Boolean) { }
        field(11; "Updated By"; Code[50]) { }
        field(12; "Updated On"; DateTime) { }
        field(13; CreatedBy; Code[50]) { }
        field(14; CreatedOn; DateTime) { }
    }

    keys
    {
        key(Key1; "Charge Id")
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