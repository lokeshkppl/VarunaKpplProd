table 50020 Stg_VIL_Mst_Charge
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
        field(11; "Updated By"; Code[50])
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
        field(12; "Updated On"; DateTime) { }
        field(13; CreatedBy; Code[50])
        {
            TableRelation = "User Master"."User Id";
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                UserMaster: Record "User Master";
            begin
                if not UserMaster.Get(rec.CreatedBy) then
                    Error('User Id %1 does not exits', Rec.CreatedBy);
            end;
        }
        field(14; CreatedOn; DateTime) { }
        field(15; Processed; Boolean) { }
        field(16; Error; Boolean)
        {
        }
        field(17; "Error Message"; Text[1024])
        {
        }
        field(18; "Charge Created"; Boolean) { }
        field(19; "Charge No."; Code[20]) { }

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