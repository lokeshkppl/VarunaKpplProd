table 50016 Stg_VIL_Mst_Users
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Id; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; "User Id"; Code[20]) { }
        field(3; "Branch Id"; Integer)
        {
            // TableRelation = Stg_VIL_Mst_Branch."Loc Id";
            // ValidateTableRelation = false;
            // trigger OnValidate()
            // var
            //     Stg_VIL_Mst_Branch: Record Stg_VIL_Mst_Branch;
            // begin
            //     Stg_VIL_Mst_Branch.SetRange("Loc Id", Rec."Branch Id");
            //     if not Stg_VIL_Mst_Branch.FindFirst() then
            //         Error('Branch Id %1 does not exits', Rec."Branch Id");
            // end;
        }
        field(4; Name; Text[100]) { }
        field(5; "Emp Id"; Code[20]) { }
        field(6; "Phone No"; Text[30]) { }
        field(7; Status; Text[30]) { }
        field(8; "EntryBy"; Code[50])
        {
            // TableRelation = "User Master"."User Id";
            // ValidateTableRelation = false;
            // trigger OnValidate()
            // var
            //     UserMaster: Record "User Master";
            // begin
            //     if not UserMaster.Get(rec.EntryBy) then
            //         Error('User Id %1 does not exits', Rec.EntryBy);
            // end;
        }
        field(9; "EntryDate"; DateTime) { }
        field(10; LastUpdatedBy; Code[50])
        {
            // TableRelation = "User Master"."User Id";
            // ValidateTableRelation = false;
            // trigger OnValidate()
            // var
            //     UserMaster: Record "User Master";
            // begin
            //     if LastUpdatedBy <> '' then
            //         if not UserMaster.Get(rec.LastUpdatedDate) then
            //             Error('User Id %1 does not exits', Rec.LastUpdatedDate);
            // end;
        }
        field(11; LastUpdatedDate; DateTime)
        {


        }
        field(12; Gender; Text[20]) { }
        field(13; DOJ_ORG; DateTime) { }
        field(14; EmistID; Code[20]) { }
        field(15; Processed; Boolean) { }
        field(42; Error; Boolean)
        {
        }
        field(444; "Error Message"; Text[1024])
        {
        }
        field(45; "User Created"; Boolean) { }
        field(46; "User No."; Code[20]) { }
    }

    keys
    {
        key(Key1; "User Id")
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