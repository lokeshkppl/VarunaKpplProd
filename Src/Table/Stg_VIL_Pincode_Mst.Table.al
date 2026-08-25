table 50022 Stg_VIL_Pincode_Mst
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Pinid; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; Pincode; Code[20]) { }
        field(3; Districtname; Text[100]) { }
        field(4; StateId; Code[20])
        {
            TableRelation = Stg_VIL_Mst_State.StateId;
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                Stg_VIL_Mst_State: Record Stg_VIL_Mst_State;
            begin
                Stg_VIL_Mst_State.SetRange("State Code", Rec.StateId);
                if not Stg_VIL_Mst_State.FindFirst() then
                    Error('State Id %1 does not exits', Rec.StateId);
            end;
        }
        field(5; "State Name"; Text[100]) { }
        field(6; Error; Boolean)
        {
        }
        field(7; "Error Message"; Text[1024])
        {
        }
        field(8; "Postcode Created"; Boolean) { }
        field(9; "Postcode No."; Code[20]) { }
        field(10; CityCode; Code[20]) { }
    }

    keys
    {
        key(Key1; Pincode)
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