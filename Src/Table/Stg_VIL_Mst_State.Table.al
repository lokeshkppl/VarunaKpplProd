table 50017 Stg_VIL_Mst_State
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; StateId; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; "State Code"; Code[20]) { }
        field(3; "State Name"; Text[200]) { }
        field(4; "Gstin"; Code[20]) { }
        field(5; "Country Id"; Integer)
        {
            TableRelation = Stg_VIL_Mst_Country."Country Id";
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                Stg_Mst_Country: Record Stg_VIL_Mst_Country;
            begin
                Stg_Mst_Country.SetRange("Country Id", Rec."Country Id");
                if not Stg_Mst_Country.FindFirst() then
                    Error('Country ID %1 does not exist', Rec."Country Id");
            end;
        }
        field(6; ActiveFlag; Boolean) { }
        field(7; "Updated By"; Code[50])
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
        field(8; "Updated On"; DateTime) { }
        field(9; CreatedBy; Code[50])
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
        field(10; CreatedOn; DateTime) { }
        field(11; Processed; Boolean) { }
        field(25; Error; Boolean)
        {
        }
        field(26; "Error Message"; Text[1024])
        {
        }
        field(27; "State Created"; Boolean) { }
        field(28; "State No"; Code[20]) { }
    }

    keys
    {
        key(Key1; StateId, "State Code")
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