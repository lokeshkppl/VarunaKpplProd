table 50001 "Stg_VIL_General_Master"
{
    DataClassification = ToBeClassified;
    DrillDownPageId = Stg_VIL_General_Master;

    fields
    {
        field(1; "Gen ID"; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Code ID"; Code[20]) { }
        field(3; "Code Type"; Code[20]) { }
        field(4; "Code Description"; Text[250]) { }
        field(11; IsActive; Boolean) { }
        field(5; "Status Code"; Code[10]) { }
        field(6; "Entry By"; Code[50])
        {
            TableRelation = "User Master"."User Id";
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                UserMaster: Record "User Master";
            begin
                if not UserMaster.Get(rec."Entry By") then
                    Error('User Id %1 does not exits', Rec."Entry By");
            end;
        }
        field(7; "Date And Time"; DateTime) { }
        field(8; LastUpdatedBy; Code[50])
        {
            TableRelation = "User Master"."User Id";
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                UserMaster: Record "User Master";
            begin
                if not UserMaster.Get(rec.LastUpdatedBy) then
                    Error('User Id %1 does not exits', Rec.LastUpdatedBy);
            end;
        }
        field(9; LastUpdatedDate; DateTime) { }
        field(10; CodeAccess; Text[10]) { }
        field(12; "Updated"; Boolean) { }
        field(13; Processed; Boolean) { }
        field(25; Error; Boolean)
        {
        }
        field(26; "Error Message"; Text[1024])
        {
        }
        field(27; "Gen Created"; Boolean) { }
        field(28; "Gen No."; Integer) { }
    }

    keys
    {
        key(Key1; "Gen ID")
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