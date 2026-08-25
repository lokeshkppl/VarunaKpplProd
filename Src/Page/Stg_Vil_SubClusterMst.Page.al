page 50027 Stg_Vil_SubCluster_Mst
{
    ApplicationArea = All;
    Caption = 'Stg_Vil_SubCluster_Mst';
    UsageCategory = Lists;
    PageType = List;
    SourceTable = Stg_Vil_SubCluster_Mst;

    DeleteAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(ClusterID; Rec.ClusterID)
                {
                    ToolTip = 'Specifies the value of the ClusterID field.', Comment = '%';
                }
                field(ClusterName; ClusterName)
                {
                    ApplicationArea = all;
                }
                field(IsActive; Rec.IsActive)
                {
                    ToolTip = 'Specifies the value of the IsActive field.', Comment = '%';
                }
                field(SubCID; Rec.SubCID)
                {
                    ToolTip = 'Specifies the value of the Sub CID field.', Comment = '%';
                }
                field(SubClusterName; Rec.SubClusterName)
                {
                    ToolTip = 'Specifies the value of the SubClusterName field.', Comment = '%';
                }
                field(Error; Rec.Error)
                {
                    ApplicationArea = all;
                }
                field("Error Message"; Rec."Error Message")
                {
                    ApplicationArea = all;
                }
                field("Dim Created"; Rec."Dim Created")
                {
                    ApplicationArea = all;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Process Entry")
            {
                Image = Process;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                var
                    Integration: Codeunit "Staning Table Data Process";

                begin
                    Integration.ProcessSubClusterTransaction();
                end;
            }
            action("Re-Process Entry")
            {
                Image = Replan;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                var
                    Integration: Codeunit "Staning Table Data Process";
                    Stg_Vil_SubCluster_Mst: Record "Stg_Vil_SubCluster_Mst";
                begin
                    CurrPage.SetSelectionFilter(Stg_Vil_SubCluster_Mst);
                    if Stg_Vil_SubCluster_Mst.FindSet() then begin
                        repeat
                            if Stg_Vil_SubCluster_Mst."Dim Created" then
                                Error('Reprocessing is not possible once the SubCluster has been Created.');
                            if not Stg_Vil_SubCluster_Mst.Error then
                                Error('Please process the entries first.');
                            Stg_Vil_SubCluster_Mst.Error := false;
                            Stg_Vil_SubCluster_Mst."Error Message" := '';
                            Stg_Vil_SubCluster_Mst.Modify();
                        until Stg_Vil_SubCluster_Mst.Next() = 0;
                        Integration.ProcessSubClusterTransaction();
                    end;
                    CurrPage.Update();
                end;
            }

        }
    }
    trigger OnAfterGetRecord()
    begin
        ClusterName := '';
        Stg_Vil_Cluster.Reset();
        Stg_Vil_Cluster.SetRange("Cluster ID", Rec.ClusterID);
        if Stg_Vil_Cluster.FindFirst() then begin
            ClusterName := Stg_Vil_Cluster."Cluster Name";
        end;
    end;

    var
        ClusterName: Text;
        Stg_Vil_Cluster: Record Sgt_VIl_Cluster_Mst;
}

