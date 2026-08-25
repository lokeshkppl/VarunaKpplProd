table 50000 Stg_VIL_Mst_Customer_Group
{
    DataClassification = ToBeClassified;
    DrillDownPageId = Stg_VIL_Mst_Customer_Group;

    fields
    {
        field(1; "Group ID"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Group Code"; Code[10]) { }
        field(3; "Group Name"; Text[100]) { }
        field(4; Active; Boolean) { }
        field(5; "User ID"; Code[50])
        {
            TableRelation = "User Master"."User Id";
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                UserMaster: Record "User Master";
            begin
                if not UserMaster.Get(rec."User ID") then
                    Error('User Id %1 does not exits', Rec."User ID");
            end;
        }
        field(6; "Date & Time"; DateTime) { }
        field(7; "Is Main Group"; Boolean) { }
        field(8; "Main Grp Code"; Code[100]) { }
        field(9; Updated; Boolean) { }
        field(10; "Processed"; Boolean) { }
        field(15; Error; Boolean)
        {
        }
        field(16; "Error Message"; Text[1024])
        {
        }
        field(17; "Custgroup Created"; Boolean) { }
        field(18; "Custgroup No."; Code[20]) { }
    }

    keys
    {
        key(Key1; "Group ID")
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