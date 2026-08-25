table 50006 Stg_VIL_Mst_Zone
{
    DataClassification = ToBeClassified;

    fields
    {

        field(1; ZoneId; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; ShortCode; Code[20])
        {
            NotBlank = true;
            //TableRelation = "Dimension Value".Code where("Dimension Code" = const('ZONE'),
                                                         // Blocked = const(false));
        }
        field(3; "Zone Name"; Text[100])
        {
            // TableRelation = "Dimension Value".Name where("Dimension Code" = const('ZONE'),
            //                                               Blocked = const(false));
        }
        field(4; ACTIVEFLAG; Boolean)
        {

        }
        field(5; "EntryBy"; Code[50]) { }
        field(6; "EntryDate"; DateTime) { }
        field(7; "Updated By"; Code[50]) { }
        field(8; "Updated On"; DateTime) { }
        field(9; processed; Boolean) { }
        field(10; Error; Boolean)
        {
        }
        field(11; "Error Message"; Text[1024])
        {
        }
        field(12; "Dim Created"; Boolean) { }
        field(13; "Dim No."; Code[20]) { }
    }

    keys
    {
        key(Key1; ZoneId)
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