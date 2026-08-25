page 50221 "Cluster Master"
{
    ApplicationArea = All;
    Caption = 'Cluster Master';
    PageType = List;
    SourceTable = "Cluster Master";
    UsageCategory = Lists;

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
                field("Updated On"; Rec."Updated On")
                {
                    ToolTip = 'Specifies the value of the Updated On field.', Comment = '%';
                }
            }
        }
    }
}
