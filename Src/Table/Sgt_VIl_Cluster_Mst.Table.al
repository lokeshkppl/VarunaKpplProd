table 50021 Sgt_VIl_Cluster_Mst
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Cluster ID"; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Cluster Name"; Text[200]) { }
        field(3; "Adjecent CluserID"; Integer) { }
        field(4; Is_Active; Boolean) { }
        field(5; "EntryBy"; Code[50])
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
        field(6; "EntryDate"; DateTime) { }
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
        field(9; SubCID; Code[10])
        {
            TableRelation = Stg_Vil_SubCluster_Mst.SubCID;
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                Stg_Vil_SubCluster_Mst: Record Stg_Vil_SubCluster_Mst;
            begin
                // Stg_Vil_SubCluster_Mst.SetRange(SubCID, Rec.SubCID);
                if not Stg_Vil_SubCluster_Mst.FindFirst() then
                    Error('SUBC Id %1 does not exits', Rec.SubCID);
            end;
        }
        field(10; ClusterID; Integer) { }
        field(11; SubClusterName; Text[200]) { }
        field(12; IsActive; Boolean) { }
        field(13; Processed; Boolean) { }
        field(15; Error; Boolean)
        {
        }
        field(16; "Error Message"; Text[1024])
        {
        }
        field(17; "Dim Created"; Boolean) { }
        field(18; "Dim No."; Code[20]) { }
    }

    keys
    {
        key(Key1; "Cluster ID")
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