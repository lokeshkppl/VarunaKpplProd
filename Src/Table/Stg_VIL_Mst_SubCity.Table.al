table 50002 "Stg_VIL_Mst_SubCity"
{
    DataClassification = ToBeClassified;
    Permissions = tabledata 50002 = RIMD;
    DrillDownPageId = Stg_VIL_Mst_SubCity;
    fields
    {
        field(1; "SubCityID"; Code[10])
        {
            DataClassification = ToBeClassified;

        }
        field(2; "City ID"; Code[20])
        {
            TableRelation = Stg_VIL_Mst_City."City Id";
            trigger OnValidate()
            var
                CityMasterRec: Record "Stg_VIL_Mst_City";
            begin
                //  if not CityMasterRec.Get("City ID") then
                CityMasterRec.Reset();
                CityMasterRec.SetRange("City Id", "City ID");
                if not CityMasterRec.FindFirst() then
                    Error('City ID %1 does not exist in City Master. Subcity cannot be inserted.', "City ID");
            end;
        }
        field(3; "City Name"; Text[100]) { }
        field(4; "State Code"; Code[20])
        {
            TableRelation = "Stg_VIL_Mst_State"."State Code";
            // trigger OnValidate()
            // var
            //     Stg_VIL_Mst_State: Record "Stg_VIL_Mst_State";
            // begin
            //     //  if not CityMasterRec.Get("City ID") then
            //     Stg_VIL_Mst_State.Reset();
            //     Stg_VIL_Mst_State.SetRange("State Code", "State Code");
            //     if not Stg_VIL_Mst_State.FindFirst() then
            //         Error('State Code %1 does not exist in State Master. State Code cannot be inserted.', "State Code");
            // end;
        }
        field(5; Branch; Integer)
        {
            // TableRelation = Stg_VIL_Mst_Branch."Loc Id";
            // trigger OnValidate()
            // var
            //     Stg_Vil_Mst_Branch: Record "Stg_VIL_Mst_Branch";
            // begin
            //     //  if not CityMasterRec.Get("City ID") then
            //     Stg_Vil_Mst_Branch.Reset();
            //     Stg_Vil_Mst_Branch.SetRange("Loc Id", Branch);
            //     if not Stg_Vil_Mst_Branch.FindFirst() then
            //         Error('Branch %1 does not exist in Branch Master. Branch cannot be inserted.', Branch);
            // end;
        }
        field(6; "Post Code"; Code[20]) { }
        field(7; CreatedBy; Code[50])
        {
            TableRelation = Stg_VIL_Mst_Users."User Id";
            trigger OnValidate()
            var
                Stg_VIL_Mst_Users: Record "Stg_VIL_Mst_Users";
            begin
                //  if not CityMasterRec.Get("City ID") then
                Stg_VIL_Mst_Users.Reset();
                Stg_VIL_Mst_Users.SetRange("User Id", CreatedBy);
                if not Stg_VIL_Mst_Users.FindFirst() then
                    Error('User id %1 does not exist in User Master. user id cannot be inserted.', CreatedBy);
            end;
        }
        field(8; "Date And Time"; DateTime) { }
        field(9; Region; Integer)
        {
            // TableRelation = "Stg_VIL_General_Master"."Gen ID";
            // trigger OnValidate()
            // var
            //     Stg_VIL_General_Master: Record "Stg_VIL_General_Master";
            // begin
            //     //  if not CityMasterRec.Get("City ID") then
            //     Stg_VIL_General_Master.Reset();
            //     Stg_VIL_General_Master.SetRange("Gen ID", Region);
            //     if not Stg_VIL_General_Master.FindFirst() then
            //         Error('Region id %1 does not exist in General Master. Gen id cannot be inserted.', Region);
            // end;
        }
        field(10; "Cluster ID"; Integer)
        {
            // TableRelation = Sgt_VIl_Cluster_Mst."Cluster ID";
            // ValidateTableRelation = false;
            // trigger OnValidate()
            // var
            //     Sgt_VIl_Cluster_Mst: Record "Sgt_VIl_Cluster_Mst";
            // begin
            //     //  if not CityMasterRec.Get("City ID") then
            //     if ("Cluster ID" <> 0) then begin
            //         Sgt_VIl_Cluster_Mst.Reset();
            //         Sgt_VIl_Cluster_Mst.SetRange("Cluster ID", "Cluster ID");
            //         if not Sgt_VIl_Cluster_Mst.FindFirst() then
            //             Error('Cluster id %1 does not exist in Cluster Master. Cluster id cannot be inserted.', "Cluster ID");
            //     end;
            // end;
        }
        field(11; "Fleet City ID"; Code[10]) { }
        field(12; "Updated By"; Code[20])
        {
            //     TableRelation = Stg_VIL_Mst_Users."User Id";
            //     trigger OnValidate()
            //     var
            //         Stg_VIL_Mst_Users: Record "Stg_VIL_Mst_Users";
            //     begin
            //         //  if not CityMasterRec.Get("City ID") then
            //         Stg_VIL_Mst_Users.Reset();
            //         Stg_VIL_Mst_Users.SetRange("User Id", "Updated By");
            //         if not Stg_VIL_Mst_Users.FindFirst() then
            //             Error('User id %1 does not exist in User Master. user id cannot be inserted.', "Updated By");
            //     end;
        }
        field(13; "Updated On"; DateTime) { }
        field(14; CreatedOn; DateTime) { }
        field(15; "Updated"; Boolean) { }
        field(16; Processed; Boolean) { }
        field(17; "Sub Cluster Id"; Integer)
        {
            // TableRelation = Stg_Vil_SubCluster_Mst.SubCID;
            // ValidateTableRelation = false;
            // trigger OnValidate()
            // var
            //     Stg_Vil_SubCluster_Mst: Record "Stg_Vil_SubCluster_Mst";
            // begin
            //     if ("Sub Cluster Id" <> 0) then begin
            //         Stg_Vil_SubCluster_Mst.Reset();
            //         Stg_Vil_SubCluster_Mst.SetRange(SubCID, "Sub Cluster Id");
            //         if not Stg_Vil_SubCluster_Mst.FindFirst() then
            //             Error('SubCluster id %1 does not exist in SubCluster Master. SubCluster id cannot be inserted.', "Sub Cluster Id");
            //     end;
            // end;
        }
        field(18; Error; Boolean)
        {
        }
        field(19; "Error Message"; Text[1024])
        {
        }
        field(20; "SubCity Created"; Boolean) { }
        field(21; "SubCity No."; Code[20]) { }
        

    }


    keys
    {
        key(Key1; "SubCityID")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var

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