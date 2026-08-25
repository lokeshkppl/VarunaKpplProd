page 50021 Sgt_VIl_Cluster_Mst
{
    ApplicationArea = All;
    Caption = 'Sgt_VIl_Cluster_Mst';
    PageType = List;
    SourceTable = Sgt_VIl_Cluster_Mst;
    UsageCategory = Lists;
    DeleteAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Cluster ID"; Rec."Cluster ID")
                {
                    ToolTip = 'Specifies the value of the Cluster ID field.', Comment = '%';
                }
                field("Cluster Name"; Rec."Cluster Name")
                {
                    ToolTip = 'Specifies the value of the Cluster Name field.', Comment = '%';
                }
                field("Adjecent CluserID"; Rec."Adjecent CluserID")
                {
                    ToolTip = 'Specifies the value of the Adjecent CluserID field.', Comment = '%';
                }

                field(ClusterID; Rec.ClusterID)
                {
                    ToolTip = 'Specifies the value of the ClusterID field.', Comment = '%';
                }
                field(EntryBy; Rec.EntryBy)
                {
                    ToolTip = 'Specifies the value of the EntryBy field.', Comment = '%';
                }
                field(EntryByName; EntryByName)
                {
                    ApplicationArea = all;
                }
                field(EntryDate; Rec.EntryDate)
                {
                    ToolTip = 'Specifies the value of the EntryDate field.', Comment = '%';
                }
                field(IsActive; Rec.IsActive)
                {
                    ToolTip = 'Specifies the value of the IsActive field.', Comment = '%';
                }
                field(Is_Active; Rec.Is_Active)
                {
                    ToolTip = 'Specifies the value of the Is_Active field.', Comment = '%';
                }
                field(SubCID; Rec.SubCID)
                {
                    ToolTip = 'Specifies the value of the SubCID field.', Comment = '%';
                }
                field(SubClusterName; Rec.SubClusterName)
                {
                    ToolTip = 'Specifies the value of the SubClusterName field.', Comment = '%';
                }
                field("Updated By"; Rec."Updated By")
                {
                    ToolTip = 'Specifies the value of the Updated By field.', Comment = '%';
                }
                field(UpdatedBy; UpdatedBy)
                {
                    ApplicationArea = all;
                }
                field("Updated On"; Rec."Updated On")
                {
                    ToolTip = 'Specifies the value of the Updated On field.', Comment = '%';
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
                    Integration.ProcessClusterTransaction();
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
                    Sgt_VIl_Cluster_Mst: Record Sgt_VIl_Cluster_Mst;
                begin
                    CurrPage.SetSelectionFilter(Sgt_VIl_Cluster_Mst);
                    if Sgt_VIl_Cluster_Mst.FindSet() then begin
                        repeat
                            if Sgt_VIl_Cluster_Mst."Dim Created" then
                                Error('Reprocessing is not possible once the Cluster has been Created.');
                            if not Sgt_VIl_Cluster_Mst.Error then
                                Error('Please process the entries first.');
                            Sgt_VIl_Cluster_Mst.Error := false;
                            Sgt_VIl_Cluster_Mst."Error Message" := '';
                            Sgt_VIl_Cluster_Mst.Modify();
                        until Sgt_VIl_Cluster_Mst.Next() = 0;
                        Integration.ProcessClusterTransaction();
                    end;
                    CurrPage.Update();
                end;
            }
        }
    }
    trigger OnAfterGetRecord()
    var
        locId: Integer;
        PaymentId: Integer;
    begin

        UpdatedBy := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec."Updated By");
        if Rec_userMaster.FindFirst() then begin
            UpdatedBy := Rec_userMaster.Name;
        end;

        EntryByName := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec.EntryBy);
        if Rec_userMaster.FindFirst() then begin
            EntryByName := Rec_userMaster.Name;
        end;


    end;

    var

        UpdatedBy: Text[100];
        EntryByName: Text[100];
        Rec_userMaster: Record "User Master";
}


