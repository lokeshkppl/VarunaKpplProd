table 50026 Stg_Vil_SubCluster_Mst
{
    Caption = 'Stg_Vil_SubCluster_Mst';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "SubCID"; Integer)
        {
            Caption = 'Sub CID';
        }
        field(2; "ClusterID"; Integer)
        {
            TableRelation = Sgt_VIl_Cluster_Mst."Cluster ID";
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                Sgt_VIl_Cluster_Mst: Record Sgt_VIl_Cluster_Mst;
            begin
                Sgt_VIl_Cluster_Mst.SetRange(ClusterID, Rec.ClusterID);
                if not Sgt_VIl_Cluster_Mst.FindFirst() then
                    Error('ClusterID Id %1 does not exits', Rec.ClusterID);
            end;
        }
        field(3; "SubClusterName"; Text[250]) { }
        field(4; IsActive; Boolean) { }
        field(5; Processed; Boolean) { }
        field(10; Error; Boolean)
        {
        }
        field(11; "Error Message"; Text[1024])
        {
        }
        field(12; "Dim Created"; Boolean) { }
        field(13; "Dim No."; Code[20]) { }
    }
    keys
    {
        key(PK; SubCID)
        {
            Clustered = true;
        }
    }
}
