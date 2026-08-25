table 50004 Stg_VIL_Mst_DivisionMaster
{
    DataClassification = ToBeClassified;
    DrillDownPageId = Stg_VIL_Mst_DivisionMaster;
    LookupPageId = Stg_VIL_Mst_DivisionMaster;
    fields
    {
        field(1; DivisionId; Integer) { }
        field(2; "Code"; Code[20])
        {
            NotBlank = true;
           // TableRelation = "Dimension Value".Code where("Dimension Code" = const('DIVISION'), Blocked = const(false));
        }
        field(3; Name; Text[30])
        {
            Caption = 'Name';
        }
        field(4; ACTIVEFLAG; Boolean)
        {
            Caption = 'Blocked';
        }
        field(6; "Entry By"; Code[50]) { }
        field(7; "EntryDT"; DateTime) { }
        field(8; Updated; Boolean) { }

        field(25; Error; Boolean)
        {
        }
        field(26; "Error Message"; Text[1024])
        {
        }
        field(12; "Dim Created"; Boolean) { }
        field(28; "Dim No"; Code[20]) { }
    }

    keys
    {
        key(Key1; DivisionId)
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