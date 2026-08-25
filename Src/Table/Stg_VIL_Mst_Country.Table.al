table 50018 Stg_VIL_Mst_Country
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Country Id"; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Country Name"; Text[250]) { }
        field(3; "Country Code"; Code[10]) { }
        field(4; "EntryBy"; Code[50])
        {
            TableRelation = "User Master"."User Id";
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                UserMaster: Record "User Master";
            begin
                if not UserMaster.Get(rec.EntryBy) then
                    Error('User Id %1 does not exits', Rec.EntryBy);
            end;
        }
        field(5; "EntryDate"; DateTime) { }
        field(6; "Updated By"; Code[50])
        {
            TableRelation = "User Master"."User Id";
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                UserMaster: Record "User Master";
            begin
                if not UserMaster.Get(rec."Updated By") then
                    Error('User Id %1 does not exits', Rec."Updated By");
            end;
        }
        field(7; "Updated On"; DateTime) { }
        field(8; "Processed"; Boolean) { }
        field(25; Error; Boolean)
        {
        }
        field(26; "Error Message"; Text[1024])
        {
        }
        field(27; "Country Created"; Boolean) { }
        field(28; "Country No."; Code[20]) { }
    }

    keys
    {
        key(Key1; "Country Id")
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