table 50015 Stg_VIL_Mst_Branch
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Loc Id"; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Loc Name"; Text[100]) { }
        field(3; "Loc Code"; Code[10]) { }
        field(4; Report_Loc; Code[10]) { }
        field(5; LocAddr; Text[100]) { }
        field(6; LocAddr1; Text[100]) { }
        field(7; LocAddr2; Text[100]) { }
        field(8; LocStateId; Code[20])
        {
            TableRelation = Stg_VIL_Mst_State.StateId;
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                Stg_VIL_Mst_State: Record Stg_VIL_Mst_State;
            begin
                Stg_VIL_Mst_State.SetRange("State Code", Rec.LocStateId);
                if not Stg_VIL_Mst_State.FindFirst() then
                    Error('State Id %1 does not exits', Rec.LocStateId);
            end;
        }
        field(9; LocCityId; Code[10]) { }
        field(10; LocPincode; Code[10]) { }
        field(11; "E-mail ID"; Text[30]) { }
        field(12; "Contact No."; Text[30]) { }
        field(13; ActiveFlag; Boolean) { }
        field(14; BilledAt; Text[100]) { }
        field(15; "Gstin"; Code[20]) { }
        field(16; "Zone_ID"; Code[20]) { }
        field(17; "Devision Code"; Code[20]) { }
        field(18; "Updated By"; Code[50]) { }
        field(19; "Updated On"; DateTime) { }
        field(20; Processed; Boolean) { }
        // field(21; "Loc_Level"; Integer)
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(22; "Report_Level	"; Integer)
        // {
        //     DataClassification = ToBeClassified;
        // }
        field(23; "Level_Id"; Integer) { }
        field(24; "ReportLevel_Id"; Integer) { }
        field(25; Error; Boolean)
        {
        }
        field(26; "Error Message"; Text[1024])
        {
        }
        field(27; "Loc Created"; Boolean) { }
        field(28; "Location No."; Code[20]) { }
        field(29; "MaximumATH"; Decimal) { }
        field(30; "TAN No."; Code[20]) { }   //tushar 08-05-2025
    }

    keys
    {
        key(Key1; "Loc Id")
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