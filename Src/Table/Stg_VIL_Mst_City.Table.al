table 50019 Stg_VIL_Mst_City
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Id; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; "City Id"; Code[20]) { }
        field(3; "City Name"; Text[50]) { }
        field(4; "State Id"; Code[20])
        {
            TableRelation = Stg_VIL_Mst_State.StateId;
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                Stg_VIL_Mst_State: Record Stg_VIL_Mst_State;
            begin
                Stg_VIL_Mst_State.SetRange("State Code", Rec."State Id");
                if not Stg_VIL_Mst_State.FindFirst() then
                    Error('State Id %1 does not exits', Rec."State Id");
            end;
        }
        field(5; CntrlbrId; Code[10]) { }
        field(6; Processed; Boolean) { }
        field(25; Error; Boolean)
        {
        }
        field(26; "Error Message"; Text[1024])
        {
        }
        field(27; "City Created"; Boolean) { }
        field(28; "City No."; Code[20]) { }
    }

    keys
    {
        key(Key1; "City Id")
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