table 50013 Sgt_VIL_Mst_MarketVehicleOwner
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; OwnerId; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; Name; Text[100]) { }
        field(3; Address; Text[100]) { }
        field(4; City; Text[30]) { }
        field(5; State; Code[20])
        {
            TableRelation = Stg_VIL_Mst_State."State Code";
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                Stg_VIL_Mst_State: Record Stg_VIL_Mst_State;
            begin
                Stg_VIL_Mst_State.SetRange("State Code", Rec.State);
                if not Stg_VIL_Mst_State.FindFirst() then
                    Error('State Id %1 does not exits', Rec.State);
            end;
        }
        field(6; PIN; Code[10]) { }
        field(7; "Phone No"; Text[30]) { }
        field(8; "PAN No"; Code[20]) { }
        field(9; _15GSubmitted; Boolean) { }
        field(10; "From Date"; Date) { }
        field(11; "To Date"; Date) { }
        field(12; "Account No"; Text[30]) { }
        field(13; "Ifsc Code"; Text[20]) { }
        field(14; "Holder Name"; Text[100]) { }
        field(15; "Bank Name"; Text[100]) { }
        field(16; "OWNER CODE"; Text[100]) { }
        field(17; IsPanLinkedAdhaar; Boolean) { }
        field(18; Status; Text[100]) { }
        field(19; "Updated By"; Code[50]) { }
        field(20; "Updated On"; DateTime) { }
        field(21; CreatedBy; Code[50]) { }
        field(22; CreatedOn; DateTime) { }
        field(23; Pkownerdtlid; Integer) { }
        field(24; fk_ownerid; Integer) { }
        field(25; Error; Boolean)
        {
        }
        field(26; "Error Message"; Text[1024])
        {
        }
        field(27; "Vendor Created"; Boolean) { }
        field(28; "vendor No."; Code[20]) { }
    }

    keys
    {
        key(Key1; OwnerId, "OWNER CODE")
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