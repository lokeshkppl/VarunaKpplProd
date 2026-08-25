page 50227 "Sub City"
{
    ApplicationArea = All;
    Caption = 'Sub City';
    PageType = List;
    SourceTable = "Sub City";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {

                field("City ID"; Rec."City ID")
                {
                    ToolTip = 'Specifies the value of the City ID field.', Comment = '%';
                }
                field("City Name"; Rec."City Name")
                {
                    ToolTip = 'Specifies the value of the City Name field.', Comment = '%';
                }
                field(Branch; Rec.Branch)
                {
                    ToolTip = 'Specifies the value of the Branch field.', Comment = '%';
                }
                field(BranchName; BranchName)//alka
                {
                    ApplicationArea = all;
                }
                field("Cluster ID"; Rec."Cluster ID")
                {
                    ToolTip = 'Specifies the value of the Cluster ID field.', Comment = '%';
                }
                field(ClusterName; ClusterName)//alka
                {
                    ApplicationArea = all;
                }
                field("Sub Cluster Id"; Rec."Sub Cluster Id")
                {
                    ApplicationArea = all;
                }
                field(SubClusterName; SubClusterName)//alka
                {
                    ApplicationArea = all;
                }
                field("Date And Time"; Rec."Date And Time")
                {
                    ToolTip = 'Specifies the value of the Date & Time field.', Comment = '%';
                }
                field("Fleet City ID"; Rec."Fleet City ID")
                {
                    ToolTip = 'Specifies the value of the Fleet City ID field.', Comment = '%';
                }
                field("Post Code"; Rec."Post Code")
                {
                    ToolTip = 'Specifies the value of the Post Code field.', Comment = '%';
                }
                field(Region; Rec.Region)
                {
                    ToolTip = 'Specifies the value of the Region field.', Comment = '%';
                }
                field(RegionName; RegionName)//alka
                {
                    ApplicationArea = all;
                }
                field("State Code"; Rec."State Code")
                {
                    ToolTip = 'Specifies the value of the State Code field.', Comment = '%';
                }
                field(Statename; Statename)//alka
                {
                    ApplicationArea = all;
                }
                field(SubCityID; Rec.SubCityID)
                {
                    ToolTip = 'Specifies the value of the SubCityID field.', Comment = '%';
                }
                field("Updated By"; Rec."Updated By")
                {
                    ToolTip = 'Specifies the value of the Updated By field.', Comment = '%';
                }
                field(UpdatedBy; UpdatedBy)//alka
                {
                    ApplicationArea = all;
                }
                field("Updated On"; Rec."Updated On")
                {
                    ToolTip = 'Specifies the value of the Updated On field.', Comment = '%';
                }
                field(CreatedBy; Rec.CreatedBy)
                {
                    ToolTip = 'Specifies the value of the CreatedBy field.', Comment = '%';
                }
                field(CreatedByName; CreatedByName)//alka
                {
                    ApplicationArea = all;
                }
                field(CreatedOn; Rec.CreatedOn)
                {
                    ToolTip = 'Specifies the value of the CreatedOn field.', Comment = '%';
                }
            }
        }
    }
    trigger OnAfterGetRecord()
    var
        locId: Integer;
        PaymentId: Integer;
    begin
        BranchName := '';
        Rec_Loc.Reset();
        Rec_Loc.SetRange("Loc Id", Rec.Branch);
        if Rec_Loc.FindFirst() then begin
            if Rec.Branch <> 0 then
                BranchName := Rec_Loc.Code;
        end;

        ClusterName := '';
        Rec_Cluster.Reset();
        Rec_Cluster.SetRange("Cluster ID", Rec."Cluster ID");
        if Rec_Cluster.FindFirst() then begin
            if Rec."Cluster ID" <> 0 then
                ClusterName := Rec_Cluster."Cluster Name";
        end;

        SubClusterName := '';
        Rec_Subcluster.Reset();
        Rec_Subcluster.SetRange(SubCID, Rec."Sub Cluster Id");
        if Rec_Subcluster.FindFirst() then begin
            if Rec."Sub Cluster Id" <> 0 then
                SubClusterName := Rec_Subcluster.SubClusterName;

        end;

        RegionName := '';
        Rec_GenralMaster.Reset();
        Rec_GenralMaster.SetRange("Gen ID", Rec.Region);
        if Rec_GenralMaster.FindFirst() then begin
            if Rec.Region <> 0 then
                RegionName := Rec_GenralMaster."Code Description";
        end;

        Statename := '';
        Rec_State.Reset();
        Rec_State.SetRange(Code, Rec."State Code");
        if Rec_State.FindFirst() then begin
            if (Rec."State Code" <> '0') AND (Rec."State Code" <> '') then
                Statename := Rec_State.Description;
        end;

        UpdatedBy := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec."Updated By");
        if Rec_userMaster.FindFirst() then begin
            UpdatedBy := Rec_userMaster.Name;
        end;
        CreatedByName := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec.CreatedBy);
        if Rec_userMaster.FindFirst() then begin
            CreatedByName := Rec_userMaster.Name;
        end;
        

    end;

    var
        CityName: Text[100];
        Rec_SubCity: Record "Sub City";
        BranchName: Text[100];
        Rec_Loc: Record Location;
        RegionName: Text[100];
        Rec_GenralMaster: Record "General Master";
        UpdatedBy: Text[100];
        CreatedByName: Text[100];
        Rec_userMaster: Record "User Master";
        PcityName: Text[100];
        Rec_Cluster: Record "Cluster Master";
        ClusterName: Text[100];
        Rec_Subcluster: Record Stg_Vil_SubCluster_Mst;
        SubClusterName: Text[100];
        Statename: Text[100];
        Rec_State: Record State;
        FleetCityName: Text;
}









