codeunit 50000 "Staning Table Data Process"
{
    trigger OnRun()
    begin
        ProcessBranchMappingTransaction();
        //  ProcessBranchTransaction();
        ProcessChargeTransaction();
        ProcessCityTransaction();
        ProcessClusterTransaction();
        ProcessConsigneeTransaction();
        ProcessCountryTransaction();
        ProcessCustAddMapTransaction();
        ProcessCustomerGroupTransaction();
        ProcessCustomerTransaction();
        ProcessDarwinEmp();
        ProcessDarwinEmp1();
        ProcessDarwinEmp2();
        ProcessDivisionTransaction();
        ProcessDriverTransaction();
        ProcessEmployeeMapDivisionTransaction();
        ProcessGeneralmMster();
        ProcessMarketVehicleOwner();
        ProcessPinTransaction();
        ProcessStateTransaction();
        ProcessSubCityTransaction();
        ProcessSubClusterTransaction();
        ProcesstCustomerAddress();
        ProcessTDSRatediffTransaction();
        ProcessUserTransaction();
        ProcessVehicleTransaction();
        ProcessVendor();
        ProcessZONETransaction();
        ProcessVendorAddress();
    end;

    //Error Handling With try function
    procedure ProcessDivisionTransaction()
    var
        Stg_VIL_Mst_DivisionMaster1: Record Stg_VIL_Mst_DivisionMaster;
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Stg_VIL_Mst_DivisionMaster1.Reset();
        Stg_VIL_Mst_DivisionMaster1.SetRange(Error, false);
        //Stg_VIL_Mst_DivisionMaster1.SetRange("Dim Created", false);
        //Stg_VIL_Mst_DivisionMaster1.SetRange("Dim No", '');
        if Stg_VIL_Mst_DivisionMaster1.FindSet() then
            repeat
                Clear(JsonObj);
                ClearLastError();
                if DimValue.Get('DIVISION', Stg_VIL_Mst_DivisionMaster1.Code) then begin
                    // Update only non-AutoIncrement fields
                    DimValue.Validate(Name, Stg_VIL_Mst_DivisionMaster1.Name);
                    DimValue.Validate("Staging Code", Stg_VIL_Mst_DivisionMaster1.DivisionId);
                    if Stg_VIL_Mst_DivisionMaster1.ACTIVEFLAG then
                        DimValue.Blocked := false else
                        DimValue.Blocked := true;
                    DimValue.Modify();
                end else begin
                    // Insert new record safely
                    Clear(DimValue);
                    DimValue.Init();
                    DimValue.Validate("Dimension Code", 'DIVISION');
                    DimValue.Validate(Code, Stg_VIL_Mst_DivisionMaster1.Code);
                    DimValue.Validate(Name, Stg_VIL_Mst_DivisionMaster1.Name);
                    DimValue.Validate("Staging Code", Stg_VIL_Mst_DivisionMaster1.DivisionId);
                    if Stg_VIL_Mst_DivisionMaster1.ACTIVEFLAG then
                        DimValue.Blocked := false else
                        DimValue.Blocked := true;
                    DimValue.Insert();
                end;
                Stg_VIL_Mst_DivisionMaster1.Error := false;
                Stg_VIL_Mst_DivisionMaster1."Error Message" := '';
                Stg_VIL_Mst_DivisionMaster1."Dim Created" := true;
                Stg_VIL_Mst_DivisionMaster1."Dim No" := DimValue_Division.Code;
                Stg_VIL_Mst_DivisionMaster1.Modify();
                JsonObj := CreateJsonData('Stg_VIL_Mst_DivisionMaster', Format(Stg_VIL_Mst_DivisionMaster1.DivisionId), 'Success', 'Success response', '');//AJ
                JsonArray.Add(JsonObj);//AJ
            until Stg_VIL_Mst_DivisionMaster1.Next() = 0;
        CallRestAPI(JsonArray);//AJ
    end;

    [TryFunction]
    Procedure CreateDivisionDim(var DimvalueDivision: Record "Dimension Value"; Stg_VIL_Mst_DivisionMaster: Record Stg_VIL_Mst_DivisionMaster)
    var
    begin
        DimvalueDivision.Validate("Dimension Code", 'DIVISION');
        DimvalueDivision.Validate(Code, Stg_VIL_Mst_DivisionMaster.Code);
        DimvalueDivision.Validate(Name, Stg_VIL_Mst_DivisionMaster.Name);
        DimvalueDivision.Validate("Staging Code", Stg_VIL_Mst_DivisionMaster.DivisionId);
        if Stg_VIL_Mst_DivisionMaster.ACTIVEFLAG then
            DimValue.Blocked := false else
            DimValue.Blocked := true;
    end;

    procedure ProcessZONETransaction()
    var
        Stg_VIL_Mst_Zone1: Record Stg_VIL_Mst_Zone;
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Stg_VIL_Mst_Zone1.Reset();
        Stg_VIL_Mst_Zone1.SetRange(Error, false);
        Stg_VIL_Mst_Zone1.SetRange("Dim Created", false);
        //Stg_VIL_Mst_Zone1.SetRange("Dim No.", '');
        if Stg_VIL_Mst_Zone1.FindSet() then
            repeat
                Clear(JsonObj);
                ClearLastError();
                if DimValue.Get('ZONE', Stg_VIL_Mst_Zone1.ShortCode) then begin
                    // Update only non-AutoIncrement fields
                    DimValue.Validate(Name, Stg_VIL_Mst_Zone1."Zone Name");
                    DimValue.Validate("Staging Code", Stg_VIL_Mst_Zone1.ZoneId);
                    if Stg_VIL_Mst_Zone1.ACTIVEFLAG then
                        DimValue.Blocked := false else
                        DimValue.Blocked := true;
                    DimValue.Modify();
                end else begin
                    // Insert new record safely
                    Clear(DimValue);
                    DimValue.Init();
                    DimValue.Validate("Dimension Code", 'ZONE');
                    DimValue.Validate(Code, Stg_VIL_Mst_Zone1.ShortCode);
                    DimValue.Validate(Name, Stg_VIL_Mst_Zone1."Zone Name");
                    DimValue.Validate("Staging Code", Stg_VIL_Mst_Zone1.ZoneId);
                    if Stg_VIL_Mst_Zone1.ACTIVEFLAG then
                        DimValue.Blocked := false else
                        DimValue.Blocked := true;
                    DimValue.Insert();
                end;
                Stg_VIL_Mst_Zone1.Error := false;
                Stg_VIL_Mst_Zone1."Error Message" := '';
                Stg_VIL_Mst_Zone1."Dim Created" := true;
                Stg_VIL_Mst_Zone1."Dim No." := '';
                Stg_VIL_Mst_Zone1.Modify();
                JsonObj := CreateJsonData('Stg_VIL_Mst_Zone', Format(Stg_VIL_Mst_Zone1.ZoneId), 'Success', 'Success response', '');//AJ
                JsonArray.Add(JsonObj);
            until Stg_VIL_Mst_Zone1.Next() = 0;
        CallRestAPI(JsonArray);//AJ
    end;

    [TryFunction]
    Procedure CreateZONEDim(var DimvalueZone: Record "Dimension Value"; Stg_VIL_Mst_Zone: Record Stg_VIL_Mst_Zone)
    var
    begin
        DimvalueZone.Validate("Dimension Code", 'ZONE');
        DimvalueZone.Validate(Code, Stg_VIL_Mst_Zone.ShortCode);
        DimvalueZone.Validate(Name, Stg_VIL_Mst_Zone."Zone Name");
        DimvalueZone.Validate("Staging Code", Stg_VIL_Mst_Zone.ZoneId);
        if Stg_VIL_Mst_Zone.ACTIVEFLAG then
            DimValue.Blocked := false else
            DimValue.Blocked := true;
    end;

    procedure ProcessVehicleTransaction()
    var
        Stg_VIL_Mst_VehicleMaster1: Record Stg_VIL_Mst_VehicleMaster;
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Stg_VIL_Mst_VehicleMaster1.Reset();
        Stg_VIL_Mst_VehicleMaster1.SetRange(Error, false);
        // Stg_VIL_Mst_VehicleMaster1.SetRange("Dim Created", false);
        // Stg_VIL_Mst_VehicleMaster1.SetRange("Dim No.", '');
        if Stg_VIL_Mst_VehicleMaster1.FindSet() then
            repeat
                Clear(JsonObj);
                ClearLastError();
                if DimValue.Get('VEHICLE', Stg_VIL_Mst_VehicleMaster1.VEHNO) then begin
                    // Update only non-AutoIncrement fields
                    DimValue.Validate(Name, Stg_VIL_Mst_VehicleMaster1.VEHNO);
                    DimValue.Validate("Staging Code", Stg_VIL_Mst_VehicleMaster1.Vehicle_Id);
                    if Stg_VIL_Mst_VehicleMaster1.ACTIVEFLAG then
                        DimValue.Blocked := false else
                        DimValue.Blocked := true;
                    DimValue.Modify();
                end else begin
                    // Insert new record safely
                    Clear(DimValue);
                    DimValue.Init();
                    DimValue.Validate("Dimension Code", 'VEHICLE');
                    DimValue.Validate(Code, Stg_VIL_Mst_VehicleMaster1.VEHNO);
                    DimValue.Validate(Name, Stg_VIL_Mst_VehicleMaster1.VEHNO);
                    DimValue.Validate("Staging Code", Stg_VIL_Mst_VehicleMaster1.Vehicle_Id);
                    if Stg_VIL_Mst_VehicleMaster1.ACTIVEFLAG = true then
                        DimValue.Blocked := false
                    else
                        DimValue.Blocked := true;
                    if Stg_VIL_Mst_VehicleMaster1.ACTIVEFLAG then
                        DimValue.Blocked := false else
                        DimValue.Blocked := true;
                    DimValue.Insert();
                end;
                Rec_Vehiclemast.Init();
                success := CreateVehicleMaster(Rec_Vehiclemast, Stg_VIL_Mst_VehicleMaster1);
                if not success then begin
                    Stg_VIL_Mst_VehicleMaster1.Error := true;
                    Stg_VIL_Mst_VehicleMaster1."Error Message" := GetLastErrorText(); // Capturing the actual error
                    Stg_VIL_Mst_VehicleMaster1."Dim Created" := false;
                    Stg_VIL_Mst_VehicleMaster1."Dim No." := '';
                    Stg_VIL_Mst_VehicleMaster1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_VehicleMaster', Format(Stg_VIL_Mst_VehicleMaster1.Vehicle_Id), 'Failed', GetLastErrorText(), '');
                end else begin
                    if not Rec_Vehiclemast.Insert(true) then
                        Rec_Vehiclemast.Modify();

                    Stg_VIL_Mst_VehicleMaster1.Error := false;
                    Stg_VIL_Mst_VehicleMaster1."Error Message" := '';
                    Stg_VIL_Mst_VehicleMaster1."Dim Created" := true;
                    Stg_VIL_Mst_VehicleMaster1."Dim No." := DimValue_Veh.Code;
                    Stg_VIL_Mst_VehicleMaster1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_VehicleMaster', Format(Stg_VIL_Mst_VehicleMaster1.Vehicle_Id), 'Success', 'Success response', '');
                end;
                JsonArray.Add(JsonObj);
            until Stg_VIL_Mst_VehicleMaster1.Next() = 0;
        CallRestAPI(JsonArray);//AJ
    end;

    [TryFunction]
    Procedure CreateVehicleDim(var DimvalueVehicle: Record "Dimension Value"; Stg_VIL_Mst_VehicleMaster: Record Stg_VIL_Mst_VehicleMaster)
    var
    begin
        DimvalueVehicle.Validate("Dimension Code", 'VEHICLE');
        DimvalueVehicle.Validate(Code, Stg_VIL_Mst_VehicleMaster.VEHNO);
        DimvalueVehicle.Validate(Name, Stg_VIL_Mst_VehicleMaster.VEHNO);
        DimvalueVehicle.Validate("Staging Code", Stg_VIL_Mst_VehicleMaster.Vehicle_Id);
        // DimvalueVehicle.Validate(Blocked, Stg_VIL_Mst_VehicleMaster.ACTIVEFLAG);
        if Stg_VIL_Mst_VehicleMaster.ACTIVEFLAG then
            DimValue.Blocked := false else
            DimValue.Blocked := true;
    end;

    [TryFunction]
    Procedure CreateVehicleMaster(var VehMaster: Record "Vehicle Master"; Stg_VIL_Mst_VehicleMaster: Record Stg_VIL_Mst_VehicleMaster)
    var
    begin
        VehMaster.Validate(Vehicle_Id, Stg_VIL_Mst_VehicleMaster.Vehicle_Id);
        VehMaster.Validate(Vehicle_TypeId, Stg_VIL_Mst_VehicleMaster.Vehicle_TypeId);
        VehMaster.Validate(Vendor_Own, Stg_VIL_Mst_VehicleMaster.Vendor_Own);
        VehMaster.Validate(VEHNO, Stg_VIL_Mst_VehicleMaster.VEHNO);
        VehMaster.Validate(ACTIVEFLAG, Stg_VIL_Mst_VehicleMaster.ACTIVEFLAG);
        VehMaster.Validate("Vehicle Size", Stg_VIL_Mst_VehicleMaster."Vehicle Size");
        VehMaster.Validate("Vehicle Model", Stg_VIL_Mst_VehicleMaster."Vehicle Model");
        VehMaster.Validate(Veh_Manuf_Year, Stg_VIL_Mst_VehicleMaster.Veh_Manuf_Year);
        VehMaster.Validate(Veh_HUB, Stg_VIL_Mst_VehicleMaster.Veh_HUB);
        VehMaster.Validate(ConrtlbranchId, Stg_VIL_Mst_VehicleMaster.ConrtlbranchId);
        VehMaster.Validate("Updated By", Stg_VIL_Mst_VehicleMaster."Updated By");
        VehMaster.Validate("Updated On", Stg_VIL_Mst_VehicleMaster."Updated On");

    end;

    procedure ProcessClusterTransaction()
    var
        Sgt_VIl_Cluster_Mst1: Record Sgt_VIl_Cluster_Mst;
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Sgt_VIl_Cluster_Mst1.Reset();
        Sgt_VIl_Cluster_Mst1.SetRange(Error, false);
        //Sgt_VIl_Cluster_Mst1.SetRange("Dim Created", false);
        //Sgt_VIl_Cluster_Mst1.SetRange("Dim No.", '');
        if Sgt_VIl_Cluster_Mst1.FindSet() then
            repeat
                ClearLastError();
                if DimValue.Get('CLUSTER', Sgt_VIl_Cluster_Mst1."Cluster ID") then begin
                    // Update only non-AutoIncrement fields
                    DimValue.Validate(Name, Sgt_VIl_Cluster_Mst1."Cluster Name");
                    DimValue.Validate("Staging Code", Sgt_VIl_Cluster_Mst1.ClusterID);
                    DimValue.Modify();
                end else begin
                    // Insert new record safely
                    Clear(DimValue);
                    DimValue.Init();
                    DimValue.Validate("Dimension Code", 'CLUSTER');
                    DimValue.Validate(Code, Format(Sgt_VIl_Cluster_Mst1."Cluster ID"));
                    DimValue.Validate(Name, Sgt_VIl_Cluster_Mst1."Cluster Name");
                    DimValue.Validate("Staging Code", Sgt_VIl_Cluster_Mst1.ClusterID);
                    DimValue.Insert();
                end;
                Rec_ClusterMst.Init();
                success := CreateClustermaster(Rec_ClusterMst, Sgt_VIl_Cluster_Mst1);
                if not Rec_ClusterMst.Insert(true) then
                    Rec_ClusterMst.Modify();
                Sgt_VIl_Cluster_Mst1.Error := false;
                Sgt_VIl_Cluster_Mst1."Error Message" := '';
                Sgt_VIl_Cluster_Mst1."Dim Created" := true;
                Sgt_VIl_Cluster_Mst1."Dim No." := DimValue_Veh.Code;
                Sgt_VIl_Cluster_Mst1.Modify();
                JsonObj := CreateJsonData('Sgt_VIl_Cluster_Mst', Format(Sgt_VIl_Cluster_Mst1."Cluster ID"), 'Success', 'Success response', '');//AJ
                JsonArray.Add(JsonObj);//AJ
            until Sgt_VIl_Cluster_Mst1.Next() = 0;
        CallRestAPI(JsonArray);//AJ
    end;

    [TryFunction]

    procedure CreateClustermaster(var Clustmast: Record "Cluster Master"; Sgt_VIl_Cluster_Mst: Record Sgt_VIl_Cluster_Mst)
    var
    begin
        Clustmast.Validate("Cluster ID", Sgt_VIl_Cluster_Mst."Cluster ID");
        Clustmast.Validate("Cluster Name", Sgt_VIl_Cluster_Mst."Cluster Name");
        Clustmast.Validate("Adjecent CluserID", Sgt_VIl_Cluster_Mst."Adjecent CluserID");
        Clustmast.Validate(Is_Active, Sgt_VIl_Cluster_Mst.Is_Active);
        Clustmast.Validate(EntryBy, Sgt_VIl_Cluster_Mst.EntryBy);
        Clustmast.Validate(EntryDate, Sgt_VIl_Cluster_Mst.EntryDate);
        Clustmast.Validate("Updated By", Sgt_VIl_Cluster_Mst."Updated By");
        Clustmast.Validate("Updated On", Sgt_VIl_Cluster_Mst."Updated On");
        Clustmast.Validate(SubCID, Sgt_VIl_Cluster_Mst.SubCID);
        Clustmast.Validate("Cluster ID", Sgt_VIl_Cluster_Mst."Cluster ID");
        Clustmast.Validate(SubClusterName, Sgt_VIl_Cluster_Mst.SubClusterName);
        Clustmast.Validate(IsActive, Sgt_VIl_Cluster_Mst.IsActive);
    end;

    [TryFunction]
    Procedure CreateClusterDim(var DimvalueCluster: Record "Dimension Value"; Sgt_VIl_Cluster_Mst: Record Sgt_VIl_Cluster_Mst)
    var
    begin
        DimvalueCluster.Validate("Dimension Code", 'CLUSTER');
        DimvalueCluster.Validate(Code, Format(Sgt_VIl_Cluster_Mst."Cluster ID"));
        DimvalueCluster.Validate(Name, Sgt_VIl_Cluster_Mst."Cluster Name");
        DimvalueCluster.Validate("Staging Code", Sgt_VIl_Cluster_Mst.ClusterID);
        if Sgt_VIl_Cluster_Mst.IsActive then
            DimvalueCluster.Blocked := false else
            DimvalueCluster.Blocked := true;
    end;

    procedure ProcessSubClusterTransaction()
    var
        Stg_Vil_SubCluster_Mst1: Record Stg_Vil_SubCluster_Mst;
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Stg_Vil_SubCluster_Mst1.Reset();
        Stg_Vil_SubCluster_Mst1.SetRange(Error, false);
        //Stg_Vil_SubCluster_Mst1.SetRange("Dim Created", false);
        //Stg_Vil_SubCluster_Mst1.SetRange("Dim No.", '');
        if Stg_Vil_SubCluster_Mst1.FindSet() then
            repeat
                Clear(JsonObj);
                ClearLastError();
                if DimValue.Get('SUB CLUSTER', Stg_Vil_SubCluster_Mst1.SubCID) then begin
                    // Update only non-AutoIncrement fields
                    DimValue.Validate(Name, Stg_Vil_SubCluster_Mst1.SubClusterName);
                    DimValue.Validate("Staging Code", Stg_Vil_SubCluster_Mst1.ClusterID);
                    DimValue.Modify();
                end else begin
                    // Insert new record safely
                    Clear(DimValue);
                    DimValue.Init();
                    DimValue.Validate("Dimension Code", 'SUB CLUSTER');
                    DimValue.Validate(Code, Format(Stg_Vil_SubCluster_Mst1.SubCID));
                    DimValue.Validate(Name, Stg_Vil_SubCluster_Mst1.SubClusterName);
                    DimValue.Validate("Staging Code", Stg_Vil_SubCluster_Mst1.ClusterID);
                    DimValue.Insert();
                end;

                Stg_Vil_SubCluster_Mst1.Error := false;
                Stg_Vil_SubCluster_Mst1."Error Message" := '';
                Stg_Vil_SubCluster_Mst1."Dim Created" := true;
                Stg_Vil_SubCluster_Mst1."Dim No." := DimValue_SubCluster.Code;
                Stg_Vil_SubCluster_Mst1.Modify();
                JsonObj := CreateJsonData('Stg_Vil_SubCluster_Mst', Format(Stg_Vil_SubCluster_Mst1.SubCID), 'Success', 'Success response', '');//AJ
                JsonArray.Add(JsonObj);//AJ
            until Stg_Vil_SubCluster_Mst1.Next() = 0;
        CallRestAPI(JsonArray);
    end;

    [TryFunction]
    Procedure CreateSubClusterDim(var DimvalueSubCluster: Record "Dimension Value"; Stg_Vil_SubCluster_Mst: Record Stg_Vil_SubCluster_Mst)
    var
    begin
        DimvalueSubCluster.Validate("Dimension Code", 'SUB CLUSTER');
        DimvalueSubCluster.Validate(Code, Format(Stg_Vil_SubCluster_Mst.SubCID));
        DimvalueSubCluster.Validate(Name, Stg_Vil_SubCluster_Mst.SubClusterName);
        DimvalueSubCluster.Validate("Staging Code", Stg_Vil_SubCluster_Mst.ClusterID);
    end;


    procedure ProcesstCustomerAddress()
    var
        Stg_CustomerAddressMaster1: Record Stg_CustomerAddressMaster;
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
        Rec_customer: Record Customer;
    begin
        Clear(JsonArray);
        Stg_CustomerAddressMaster1.Reset();
        Stg_CustomerAddressMaster1.SetRange(Error, false);
        // Stg_CustomerAddressMaster1.SetRange("Address Created", false);
        // Stg_CustomerAddressMaster1.SetRange("Cust Id", 7444);
        // Stg_CustomerAddressMaster1.SetRange("Address Id", '16239');
        if Stg_CustomerAddressMaster1.FindSet() then
            repeat
                // IsCreate := false;
                // ClearLastError();
                // ShiptoAddress.SetRange(Code, Stg_CustomerAddressMaster1."Address Id");
                // ShiptoAddress.SetRange("Cust Id", Stg_CustomerAddressMaster1."Cust Id");

                // Rec_customer.Reset();
                // Rec_customer.SetRange("Customer ID", Stg_CustomerAddressMaster1."Cust Id");
                // if Rec_customer.FindFirst() then
                //     ShiptoAddress.SetRange("Customer No.", Rec_customer."No.")
                // else
                //     Error('Customer does not exist with the combination of Cust ID');
                // if not ShiptoAddress.FindFirst() then begin
                //     IsCreate := true;
                // end;
                // if IsCreate then
                //     ShiptoAddress.Init();
                // success := CreateCustomerAdd(Stg_CustomerAddressMaster1);

                if not CreateCustomerAdd(Stg_CustomerAddressMaster1) then begin
                    Stg_CustomerAddressMaster1.Error := true;
                    Stg_CustomerAddressMaster1."Error Message" := GetLastErrorText(); // Capturing the actual error
                    Stg_CustomerAddressMaster1."Address Created" := false;
                    Stg_CustomerAddressMaster1."Address No." := '';
                    Stg_CustomerAddressMaster1.Modify();
                    JsonObj := CreateJsonData('Stg_CustomerAddressMaster', Stg_CustomerAddressMaster1."Address Id", 'Failed', GetLastErrorText(), '');
                end else begin
                    // if IsCreate then begin
                    //     if not ShiptoAddress.Insert(true) then
                    //         ShiptoAddress.Modify();
                    // end else
                    //     ShiptoAddress.Modify();
                    Stg_CustomerAddressMaster1.Error := false;
                    Stg_CustomerAddressMaster1."Error Message" := '';
                    Stg_CustomerAddressMaster1."Address Created" := true;
                    Stg_CustomerAddressMaster1."Address No." := ShiptoAddress.Code;
                    Stg_CustomerAddressMaster1.Modify();
                    JsonObj := CreateJsonData('Stg_CustomerAddressMaster', Stg_CustomerAddressMaster1."Address Id", 'Success', 'Success response', '');
                end;
                JsonArray.Add(JsonObj);
                Commit();
            until Stg_CustomerAddressMaster1.Next() = 0;
        CallRestAPI(JsonArray);//AJ
    end;


    // Procedure CreateCustomerAdd(var ShiptoAdd: Record "Ship-to Address"; Stg_CustomerAddressMaster: Record Stg_CustomerAddressMaster)
    // var
    //     Rec_customer: Record Customer;
    //     Rec_PostCode: Record "Post Code";
    // begin
    //     ShiptoAdd.Validate(Code, Stg_CustomerAddressMaster."Address Id");
    //     ShiptoAdd.Validate("Cust Id", Stg_CustomerAddressMaster."Cust Id");
    //     Rec_customer.Reset();
    //     Rec_customer.SetRange("Customer ID", Stg_CustomerAddressMaster."Cust Id");
    //     if Rec_customer.FindFirst() then begin
    //         ShiptoAdd.Validate("Customer No.", Rec_customer."No.");
    //         ShiptoAdd.Validate(Name, Rec_customer.Name);
    //     end else
    //         exit;
    //     ShiptoAdd.Validate(Address, CopyStr(Stg_CustomerAddressMaster.Address_line1, 1, 100));
    //     ShiptoAdd.Validate("Address 2", CopyStr(Stg_CustomerAddressMaster.Address_line2, 50));
    //     ShiptoAdd.Validate(Address_line3, Stg_CustomerAddressMaster.Address_line3);
    //     ShiptoAdd.Validate("City Id", Stg_CustomerAddressMaster."City Id");
    //     ShiptoAdd.Validate("Country Id", Stg_CustomerAddressMaster."Country Id");
    //     ShiptoAdd.Validate(CreatedBy, Stg_CustomerAddressMaster.CreatedBy);
    //     ShiptoAdd.Validate(CreatedOn, Stg_CustomerAddressMaster.CreatedOn);
    //     ShiptoAdd.Validate("Updated By", Stg_CustomerAddressMaster."Updated By");
    //     ShiptoAdd.Validate("Updated On", Stg_CustomerAddressMaster."Updated On");
    //     ShiptoAdd.Validate("E-Mail", CopyStr(Stg_CustomerAddressMaster.Email, 1, 80));
    //     ShiptoAdd.Validate("Gst Exempt", Stg_CustomerAddressMaster."Gst Exempt");
    //     ShiptoAdd.Validate(State, Stg_CustomerAddressMaster."State Id");
    //     ShiptoAdd.Validate("GST Registration No.", Stg_CustomerAddressMaster.Gstin);
    //     ShiptoAdd.Validate(IsBillingAddress, Stg_CustomerAddressMaster.IsBillingAddress);
    //     ShiptoAdd.Validate("Registered On", Stg_CustomerAddressMaster."Registered On");
    //     ShiptoAdd.Validate("Phone No.", CopyStr(Stg_CustomerAddressMaster.Phone, 1, 30));
    //     ShiptoAdd.Validate(ActiveFlag, Stg_CustomerAddressMaster.ActiveFlag);
    //     Rec_PostCode.Reset();
    //     Rec_PostCode.SetRange(Code, Stg_CustomerAddressMaster."Pin Code");
    //     if Rec_PostCode.FindFirst() then begin
    //         ShiptoAdd.Validate("Post Code", Rec_PostCode.Code);
    //     end;
    //     if Stg_CustomerAddressMaster.Gstin <> '' then begin
    //         ShiptoAdd.Validate("Ship-to GST Customer Type", ShiptoAdd."Ship-to GST Customer Type"::Registered);
    //     end;
    //     Rec_customer.Reset();
    //     Rec_customer.SetRange("No.", ShiptoAdd."Customer No.");
    //     Rec_customer.SetRange("Customer ID", ShiptoAdd."Cust Id");
    //     if Rec_customer.FindFirst() then begin
    //         if Rec_customer."GST Registration No." <> '' then
    //             ShiptoAdd.Validate("Ship-to GST Customer Type", ShiptoAdd."Ship-to GST Customer Type"::Registered);
    //     end;
    // end;


    [TryFunction]
    Procedure CreateCustomerAdd(Stg_CustomerAddressMaster: Record Stg_CustomerAddressMaster)
    var
        Rec_customer: Record Customer;
        Rec_PostCode: Record "Post Code";
        ShiptoAdd: Record "Ship-to Address";
        IsCreate: Boolean;
    begin
        ShiptoAddress.SetRange(Code, Stg_CustomerAddressMaster."Address Id");
        ShiptoAddress.SetRange("Cust Id", Stg_CustomerAddressMaster."Cust Id");

        Rec_customer.Reset();
        Rec_customer.SetRange("Customer ID", Stg_CustomerAddressMaster."Cust Id");
        if Rec_customer.FindFirst() then
            ShiptoAddress.SetRange("Customer No.", Rec_customer."No.")
        else
            Error('Customer does not exist with the combination of Cust ID');
        if not ShiptoAddress.FindFirst() then begin
            IsCreate := true;
        end;
        if IsCreate then
            ShiptoAddress.Init();
        ShiptoAdd.Validate(Code, Stg_CustomerAddressMaster."Address Id");
        ShiptoAdd.Validate("Cust Id", Stg_CustomerAddressMaster."Cust Id");
        ShiptoAdd.Validate("Customer No.", Rec_customer."No.");
        ShiptoAdd.Validate(Name, Rec_customer.Name);
        ShiptoAdd.Validate(Address, Stg_CustomerAddressMaster.Address_line1);
        ShiptoAdd.Validate("Address 2", Stg_CustomerAddressMaster.Address_line2);
        ShiptoAdd.Validate(Address_line3, Stg_CustomerAddressMaster.Address_line3);
        ShiptoAdd.Validate("City Id", Stg_CustomerAddressMaster."City Id");
        ShiptoAdd.Validate("Country Id", Stg_CustomerAddressMaster."Country Id");
        ShiptoAdd.Validate(CreatedBy, Stg_CustomerAddressMaster.CreatedBy);
        ShiptoAdd.Validate(CreatedOn, Stg_CustomerAddressMaster.CreatedOn);
        ShiptoAdd.Validate("Updated By", Stg_CustomerAddressMaster."Updated By");
        ShiptoAdd.Validate("Updated On", Stg_CustomerAddressMaster."Updated On");
        ShiptoAdd.Validate("E-Mail", CopyStr(Stg_CustomerAddressMaster.Email, 1, 80));
        ShiptoAdd.Validate("Gst Exempt", Stg_CustomerAddressMaster."Gst Exempt");
        ShiptoAdd.Validate(State, Stg_CustomerAddressMaster."State Id");
        ShiptoAdd.Validate("GST Registration No.", Stg_CustomerAddressMaster.Gstin);
        ShiptoAdd.Validate(IsBillingAddress, Stg_CustomerAddressMaster.IsBillingAddress);
        ShiptoAdd.Validate("Registered On", Stg_CustomerAddressMaster."Registered On");
        ShiptoAdd.Validate("Phone No.", CopyStr(Stg_CustomerAddressMaster.Phone, 1, 30));
        ShiptoAdd.Validate(ActiveFlag, Stg_CustomerAddressMaster.ActiveFlag);

        Rec_PostCode.Reset();
        Rec_PostCode.SetRange(Code, Stg_CustomerAddressMaster."Pin Code");
        if Rec_PostCode.FindFirst() then begin
            ShiptoAdd.Validate("Post Code", Rec_PostCode.Code);
        end;
        if Stg_CustomerAddressMaster.Gstin <> '' then begin
            ShiptoAdd.Validate("Ship-to GST Customer Type", ShiptoAdd."Ship-to GST Customer Type"::Registered);
        end;
        // Rec_customer.Reset();
        // Rec_customer.SetRange("No.", ShiptoAdd."Customer No.");
        // Rec_customer.SetRange("Customer ID", ShiptoAdd."Cust Id");
        // if Rec_customer.FindFirst() then begin
        if Rec_customer."GST Registration No." <> '' then
            ShiptoAdd.Validate("Ship-to GST Customer Type", ShiptoAdd."Ship-to GST Customer Type"::Registered);
        // end;
        if IsCreate then
            ShiptoAdd.Insert()
        else
            ShiptoAdd.Modify();
    end;

    procedure ProcessGeneralmMster()
    var
        Stg_VIL_General_Master1: Record Stg_VIL_General_Master;
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Stg_VIL_General_Master1.Reset();
        Stg_VIL_General_Master1.SetRange(Error, false);
        //  Stg_VIL_General_Master1.SetRange("Gen Created", false);
        // Stg_VIL_General_Master1.SetRange("Gen No.", '');
        if Stg_VIL_General_Master1.FindSet() then
            repeat
                Clear(JsonObj);
                ClearLastError();
                GeneralMaster.Init();
                success := CreateGeneralMaster(GeneralMaster, Stg_VIL_General_Master1);
                if not success then begin
                    Stg_VIL_General_Master1.Error := true;
                    Stg_VIL_General_Master1."Error Message" := GetLastErrorText(); // Capturing the actual error
                    Stg_VIL_General_Master1."Gen Created" := false;
                    Stg_VIL_General_Master1."Gen No." := 0;
                    Stg_VIL_General_Master1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_General_Master', Format(Stg_VIL_General_Master1."Gen ID"), 'Failed', GetLastErrorText(), '');
                end else begin
                    if not GeneralMaster.Insert(true) then
                        GeneralMaster.Modify();
                    Stg_VIL_General_Master1.Error := false;
                    Stg_VIL_General_Master1."Error Message" := '';
                    Stg_VIL_General_Master1."Gen Created" := true;
                    Stg_VIL_General_Master1."Gen No." := GeneralMaster."Gen ID";
                    Stg_VIL_General_Master1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_General_Master', Format(Stg_VIL_General_Master1."Gen ID"), 'Success', 'Success response', '');
                end;
                JsonArray.Add(JsonObj);
            until Stg_VIL_General_Master1.Next() = 0;
        CallRestAPI(JsonArray);//AJ
    end;

    [TryFunction]
    procedure CreateGeneralMaster(var Rec_GenMaster: Record "General Master"; Stg_VIL_General_Master: Record Stg_VIL_General_Master)
    var
    begin
        Rec_GenMaster.Validate("Gen ID", Stg_VIL_General_Master."Gen ID");
        Rec_GenMaster.Validate("Code ID", Stg_VIL_General_Master."Code ID");
        Rec_GenMaster.Validate("Code Type", Stg_VIL_General_Master."Code Type");
        Rec_GenMaster.Validate("Code Description", Stg_VIL_General_Master."Code Description");
        Rec_GenMaster.Validate(IsActive, Stg_VIL_General_Master.IsActive);
        Rec_GenMaster.Validate("Status Code", Stg_VIL_General_Master."Status Code");
        Rec_GenMaster.Validate("Entry By", Stg_VIL_General_Master."Entry By");
        Rec_GenMaster.Validate("Date And Time", Stg_VIL_General_Master."Date And Time");
        Rec_GenMaster.Validate(LastUpdatedBy, Stg_VIL_General_Master.LastUpdatedBy);
        Rec_GenMaster.Validate(LastUpdatedDate, Stg_VIL_General_Master.LastUpdatedDate);
        Rec_GenMaster.Validate(CodeAccess, Stg_VIL_General_Master.CodeAccess);

    end;

    procedure ProcessVendor()
    var
        Stg_VIL_Mst_VendorMaster1: Record Stg_VIL_Mst_VendorMaster;
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Stg_VIL_Mst_VendorMaster1.Reset();
        Stg_VIL_Mst_VendorMaster1.SetRange(Error, false);
        // Stg_VIL_Mst_VendorMaster1.SetRange("Vendor Created", false);
        //Stg_VIL_Mst_VendorMaster1.SetRange("Vendor No.", '');
        if Stg_VIL_Mst_VendorMaster1.FindSet() then
            repeat
                Clear(JsonObj);
                ClearLastError();
                Irec_Vendor.Init();
                success := CreateVendorMaster(Irec_Vendor, Stg_VIL_Mst_VendorMaster1);
                if not success then begin
                    Stg_VIL_Mst_VendorMaster1.Error := true;
                    Stg_VIL_Mst_VendorMaster1."Error Message" := GetLastErrorText(); // Capturing the actual error
                    Stg_VIL_Mst_VendorMaster1."Vendor Created" := false;
                    Stg_VIL_Mst_VendorMaster1."Vendor No." := '';
                    Stg_VIL_Mst_VendorMaster1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_VendorMaster', Format(Stg_VIL_Mst_VendorMaster1."Vendor Id"), 'Failed', GetLastErrorText(), '');
                end else begin
                    if not Irec_Vendor.Insert(true) then
                        Irec_Vendor.Modify();
                    Stg_VIL_Mst_VendorMaster1.Error := false;
                    Stg_VIL_Mst_VendorMaster1."Error Message" := '';
                    Stg_VIL_Mst_VendorMaster1."Vendor Created" := true;
                    Stg_VIL_Mst_VendorMaster1."Vendor No." := Irec_Vendor."No.";
                    Stg_VIL_Mst_VendorMaster1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_VendorMaster', Format(Stg_VIL_Mst_VendorMaster1."Vendor Id"), 'Success', 'Success response', '');
                end;
                JsonArray.Add(JsonObj);
            until Stg_VIL_Mst_VendorMaster1.Next() = 0;
        CallRestAPI(JsonArray);//AJ
    end;

    [TryFunction]
    procedure CreateVendorMaster(var Rec_Vendor: Record Vendor; Stg_VIL_Mst_VendorMaster: Record Stg_VIL_Mst_VendorMaster)
    var
        Rec_subcity: Record Stg_VIL_Mst_SubCity;
        Stg_VIL_Pincode_Mst: Record Stg_VIL_Pincode_Mst;
        Stg_VIL_Mst_Gen: Record Stg_VIL_General_Master;
        Stg_VIL_Mst_Users: Record Stg_VIL_Mst_Users;
        Rec_State: Record State;
    begin

        Rec_Vendor.Validate("No.", Stg_VIL_Mst_VendorMaster."Vendor Code");
        Rec_Vendor.Validate(Name, Stg_VIL_Mst_VendorMaster."Vendor Name");
        Rec_Vendor.Validate("Vendor Id", Stg_VIL_Mst_VendorMaster."Vendor Id");
        //Rec_Vendor.Validate("Vendor Type Id", Stg_VIL_Mst_VendorMaster."Vendor Type Id");
        Rec_State.Reset();
        Rec_State.SetRange(Code, Stg_VIL_Mst_VendorMaster."State Id");
        if Rec_State.FindFirst() then begin
            Rec_Vendor.Validate("State Code", Stg_VIL_Mst_VendorMaster."State Id");
        end;
        Rec_Vendor.Validate("P.A.N. No.", Stg_VIL_Mst_VendorMaster."PAN No");
        Rec_Vendor.Validate(Address, CopyStr(Stg_VIL_Mst_VendorMaster."Default Address 1", 1, 100));
        Rec_Vendor.Validate("Address 2", CopyStr(Stg_VIL_Mst_VendorMaster."Default Address 2", 1, 50));
        Rec_Vendor.Validate(ISPanNo, Stg_VIL_Mst_VendorMaster.ISPanNo);
        Rec_Vendor.Validate(msme_wef, Stg_VIL_Mst_VendorMaster.msme_wef);
        Rec_Vendor.Validate("vendor Bank Account No", Stg_VIL_Mst_VendorMaster."Account No");
        Rec_Vendor.Validate("Bank Name", Stg_VIL_Mst_VendorMaster."Bank Name");
        Rec_Vendor.Validate("Vendor Ifsc Code", Stg_VIL_Mst_VendorMaster."Ifsc Code");
        Rec_Vendor.Validate("Beneficiary Name", Stg_VIL_Mst_VendorMaster."Beneficiary Name");
        Rec_Vendor.Validate("Country Id", Stg_VIL_Mst_VendorMaster."Country Id");
        Rec_Vendor.Validate("Post Code", Stg_VIL_Pincode_Mst.Pincode);
        Rec_Vendor.Validate("GST Registration No.", Stg_VIL_Mst_VendorMaster.Gstin);
        Rec_Vendor.Validate("Phone No.", Stg_VIL_Mst_VendorMaster."Phone Number");
        Rec_Vendor.Validate("MSME Registered", Stg_VIL_Mst_VendorMaster.regMSMED);
        Rec_Vendor.Validate("Payment Terms Code", Stg_VIL_Mst_VendorMaster."Credit Period");
        Rec_Vendor.Validate("Payment Method Code", Stg_VIL_Mst_VendorMaster."Mode Of Payment");
        Rec_Vendor.Validate("Marchent Code", Stg_VIL_Mst_VendorMaster."Marchent Code");
        Rec_Vendor.Validate("Marchent Type", Stg_VIL_Mst_VendorMaster."Marchent Type");
        Rec_Vendor.Validate("Vendor Type Id", Stg_VIL_Mst_VendorMaster."Vendor Type Id");
        Rec_Vendor.Validate(VENDORBRCD, Stg_VIL_Mst_VendorMaster.VENDORBRCD);
        Rec_Vendor.Validate(BIO_MID, Stg_VIL_Mst_VendorMaster.BIO_MID);
        Rec_Vendor.Validate("Credit Nature", Stg_VIL_Mst_VendorMaster."Credit Nature");
        Rec_Vendor.Validate(RIL_MID, Stg_VIL_Mst_VendorMaster.RIL_MID);
        Rec_Vendor.Validate(VIL_MID, Stg_VIL_Mst_VendorMaster.VIL_MID);
        Rec_Vendor.Validate(NPL_MID, Stg_VIL_Mst_VendorMaster.NPL_MID);
        Rec_Vendor.Validate(Longitude, Stg_VIL_Mst_VendorMaster.Longitude);
        Rec_Vendor.Validate(Latitude, Stg_VIL_Mst_VendorMaster.Latitude);
        Rec_Vendor.Validate(rcm_fcm, Stg_VIL_Mst_VendorMaster.rcm_fcm);
        Rec_Vendor.Validate(VendorDiscount, Stg_VIL_Mst_VendorMaster.VendorDiscount);
        Rec_Vendor.Validate(IsActive, Stg_VIL_Mst_VendorMaster.IsActive);
        Rec_Vendor.Validate("Vendor Posting Group", Stg_VIL_Mst_VendorMaster.VendorPostingGroup);
        Rec_Vendor.Validate("Gen. Bus. Posting Group", 'DOMESTIC');
        Rec_Vendor.Validate(IsPanLinkedAdhar, Stg_VIL_Mst_VendorMaster.IsPanLinkedAdhar);
        if (Rec_Vendor."P.A.N. No." <> '') and (Rec_Vendor."State Code" <> '') and (Rec_Vendor."GST Registration No." = '') then
            Rec_Vendor.Validate("GST Vendor Type", Rec_Vendor."GST Vendor Type"::Unregistered);
        if not Rec_Vendor."Ben Vendor Status" then
            Rec_Vendor."Ben Vendor Status" := true;
    end;

    procedure ProcessUserTransaction()
    var
        Stg_VIL_Mst_Users1: Record Stg_VIL_Mst_Users;
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Stg_VIL_Mst_Users1.Reset();
        Stg_VIL_Mst_Users1.SetRange(Error, false);
        // Stg_VIL_Mst_Users1.SetRange("User Created", false);
        // Stg_VIL_Mst_Users1.SetRange("User No.", '');
        if Stg_VIL_Mst_Users1.FindSet() then
            repeat
                Clear(JsonObj);
                ClearLastError();
                UserMaster.Init();
                success := CreateUsers(UserMaster, Stg_VIL_Mst_Users1);
                if not success then begin
                    Stg_VIL_Mst_Users1.Error := true;
                    Stg_VIL_Mst_Users1."Error Message" := GetLastErrorText(); // Capturing the actual error
                    Stg_VIL_Mst_Users1."User Created" := false;
                    Stg_VIL_Mst_Users1."User No." := '';
                    Stg_VIL_Mst_Users1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_Users', Stg_VIL_Mst_Users1."User Id", 'Failed', GetLastErrorText(), '');
                end else begin
                    if not UserMaster.Insert(true) then
                        UserMaster.Modify();
                    Stg_VIL_Mst_Users1.Error := false;
                    Stg_VIL_Mst_Users1."Error Message" := '';
                    Stg_VIL_Mst_Users1."User Created" := true;
                    Stg_VIL_Mst_Users1."User No." := UserMaster."User Id";
                    Stg_VIL_Mst_Users1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_Users', Stg_VIL_Mst_Users1."User Id", 'Success', 'Success response', '');
                end;
                JsonArray.Add(JsonObj);
            until Stg_VIL_Mst_Users1.Next() = 0;
        CallRestAPI(JsonArray);//AJ
    end;

    [TryFunction]
    procedure CreateUsers(var Rec_usermst: Record "User Master"; Stg_VIL_Mst_Users: Record Stg_VIL_Mst_Users)
    var
    begin
        Rec_usermst.Validate(Id, Stg_VIL_Mst_Users.Id);
        Rec_usermst.Validate("User Id", Stg_VIL_Mst_Users."User Id");
        Rec_usermst.Validate(Name, Stg_VIL_Mst_Users.Name);
        Rec_usermst.Validate("Branch Id", Stg_VIL_Mst_Users."Branch Id");
        Rec_usermst.Validate("Emp Id", Stg_VIL_Mst_Users."Emp Id");
        Rec_usermst.Validate("Phone No", Stg_VIL_Mst_Users."Phone No");
        Rec_usermst.Validate(Status, Stg_VIL_Mst_Users.Status);
        Rec_usermst.Validate("EntryBy", Stg_VIL_Mst_Users."EntryBy");
        Rec_usermst.Validate("EntryDate", Stg_VIL_Mst_Users."EntryDate");
        Rec_usermst.Validate(LastUpdatedBy, Stg_VIL_Mst_Users.LastUpdatedBy);
        Rec_usermst.Validate(LastUpdatedDate, Stg_VIL_Mst_Users.LastUpdatedDate);
        Rec_usermst.Validate(Gender, Stg_VIL_Mst_Users.Gender);
        Rec_usermst.Validate(DOJ_ORG, Stg_VIL_Mst_Users.DOJ_ORG);
        Rec_usermst.Validate(EmistID, Stg_VIL_Mst_Users.EmistID);
    end;

    procedure ProcessCityTransaction()
    var
        Stg_VIL_Mst_City1: Record Stg_VIL_Mst_City;
        Rec_CityMst: Record "City Master";
        Stg_VIL_Mst_City: Record Stg_VIL_Mst_City;
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Stg_VIL_Mst_City.Reset();
        if Stg_VIL_Mst_City.FindSet() then
            repeat
                Clear(JsonObj);
                Rec_CityMst.Init();
                Rec_CityMst.Validate(id, Stg_VIL_Mst_City.Id);
                Rec_CityMst.Validate("City Id", Stg_VIL_Mst_City."City Id");
                Rec_CityMst.Validate("City Name", Stg_VIL_Mst_City."City Name");
                Rec_CityMst.Validate("State Id", Stg_VIL_Mst_City."State Id");
                Rec_CityMst.Validate(CntrlbrId, Stg_VIL_Mst_City.CntrlbrId);
                Rec_CityMst.Validate(CntrlbrId, Stg_VIL_Mst_City.CntrlbrId);
                if not Rec_CityMst.Insert() then
                    Rec_CityMst.Modify();
                Stg_VIL_Mst_City."City Created" := true;
                Stg_VIL_Mst_City."City No." := Rec_CityMst."City Id";
                Stg_VIL_Mst_City.Modify();
                JsonObj := CreateJsonData('Stg_VIL_Mst_City', Stg_VIL_Mst_City."City Id", 'Success', 'Success response', '');//AJ
                JsonArray.Add(JsonObj);//AJ
            until Stg_VIL_Mst_City.Next() = 0;
        CallRestAPI(JsonArray);//AJ
    end;

    procedure ProcessDriverTransaction()
    var
        Stg_VIL_Mst_DriverMaster1: Record Stg_VIL_Mst_DriverMaster;
        DimDriver: Record "Dimension Value";
        DimManualDriver: Record "Dimension Value";
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Stg_VIL_Mst_DriverMaster1.Reset();
        Stg_VIL_Mst_DriverMaster1.SetRange(Error, false);
        // Stg_VIL_Mst_DriverMaster1.SetRange("Driver Created", false);
        // Stg_VIL_Mst_DriverMaster1.SetRange("Driver No", '');
        if Stg_VIL_Mst_DriverMaster1.FindSet() then
            repeat

                ClearLastError();
                DriverMaster.Init();
                success := CreateDriver(DriverMaster, Stg_VIL_Mst_DriverMaster1);
                if not success then begin
                    Stg_VIL_Mst_DriverMaster1.Error := true;
                    Stg_VIL_Mst_DriverMaster1."Error Message" := GetLastErrorText(); // Capturing the actual error
                    Stg_VIL_Mst_DriverMaster1."Driver Created" := false;
                    Stg_VIL_Mst_DriverMaster1."Driver No" := '';
                    Stg_VIL_Mst_DriverMaster1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_DriverMaster', Stg_VIL_Mst_DriverMaster1."Driver Id", 'Failed', GetLastErrorText(), '');
                end else begin
                    if not DriverMaster.Insert(true) then
                        DriverMaster.Modify();
                    Stg_VIL_Mst_DriverMaster1.Error := false;
                    Stg_VIL_Mst_DriverMaster1."Error Message" := '';
                    Stg_VIL_Mst_DriverMaster1."Driver Created" := true;
                    Stg_VIL_Mst_DriverMaster1."Driver No" := DriverMaster."Driver Id";
                    Stg_VIL_Mst_DriverMaster1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_DriverMaster', Stg_VIL_Mst_DriverMaster1."Driver Id", 'Success', 'Success response', '');
                end;
                //Driver dim
                if DimDriver.Get('DRIVER', Stg_VIL_Mst_DriverMaster1."Driver Id") then begin
                    DimDriver.Validate(Name, Stg_VIL_Mst_DriverMaster1."Driver Name");
                    //  DimDriver.Validate("Staging Code",Stg_VIL_Mst_DriverMaster1.ZROCardNumber);
                    DimDriver.Modify();
                end else begin
                    Clear(DimDriver);
                    DimDriver.Init();
                    DimDriver.Validate("Dimension Code", 'DRIVER');
                    DimDriver.Validate(Code, Stg_VIL_Mst_DriverMaster1."Driver Id");
                    DimDriver.Validate(Name, Stg_VIL_Mst_DriverMaster1."Driver Name");
                    // DimDriver.Validate("Staging Code", Stg_VIL_Mst_DriverMaster1.ZoneId);
                    DimDriver.Insert();
                end;
                //Driver MANUAL dim
                if DimManualDriver.Get('MANUAL DRIVER', Stg_VIL_Mst_DriverMaster1.Manual_Driver_Code) then begin
                    DimManualDriver.Validate(Name, Stg_VIL_Mst_DriverMaster1."Driver Name");
                    //  DimDriver.Validate("Staging Code",Stg_VIL_Mst_DriverMaster1.ZROCardNumber);
                    DimManualDriver.Modify();
                end else begin
                    Clear(DimManualDriver);
                    DimManualDriver.Init();
                    DimManualDriver.Validate("Dimension Code", 'MANUAL DRIVER');
                    DimManualDriver.Validate(Code, Stg_VIL_Mst_DriverMaster1.Manual_Driver_Code);
                    DimManualDriver.Validate(Name, Stg_VIL_Mst_DriverMaster1."Driver Name");
                    // DimDriver.Validate("Staging Code", Stg_VIL_Mst_DriverMaster1.ZoneId);
                    DimManualDriver.Insert();
                end;
                JsonArray.Add(JsonObj);
            until Stg_VIL_Mst_DriverMaster1.Next() = 0;
        CallRestAPI(JsonArray);//AJ
    end;


    [TryFunction]
    procedure CreateDriver(var Rec_DriverMaster: Record "Driver Master"; Stg_VIL_Mst_DriverMaster: Record Stg_VIL_Mst_DriverMaster)
    var
    begin
        Rec_DriverMaster.Validate("Driver Id", Stg_VIL_Mst_DriverMaster."Driver Id");
        Rec_DriverMaster.Validate("Driver Type_Id", Stg_VIL_Mst_DriverMaster."Driver Type_Id");
        Rec_DriverMaster.Validate("Driver Name", Stg_VIL_Mst_DriverMaster."Driver Name");
        Rec_DriverMaster.Validate("Driver Location", Stg_VIL_Mst_DriverMaster."Driver Location");
        Rec_DriverMaster.Validate(License_No, Stg_VIL_Mst_DriverMaster.License_No);
        Rec_DriverMaster.Validate(Telno, Stg_VIL_Mst_DriverMaster.Telno);
        Rec_DriverMaster.Validate("Mobile No", Stg_VIL_Mst_DriverMaster."Mobile No");
        Rec_DriverMaster.Validate(P_Address, Stg_VIL_Mst_DriverMaster.P_Address);
        Rec_DriverMaster.Validate(P_City, Stg_VIL_Mst_DriverMaster.P_City);
        Rec_DriverMaster.Validate(P_Pincode, Stg_VIL_Mst_DriverMaster.P_Pincode);
        Rec_DriverMaster.Validate(C_Address, Stg_VIL_Mst_DriverMaster.C_Address);
        Rec_DriverMaster.Validate(C_City, Stg_VIL_Mst_DriverMaster.C_City);
        Rec_DriverMaster.Validate(C_Pincode, Stg_VIL_Mst_DriverMaster.C_Pincode);
        Rec_DriverMaster.Validate(Driver_Status, Stg_VIL_Mst_DriverMaster.Driver_Status);
        Rec_DriverMaster.Validate(Manual_Driver_Code, Stg_VIL_Mst_DriverMaster.Manual_Driver_Code);
        Rec_DriverMaster.Validate("Payment Mode", Stg_VIL_Mst_DriverMaster."Payment Mode");
        Rec_DriverMaster.Validate(Happay_Name, Stg_VIL_Mst_DriverMaster.Happay_Name);
        Rec_DriverMaster.Validate(Happay_UserId, Stg_VIL_Mst_DriverMaster.Happay_UserId);
        Rec_DriverMaster.Validate(Happay_WalletId, Stg_VIL_Mst_DriverMaster.Happay_WalletId);
        Rec_DriverMaster.Validate(ZROCardNumber, Stg_VIL_Mst_DriverMaster.ZROCardNumber);
        Rec_DriverMaster.Validate(ZROPhoneNumber, Stg_VIL_Mst_DriverMaster.ZROPhoneNumber);
        Rec_DriverMaster.Validate(ACTIVEFLAG, Stg_VIL_Mst_DriverMaster.ACTIVEFLAG);
        Rec_DriverMaster.Validate(EntryBy, Stg_VIL_Mst_DriverMaster.EntryBy);
        Rec_DriverMaster.Validate(EntryDate, Stg_VIL_Mst_DriverMaster.EntryDate);
        Rec_DriverMaster.Validate("Updated By", Stg_VIL_Mst_DriverMaster."Updated By");
        Rec_DriverMaster.Validate("Updated On", Stg_VIL_Mst_DriverMaster."Updated On");
    end;

    procedure ProcessCustomerGroupTransaction()
    var
        Stg_VIL_CustomerPostingGrp1: Record Stg_VIL_Mst_Customer_Group;
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Stg_VIL_CustomerPostingGrp1.Reset();
        Stg_VIL_CustomerPostingGrp1.SetRange(Error, false);
        // Stg_VIL_CustomerPostingGrp1.SetRange("Custgroup Created", false);
        // Stg_VIL_CustomerPostingGrp1.SetRange("Custgroup No.", '');
        if Stg_VIL_CustomerPostingGrp1.FindSet() then
            repeat
                Clear(JsonObj);
                ClearLastError();
                Customergroup.Init();
                success := CreateCustomerPostingGroup(Customergroup, Stg_VIL_CustomerPostingGrp1);
                if not success then begin
                    Stg_VIL_CustomerPostingGrp1.Error := true;
                    Stg_VIL_CustomerPostingGrp1."Error Message" := GetLastErrorText(); // Capturing the actual error
                    Stg_VIL_CustomerPostingGrp1."Custgroup Created" := false;
                    Stg_VIL_CustomerPostingGrp1."Custgroup No." := '';
                    Stg_VIL_CustomerPostingGrp1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_Customer_Group', Format(Stg_VIL_CustomerPostingGrp1."Group ID"), 'Failed', GetLastErrorText(), '');//AJ
                end else begin
                    if not Customergroup.Insert(true) then
                        Customergroup.Modify();
                    Stg_VIL_CustomerPostingGrp1.Error := false;
                    Stg_VIL_CustomerPostingGrp1."Error Message" := '';
                    Stg_VIL_CustomerPostingGrp1."Custgroup Created" := true;
                    Stg_VIL_CustomerPostingGrp1."Custgroup No." := Customergroup."Group Code";
                    Stg_VIL_CustomerPostingGrp1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_Customer_Group', Format(Stg_VIL_CustomerPostingGrp1."Group ID"), 'Success', 'Success response', '');//AJ
                end;
                JsonArray.Add(JsonObj);//AJ
            until Stg_VIL_CustomerPostingGrp1.Next() = 0;
        CallRestAPI(JsonArray);//AJ
    end;

    [TryFunction]
    procedure CreateCustomerPostingGroup(var Rec_CustomerGroup: Record "Customer Group"; Stg_VIL_CustomerPostingGrp: Record Stg_VIL_Mst_Customer_Group)
    var
    begin

        Rec_CustomerGroup.Validate("Group ID", Stg_VIL_CustomerPostingGrp."Group ID");
        Rec_CustomerGroup.Validate("Group Code", Stg_VIL_CustomerPostingGrp."Group Code");
        Rec_CustomerGroup.Validate("Group Name", Stg_VIL_CustomerPostingGrp."Group Name");
        Rec_CustomerGroup.Validate(Active, Stg_VIL_CustomerPostingGrp.Active);
        Rec_CustomerGroup.Validate("User ID", Stg_VIL_CustomerPostingGrp."User ID");
        Rec_CustomerGroup.Validate("Is Main Group", Stg_VIL_CustomerPostingGrp."Is Main Group");
        Rec_CustomerGroup.Validate("Main Grp Code", Stg_VIL_CustomerPostingGrp."Main Grp Code");
        Rec_CustomerGroup.Validate("Date & Time", Stg_VIL_CustomerPostingGrp."Date & Time");

    end;

    procedure ProcessChargeTransaction()
    var
        Stg_VIL_Mst_Charge1: Record Stg_VIL_Mst_Charge;
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Stg_VIL_Mst_Charge1.Reset();
        Stg_VIL_Mst_Charge1.SetRange(Error, false);
        //Stg_VIL_Mst_Charge1.SetRange("Charge Created", false);
        //Stg_VIL_Mst_Charge1.SetRange("Charge No.", '');
        if Stg_VIL_Mst_Charge1.FindSet() then
            repeat
                Clear(JsonObj);
                ClearLastError();
                ChargeMaster.Init();
                success := CreateCharge(ChargeMaster, Stg_VIL_Mst_Charge1);
                if not success then begin
                    Stg_VIL_Mst_Charge1.Error := true;
                    Stg_VIL_Mst_Charge1."Error Message" := GetLastErrorText(); // Capturing the actual error
                    Stg_VIL_Mst_Charge1."Charge Created" := false;
                    Stg_VIL_Mst_Charge1."Charge No." := '';
                    Stg_VIL_Mst_Charge1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_Charge', Format(Stg_VIL_Mst_Charge1."Charge Id"), 'Failed', GetLastErrorText(), '');
                end else begin
                    if not ChargeMaster.Insert(true) then
                        ChargeMaster.Modify();
                    Stg_VIL_Mst_Charge1.Error := false;
                    Stg_VIL_Mst_Charge1."Error Message" := '';
                    Stg_VIL_Mst_Charge1."Charge Created" := true;
                    Stg_VIL_Mst_Charge1."Charge No." := ChargeMaster."Charge Code";
                    Stg_VIL_Mst_Charge1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_Charge', Format(Stg_VIL_Mst_Charge1."Charge Id"), 'Success', 'Success response', '');
                end;
                JsonArray.Add(JsonObj);
            until Stg_VIL_Mst_Charge1.Next() = 0;
        CallRestAPI(JsonArray);//AJ
    end;

    [TryFunction]
    procedure CreateCharge(var Rec_ChargeMaster: Record "Charge Master"; Stg_VIL_Mst_Charge: Record Stg_VIL_Mst_Charge)
    var
    begin
        Rec_ChargeMaster.Validate("Charge Id", Stg_VIL_Mst_Charge."Charge Id");
        Rec_ChargeMaster.Validate("ChargeType Id", Stg_VIL_Mst_Charge."ChargeType Id");
        Rec_ChargeMaster.Validate("Charge Code", Stg_VIL_Mst_Charge."Charge Code");
        Rec_ChargeMaster.Validate("Charge Name", Stg_VIL_Mst_Charge."Charge Name");
        Rec_ChargeMaster.Validate("Operator Sign", Stg_VIL_Mst_Charge."Operator Sign");
        Rec_ChargeMaster.Validate("BasedOn", Stg_VIL_Mst_Charge."BasedOn");
        Rec_ChargeMaster.Validate("AccCode", Stg_VIL_Mst_Charge."AccCode");
        Rec_ChargeMaster.Validate(Narration, Stg_VIL_Mst_Charge.Narration);
        Rec_ChargeMaster.Validate(SGstApplicable, Stg_VIL_Mst_Charge.SGstApplicable);
        Rec_ChargeMaster.Validate(IsActive, Stg_VIL_Mst_Charge.IsActive);
        Rec_ChargeMaster.Validate("Updated By", Stg_VIL_Mst_Charge."Updated By");
        Rec_ChargeMaster.Validate("Updated On", Stg_VIL_Mst_Charge."Updated On");
        Rec_ChargeMaster.Validate(CreatedBy, Stg_VIL_Mst_Charge.CreatedBy);
        Rec_ChargeMaster.Validate(CreatedOn, Stg_VIL_Mst_Charge.CreatedOn);
    end;

    procedure ProcessStateTransaction()
    var
        Stg_VIL_Mst_State1: Record "Stg_VIL_Mst_State";
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Stg_VIL_Mst_State1.Reset();
        Stg_VIL_Mst_State1.SetRange(Error, false);
        Stg_VIL_Mst_State1.SetRange("State Created", false);
        Stg_VIL_Mst_State1.SetRange("State No", '');
        if Stg_VIL_Mst_State1.FindSet() then
            repeat
                Clear(JsonObj);
                ClearLastError();
                I_State.Init();
                success := CreateState(I_State, Stg_VIL_Mst_State1);
                if not success then begin
                    Stg_VIL_Mst_State1.Error := true;
                    Stg_VIL_Mst_State1."Error Message" := GetLastErrorText(); // Capturing the actual error
                    Stg_VIL_Mst_State1."State Created" := false;
                    Stg_VIL_Mst_State1."State No" := '';
                    Stg_VIL_Mst_State1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_State', Format(Stg_VIL_Mst_State1.StateId), 'Failed', GetLastErrorText(), '');
                end else begin
                    if not I_State.Insert(true) then
                        I_State.Modify();
                    SkipStateValidation := false;
                    Stg_VIL_Mst_State1.Error := false;
                    Stg_VIL_Mst_State1."Error Message" := '';
                    Stg_VIL_Mst_State1."State Created" := true;
                    Stg_VIL_Mst_State1."State No" := I_State.Code;
                    Stg_VIL_Mst_State1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_State', Format(Stg_VIL_Mst_State1.StateId), 'Success', 'Success response', '');
                end;
                JsonArray.Add(JsonObj);
            until Stg_VIL_Mst_State1.Next() = 0;
        CallRestAPI(JsonArray);//AJ
    end;

    [TryFunction]
    procedure CreateState(var Rec_State: Record State; Stg_VIL_Mst_State: Record "Stg_VIL_Mst_State")
    var
    begin
        Rec_State.Validate(Code, Stg_VIL_Mst_State."State Code");
        Rec_State.Validate("State Code (GST Reg. No.)", Stg_VIL_Mst_State."State Code");
        Rec_State.Validate(Description, Stg_VIL_Mst_State."State Name");
        Rec_State.Validate(StateId, Stg_VIL_Mst_State.StateId);
        Rec_State.Validate("Country Id", Stg_VIL_Mst_State."Country Id");
        Rec_State.Validate(Gstin, Stg_VIL_Mst_State.Gstin);
        Rec_State.Validate(CreatedOn, Stg_VIL_Mst_State.CreatedOn);
    end;

    procedure ProcessPinTransaction()
    var
        Stg_VIL_Pincode_Mst1: Record Stg_VIL_Pincode_Mst;
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Stg_VIL_Pincode_Mst1.Reset();
        Stg_VIL_Pincode_Mst1.SetRange(Error, false);
        //Stg_VIL_Pincode_Mst1.SetRange("Postcode Created", false);
        //Stg_VIL_Pincode_Mst1.SetRange("Postcode No.", '');
        if Stg_VIL_Pincode_Mst1.FindSet() then
            repeat
                Clear(JsonObj);
                ClearLastError();
                I_PostCode.Init();
                success := CreatePincode(I_PostCode, Stg_VIL_Pincode_Mst1);
                if not success then begin
                    Stg_VIL_Pincode_Mst1.Error := true;
                    Stg_VIL_Pincode_Mst1."Error Message" := GetLastErrorText(); // Capturing the actual error
                    Stg_VIL_Pincode_Mst1."Postcode Created" := false;
                    Stg_VIL_Pincode_Mst1."Postcode No." := '';
                    Stg_VIL_Pincode_Mst1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Pincode_Mst', Format(Stg_VIL_Pincode_Mst1.Pinid), 'Failed', GetLastErrorText(), '');
                end else begin
                    if not I_PostCode.Insert(true) then
                        I_PostCode.Modify();
                    Stg_VIL_Pincode_Mst1.Error := false;
                    Stg_VIL_Pincode_Mst1."Error Message" := '';
                    Stg_VIL_Pincode_Mst1."Postcode Created" := true;
                    Stg_VIL_Pincode_Mst1."Postcode No." := I_PostCode.Code;
                    Stg_VIL_Pincode_Mst1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Pincode_Mst', Format(Stg_VIL_Pincode_Mst1.Pinid), 'Success', 'Success response', '');
                end;
                JsonArray.Add(JsonObj);//AJ
            until Stg_VIL_Pincode_Mst1.Next() = 0;
        CallRestAPI(JsonArray);//AJ
    end;

    [TryFunction]
    procedure CreatePincode(var Rec_PostCode: Record "Post Code"; Stg_VIL_Pincode_Mst: Record Stg_VIL_Pincode_Mst)
    var
    begin
        Rec_PostCode.Validate(Code, Stg_VIL_Pincode_Mst.Pincode);
        Rec_PostCode.Validate(City, Stg_VIL_Pincode_Mst.Districtname);
        Rec_PostCode.Validate(StateId, Stg_VIL_Pincode_Mst.StateId);
        Rec_PostCode.Validate("State Name", Stg_VIL_Pincode_Mst."State Name");
        Rec_PostCode.Validate(Pinid, Stg_VIL_Pincode_Mst.Pinid);

    end;

    procedure ProcessSubCityTransaction()
    var
        Stg_VIL_Mst_SubCity1: Record Stg_VIL_Mst_SubCity;
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Stg_VIL_Mst_SubCity1.Reset();
        Stg_VIL_Mst_SubCity1.SetRange(Error, false);
        // Stg_VIL_Mst_SubCity1.SetRange("State Code", '26');
        //Stg_VIL_Mst_SubCity1.SetRange("SubCity No.", '');
        if Stg_VIL_Mst_SubCity1.FindSet() then
            repeat
                Clear(JsonObj);
                ClearLastError();
                SubCity.Init();
                success := CreateSubCity(SubCity, Stg_VIL_Mst_SubCity1);
                if not success then begin
                    Stg_VIL_Mst_SubCity1.Error := true;
                    Stg_VIL_Mst_SubCity1."Error Message" := GetLastErrorText(); // Capturing the actual error
                    Stg_VIL_Mst_SubCity1."SubCity Created" := false;
                    Stg_VIL_Mst_SubCity1."SubCity No." := '';
                    Stg_VIL_Mst_SubCity1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_SubCity', Stg_VIL_Mst_SubCity1.SubCityID, 'Failed', GetLastErrorText(), '');
                end else begin
                    if not SubCity.Insert(true) then
                        SubCity.Modify();
                    Stg_VIL_Mst_SubCity1.Error := false;
                    Stg_VIL_Mst_SubCity1."Error Message" := '';
                    Stg_VIL_Mst_SubCity1."SubCity Created" := true;
                    Stg_VIL_Mst_SubCity1."SubCity No." := SubCity.SubCityID;
                    Stg_VIL_Mst_SubCity1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_SubCity', Stg_VIL_Mst_SubCity1.SubCityID, 'Success', 'Success response', '');
                end;
                JsonArray.Add(JsonObj);
            until Stg_VIL_Mst_SubCity1.Next() = 0;
        CallRestAPI(JsonArray);//AJ
    end;

    [TryFunction]
    procedure CreateSubCity(var Rec_SubCity: Record "Sub City"; Stg_VIL_Mst_SubCity: Record Stg_VIL_Mst_SubCity)
    var
    begin
        Rec_SubCity.Validate(SubCityID, Stg_VIL_Mst_SubCity.SubCityID);
        Rec_SubCity.Validate("City ID", Stg_VIL_Mst_SubCity."City ID");
        Rec_SubCity.Validate("City Name", Stg_VIL_Mst_SubCity."City Name");
        Rec_SubCity.Validate("State Code", Stg_VIL_Mst_SubCity."State Code");
        Rec_SubCity.Validate(Branch, Stg_VIL_Mst_SubCity.Branch);
        Rec_SubCity.Validate("Post Code", Stg_VIL_Mst_SubCity."Post Code");
        Rec_SubCity.Validate(SubCityID, Stg_VIL_Mst_SubCity.SubCityID);
        Rec_SubCity.Validate("Cluster ID", Stg_VIL_Mst_SubCity."Cluster ID");
        Rec_SubCity.Validate("Fleet City ID", Stg_VIL_Mst_SubCity."Fleet City ID");
        Rec_SubCity.Validate("Sub Cluster Id", Stg_VIL_Mst_SubCity."Sub Cluster Id");
        Rec_SubCity.Validate(Region, Stg_VIL_Mst_SubCity.Region);
        Rec_SubCity.Validate("Updated By", Stg_VIL_Mst_SubCity."Updated By");
        Rec_SubCity.Validate("Updated On", Stg_VIL_Mst_SubCity."Updated On");
        Rec_SubCity.Validate(CreatedBy, Stg_VIL_Mst_SubCity.CreatedBy);
        Rec_SubCity.Validate(CreatedOn, Stg_VIL_Mst_SubCity.CreatedOn);
    end;

    procedure ProcessCountryTransaction()
    var
        Stg_VIL_Mst_Country1: Record "Stg_VIL_Mst_Country";
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Stg_VIL_Mst_Country1.Reset();
        Stg_VIL_Mst_Country1.SetRange(Error, false);
        // Stg_VIL_Mst_Country1.SetRange("Country Created", false);
        // Stg_VIL_Mst_Country1.SetRange("Country No.", '');
        if Stg_VIL_Mst_Country1.FindSet() then
            repeat
                Clear(JsonObj);
                ClearLastError();
                CountryRegion.Init();
                success := CreateCountry(CountryRegion, Stg_VIL_Mst_Country1);
                if not success then begin
                    Stg_VIL_Mst_Country1.Error := true;
                    Stg_VIL_Mst_Country1."Error Message" := GetLastErrorText(); // Capturing the actual error
                    Stg_VIL_Mst_Country1."Country Created" := false;
                    Stg_VIL_Mst_Country1."Country No." := '';
                    Stg_VIL_Mst_Country1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_Country', Format(Stg_VIL_Mst_Country1."Country Id"), 'Failed', GetLastErrorText(), '');//AJ

                end else begin
                    if not CountryRegion.Insert(true) then
                        CountryRegion.Modify();
                    Stg_VIL_Mst_Country1.Error := false;
                    Stg_VIL_Mst_Country1."Error Message" := '';
                    Stg_VIL_Mst_Country1."Country Created" := true;
                    Stg_VIL_Mst_Country1."Country No." := CountryRegion.Code;
                    Stg_VIL_Mst_Country1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_Country', Format(Stg_VIL_Mst_Country1."Country Id"), 'Success', 'Success response', '');
                end;
                JsonArray.Add(JsonObj);
            until Stg_VIL_Mst_Country1.Next() = 0;
        CallRestAPI(JsonArray);
    end;

    [TryFunction]
    procedure CreateCountry(var Rec_CountryRegion: Record "Country/Region"; Stg_VIL_Mst_Country: Record "Stg_VIL_Mst_Country")
    begin
        Rec_CountryRegion.Validate(Code, Stg_VIL_Mst_Country."Country Code");
        Rec_CountryRegion.Validate(Name, Stg_VIL_Mst_Country."Country Name");
        Rec_CountryRegion.Validate("Country Id", Stg_VIL_Mst_Country."Country Id");
        // Rec_CountryRegion.Validate(SystemCreatedBy, Stg_VIL_Mst_Country."Updated By");
        // Rec_CountryRegion.Validate(SystemCreatedAt, Stg_VIL_Mst_Country."Updated On");

    end;

    procedure ProcessBranchTransaction()
    var
        Stg_VIL_Mst_Branch1: Record Stg_VIL_Mst_Branch;
    begin
        Stg_VIL_Mst_Branch1.Reset();
        Stg_VIL_Mst_Branch1.SetRange(Error, false);
        // Stg_VIL_Mst_Branch1.SetRange("Loc Created", false);
        //Stg_VIL_Mst_Branch1.SetRange("Location No.", '');
        if Stg_VIL_Mst_Branch1.FindSet() then
            repeat
                ClearLastError();
                I_Location.Init();
                success := CreateBranch(I_Location, Stg_VIL_Mst_Branch1);
                if not success then begin
                    Stg_VIL_Mst_Branch1.Error := true;
                    Stg_VIL_Mst_Branch1."Error Message" := GetLastErrorText(); // Capturing the actual error
                    Stg_VIL_Mst_Branch1."Loc Created" := false;
                    Stg_VIL_Mst_Branch1."Location No." := '';
                    Stg_VIL_Mst_Branch1.Modify();
                end else begin
                    if not I_Location.Insert(true) then
                        I_Location.Modify();
                    Stg_VIL_Mst_Branch1.Error := false;
                    Stg_VIL_Mst_Branch1."Error Message" := '';
                    Stg_VIL_Mst_Branch1."Loc Created" := true;
                    Stg_VIL_Mst_Branch1."Location No." := I_Location.Code;
                    Stg_VIL_Mst_Branch1.Modify();
                end;
            until Stg_VIL_Mst_Branch1.Next() = 0;
    end;

    [TryFunction]
    procedure CreateBranch(var Rec_Location: Record Location; Stg_VIL_Mst_Branch: Record Stg_VIL_Mst_Branch)
    var
        Stg_VIL_Mst_SubCity: Record Stg_VIL_Mst_SubCity;
        SubCityPostCode: Code[20];
        DimensionValue: Record "Dimension Value";
        DefaultDimension: Record "Default Dimension";
    begin
        Rec_Location.Validate(Code, Stg_VIL_Mst_Branch."Loc Code");
        Rec_Location.Validate("Loc Id", Stg_VIL_Mst_Branch."Loc Id");
        Rec_Location.Validate(Name, Stg_VIL_Mst_Branch."Loc Name");
        Rec_Location.Validate(Address, (CopyStr(Stg_VIL_Mst_Branch.LocAddr, 1, 100)));
        Rec_Location.Validate(LocAddr2, Stg_VIL_Mst_Branch.LocAddr2);
        Rec_Location.Validate("Address 2", (CopyStr(Stg_VIL_Mst_Branch.LocAddr1, 1, 50)));
        Rec_Location.Validate("Post Code", SubCityPostCode);
        Rec_Location."E-Mail" := Stg_VIL_Mst_Branch."E-mail ID";
        Rec_Location.Validate(Contact, Stg_VIL_Mst_Branch."Contact No.");
        Rec_Location.Validate("Devision Code", Stg_VIL_Mst_Branch."Devision Code");
        Rec_Location.Validate(Zone_ID, Stg_VIL_Mst_Branch.Zone_ID);
        Rec_Location.Validate(LocCityId, Stg_VIL_Mst_Branch.LocCityId);
        Rec_Location.Validate("Loc Id", Stg_VIL_Mst_Branch."Loc Id");
        Rec_Location.Validate(BilledAt, Stg_VIL_Mst_Branch.BilledAt);
        Rec_Location.Validate("State Code", Stg_VIL_Mst_Branch.LocStateId);
        Rec_Location.Validate("GST Registration No.", Stg_VIL_Mst_Branch.Gstin);
        Rec_Location.Validate("Updated By", Stg_VIL_Mst_Branch."Updated By");
        Rec_Location.Validate("Updated On", Stg_VIL_Mst_Branch."Updated On");
        Rec_Location.Validate("Report Location", Stg_VIL_Mst_Branch.Report_Loc);
        Rec_Location.Validate(ActiveFlag, Stg_VIL_Mst_Branch.ActiveFlag);
        Rec_Location."T.A.N. No." := Stg_VIL_Mst_Branch."TAN No."; //tushar 08-05-2025

        DimensionValue.SetRange("Dimension Code", 'PROJECT');
        DimensionValue.SetRange(Code, Stg_VIL_Mst_Branch."Loc Code");
        if not DimensionValue.FindFirst() then begin
            DimensionValue.Init();
            DimensionValue.Validate("Dimension Code", 'PROJECT');
            DimensionValue.Validate(Code, Stg_VIL_Mst_Branch."Loc Code");
            DimensionValue.Validate(Name, Stg_VIL_Mst_Branch."Loc Code");
            DimensionValue."Global Dimension No." := 1;
            if Stg_VIL_Mst_Branch.ActiveFlag then
                DimensionValue.Blocked := false else
                DimensionValue.Blocked := true;
            DimensionValue.Insert();
        end else begin
            DimensionValue.Validate(Name, Stg_VIL_Mst_Branch."Loc Code");
            DimensionValue."Global Dimension No." := 1;
            if Stg_VIL_Mst_Branch.ActiveFlag then
                DimensionValue.Blocked := false else
                DimensionValue.Blocked := true;
            DimensionValue.Modify();
        end;

        DefaultDimension.Reset();
        DefaultDimension.SetRange("No.", Stg_VIL_Mst_Branch."Loc Code");
        DefaultDimension.SetRange("Table ID", 14);
        DefaultDimension.SetRange("Dimension Code", 'PROJECT');
        if not DefaultDimension.FindFirst() then begin
            DefaultDimension.Init();
            DefaultDimension."Dimension Code" := 'PROJECT';
            DefaultDimension."Dimension Value Code" := Stg_VIL_Mst_Branch."Loc Code";
            DefaultDimension."No." := Stg_VIL_Mst_Branch."Loc Code";
            DefaultDimension."Table ID" := 14;
            DefaultDimension.Insert(true);
        end else begin
            DefaultDimension."Dimension Value Code" := Stg_VIL_Mst_Branch."Loc Code";
            DefaultDimension.Modify(True);
        end;
    end;


    procedure ProcessCustomerTransaction()
    var
        Stg_VilCustomer1: Record Stg_VIL_Mst_Customer;
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Stg_VilCustomer1.Reset();
        Stg_VilCustomer1.SetRange(Error, false);
        Stg_VilCustomer1.SetRange("Cust. Created", false);
        Stg_VilCustomer1.SetFilter("Customer ID", '<>%1', 0);
        // Stg_VilCustomer1.SetRange("Cust. No.", '');
        if Stg_VilCustomer1.FindSet() then
            repeat
                Clear(JsonObj);
                ClearLastError();
                I_Customer.Init();
                success := CreateCustomer(I_Customer, Stg_VilCustomer1);
                if not success then begin
                    Stg_VilCustomer1.Error := true;
                    Stg_VilCustomer1."Error Message" := GetLastErrorText(); // Capturing the actual error
                    Stg_VilCustomer1."Cust. Created" := false;
                    Stg_VilCustomer1."Cust. No." := '';
                    Stg_VilCustomer1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_Customer', Format(Stg_VilCustomer1."Customer ID"), 'Failed', GetLastErrorText(), '');
                end else begin
                    if not I_Customer.Insert(true) then
                        I_Customer.Modify();
                    Stg_VilCustomer1.Error := false;
                    Stg_VilCustomer1."Error Message" := '';
                    Stg_VilCustomer1."Cust. Created" := true;
                    Stg_VilCustomer1."Cust. No." := I_Customer."No.";
                    Stg_VilCustomer1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_Customer', Format(Stg_VilCustomer1."Customer ID"), 'Success', 'Success response', '');
                end;
                JsonArray.Add(JsonObj);//AJ
            until Stg_VilCustomer1.Next() = 0;
        CallRestAPI(JsonArray);//AJ
    end;

    procedure ProcessVendorAddress()
    var
        VendorAddress: Record "Vendor Address Master";
        OrderAddress: Record "Order Address";
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        VendorAddress.SetRange(Error, false);
        VendorAddress.SetRange("Error Message", '');
        VendorAddress.SetRange(Created, false);
        if VendorAddress.FindFirst() then
            repeat
                Clear(JsonObj);
                if not CreateVendorAddress(VendorAddress) then begin
                    VendorAddress.Error := true;
                    if StrLen(GetLastErrorText) > 250 then
                        VendorAddress."Error Message" := CopyStr(GetLastErrorText, 1, 250) else
                        VendorAddress."Error Message" := GetLastErrorText;
                    JsonObj := CreateJsonData('Vendor Address Master', Format(VendorAddress.addressid), 'Failed', GetLastErrorText(), '');
                    VendorAddress.Modify();
                end else begin
                    VendorAddress.Created := true;
                    VendorAddress.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_Customer', Format(VendorAddress.addressid), 'Success', 'Success response', '');
                end;
                JsonArray.Add(JsonObj);
            until VendorAddress.Next() = 0;
        CallRestAPI(JsonArray);//AJ
    end;

    [TryFunction]
    procedure CreateVendorAddress(VendorAddress: Record "Vendor Address Master")
    var
        Vendor: Record Vendor;
        OrderAddress: Record "Order Address";
    begin
        if VendorAddress.vendorcode = 0 then
            Error('Vendor ID is must not be blank');
        OrderAddress.Init();
        Vendor.SetRange("Vendor ID", VendorAddress.vendorcode);
        if Vendor.FindFirst() then;
        OrderAddress."Vendor No." := Vendor."No.";
        OrderAddress.Name := Vendor.Name;
        OrderAddress."Name 2" := Vendor."Name 2";
        OrderAddress.Code := Format(VendorAddress.addressid);
        OrderAddress.Address := VendorAddress.address_line1;
        OrderAddress."Address 2" := VendorAddress.address_line2;
        OrderAddress."Address 3" := VendorAddress.address_line3;
        if VendorAddress.pincode <> '' then
            OrderAddress.Validate("Post Code", VendorAddress.pincode);
        if VendorAddress.state <> '' then
            OrderAddress.Validate(State, VendorAddress.state);
        if VendorAddress.gstNo <> '' then
            OrderAddress.Validate("GST Registration No.", VendorAddress.gstNo);
        OrderAddress.Validate("Phone No.", VendorAddress.phone);
        OrderAddress.Validate("E-Mail", VendorAddress.email);
        OrderAddress.Active := VendorAddress.ActiveFlag;
        OrderAddress.Insert();
    end;

    [TryFunction]
    procedure CreateCustomer(var Rec_Customer: Record Customer; Stg_VilCustomer: Record Stg_VIL_Mst_Customer)
    var
        Rec_subcity: Record Stg_VIL_Mst_SubCity;
        Stg_VIL_Pincode_Mst: Record Stg_VIL_Pincode_Mst;
        Stg_VIL_Mst_Gen: Record Stg_VIL_General_Master;
        Stg_VIL_Mst_Users: Record Stg_VIL_Mst_Users;
        Stg_VIL_Mst_Customer_Group: Record Stg_VIL_Mst_Customer_Group;
        Rec_PostCode: Record "Post Code";
        Rec_custGroup: Record "Customer Group";
        State: Record State;
        GetCustID: Integer;
    begin
        Rec_Customer.Validate("No.", Stg_VilCustomer."Customer No.");
        Rec_Customer.Validate(Name, Stg_VilCustomer."Customer Name");
        if Rec_Customer."Customer ID" = 0 then
            Rec_Customer.Validate("Customer ID", Stg_VilCustomer."Customer ID");
        //Rec_Customer.Validate("Customer Group ID", Stg_VilCustomer."Customer Group ID");
        Rec_Customer.Validate("No.", Stg_VilCustomer."Customer No.");

        Rec_Customer.Validate("Customer Category", Stg_VilCustomer."Customer Category");
        Rec_Customer.Validate("Employee Id", Stg_VilCustomer."Updated By");
        Rec_Customer.Validate("Updated Date And Time", Stg_VilCustomer."Updated Date And Time");
        Rec_Customer.Validate("E-Mail", CopyStr(Stg_VilCustomer."E-mail ID", 1, 80));
        Rec_Customer.Validate(CustActive, Stg_VilCustomer.CustActive);
        Rec_Customer.Validate(Address, CopyStr(Stg_VilCustomer.Address, 1, 100));
        Rec_Customer.Validate("Address 2", CopyStr(Stg_VilCustomer."Address 1", 1, 50));
        Rec_Customer.Validate("Address 3", Stg_VilCustomer."Address 2");
        Rec_Customer.Validate("City ID", Stg_VilCustomer.City);
        Rec_Customer.Validate(Industry, Stg_VilCustomer.Industry);
        Rec_Customer.Validate("Customer Type", Stg_VilCustomer."Customer Type");
        Rec_Customer.Validate("Customer Category Type", Stg_VilCustomer."Customer Category Type");

        Rec_Customer.Validate("Entred By", Stg_VilCustomer."Entred By");
        Rec_Customer.Validate("Gen. Bus. Posting Group", 'DOMESTIC');
        Rec_Customer.Validate("Customer Posting Group", 'DOMESTIC');
        Rec_Customer.Validate(TBB, Stg_VilCustomer.TBB);
        Rec_Customer.Validate("To-Pay", Stg_VilCustomer."To-Pay");
        Rec_Customer.Validate(FOC, Stg_VilCustomer.FOC);
        Rec_Customer.Validate(Scrap, Stg_VilCustomer.Scrap);
        Rec_Customer.Validate(Paid, Stg_VilCustomer.Paid);
        //Update City 
        if State.Get(Stg_VilCustomer.StateId) then begin


            // Rec_subcity.Reset();
            // Rec_subcity.SetRange(SubCityID, Stg_VilCustomer.City);
            // if Rec_subcity.FindFirst() then begin
            Rec_Customer.Validate("State Code", State.Code); // AB_KPPL 120925
            // end;//Rs270125
            Rec_Customer.Validate("P.A.N. No.", Stg_VilCustomer."PAN No.");
            Rec_Customer.Validate("GST Registration No.", Stg_VilCustomer."GSTN No.");
        end;                                                         //Update Post Code
        Rec_PostCode.Reset();
        Rec_PostCode.SetRange(Code, Stg_VilCustomer."Post Code");
        if Rec_PostCode.FindFirst() then begin
            Rec_Customer.Validate("Post Code", Stg_VilCustomer."Post Code");
        end;

        //update industry
        //Stg_VIL_Mst_Gen.Reset();
        // Stg_VIL_Mst_Gen.SetRange("Gen ID", Stg_VilCustomer.Industry);
        // if Stg_VIL_Mst_Gen.FindFirst() then begin

        // end;
        //update emp id
        Stg_VIL_Mst_Users.Reset();
        Stg_VIL_Mst_Users.SetRange("User Id", Stg_VilCustomer."Created By");
        if Stg_VIL_Mst_Users.FindFirst() then begin
            Rec_Customer.Validate("Employee Id", Stg_VIL_Mst_Users.Name);
        end;
        Rec_Customer.Validate(SystemCreatedAt, Stg_VilCustomer."Entred Date And Time");
        //Update Group id
        //if Stg_VIL_Mst_Customer_Group.Get(Stg_VilCustomer."Customer Group ID") then
        Rec_Customer.Validate("Customer Group ID", Stg_VilCustomer."Customer Group ID");
        Rec_Customer.Validate("Inactive Reason", Stg_VilCustomer."Inactive Reason");
        Rec_Customer.Validate("Is Main Customer", Stg_VilCustomer."Is Main Customer");
        Rec_Customer.Validate("Customer Black List", Stg_VilCustomer."Customer Black List");
        Rec_Customer.Validate("Customer Black List Reason", Stg_VilCustomer."Customer Black List Reason");

        Rec_Customer.Validate("T.A.N No.", Stg_VilCustomer."T.A.N No.");
        Rec_Customer.Validate("T.I.N No.", Stg_VilCustomer."T.I.N No.");
        Rec_Customer.Validate(KAM, Stg_VilCustomer.KAM);
        Rec_Customer.Validate("Super KAM", Stg_VilCustomer."Super KAM");
        Rec_Customer.Validate("Head KAM", Stg_VilCustomer."Head KAM");

        // Evaluate(GetCustID, Rec_Customer."Customer Group ID");
        Rec_custGroup.Reset();
        Rec_custGroup.SetRange("Group ID", Stg_VilCustomer."Customer Group ID");
        Rec_Customer.Validate("Customer Group ID", Rec_custGroup."Group ID");

        if Stg_VilCustomer."Customer Type" = 11971 then begin
            Rec_Customer.Validate("GST Customer Type", Rec_Customer."GST Customer Type"::Exempted);
        end;
        if Stg_VilCustomer."Customer Type" = 14617
         then begin
            Rec_Customer."State Code" := '';
            Rec_Customer.Validate("GST Customer Type", Rec_Customer."GST Customer Type"::Export);
        end;

        if Stg_VilCustomer."Customer Type" = 13588 then begin
            Rec_Customer.Validate("GST Customer Type", Rec_Customer."GST Customer Type"::Registered);
        end;
        if Stg_VilCustomer."Customer Type" = 525 then begin
            Rec_Customer.Validate("GST Customer Type", Rec_Customer."GST Customer Type"::Registered);
        end;
        if Stg_VilCustomer."Customer Type" = 524 then begin
            Rec_Customer.Validate("GST Customer Type", Rec_Customer."GST Customer Type"::Unregistered);
        end;
    end;

    procedure ProcessConsigneeTransaction()
    var
        Stg_VIL_Mst_Cngr_Cnge1: Record Stg_VIL_Mst_Cngr_Cnge;
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Stg_VIL_Mst_Cngr_Cnge1.Reset();
        Stg_VIL_Mst_Cngr_Cnge1.SetRange(Error, false);
        // Stg_VIL_Mst_Cngr_Cnge1.SetRange("Cngr Created", false);
        // Stg_VIL_Mst_Cngr_Cnge1.SetRange("Cngr No.", '');
        if Stg_VIL_Mst_Cngr_Cnge1.FindSet() then
            repeat
                Clear(JsonObj);
                ClearLastError();
                ConsignerConsignee.Init();
                success := CreateCngr_Cnge(ConsignerConsignee, Stg_VIL_Mst_Cngr_Cnge1);
                if not success then begin
                    Stg_VIL_Mst_Cngr_Cnge1.Error := true;
                    Stg_VIL_Mst_Cngr_Cnge1."Error Message" := GetLastErrorText(); // Capturing the actual error
                    Stg_VIL_Mst_Cngr_Cnge1."Cngr Created" := false;
                    Stg_VIL_Mst_Cngr_Cnge1."Cngr No." := '';
                    Stg_VIL_Mst_Cngr_Cnge1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_Cngr_Cnge', Stg_VIL_Mst_Cngr_Cnge1.ConsiConseId, 'Failed', GetLastErrorText(), '');
                end else begin
                    if not ConsignerConsignee.Insert(true) then
                        ConsignerConsignee.Modify();
                    Stg_VIL_Mst_Cngr_Cnge1.Error := false;
                    Stg_VIL_Mst_Cngr_Cnge1."Error Message" := '';
                    Stg_VIL_Mst_Cngr_Cnge1."Cngr Created" := true;
                    Stg_VIL_Mst_Cngr_Cnge1."Cngr No." := ConsignerConsignee.ConsiConseId;
                    Stg_VIL_Mst_Cngr_Cnge1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_Cngr_Cnge', Stg_VIL_Mst_Cngr_Cnge1.ConsiConseId, 'Success', 'Success response', '');
                end;
                JsonArray.Add(JsonObj);//AJ
            until Stg_VIL_Mst_Cngr_Cnge1.Next() = 0;
        CallRestAPI(JsonArray);//AJ
    end;

    [TryFunction]
    procedure CreateCngr_Cnge(var Rec_CngrCnge: Record "Consigner Consignee Master"; Stg_VIL_Mst_Cngr_Cnge: Record Stg_VIL_Mst_Cngr_Cnge)
    begin

        Rec_CngrCnge.Validate(ConsiConseId, Stg_VIL_Mst_Cngr_Cnge.ConsiConseId);
        Rec_CngrCnge.Validate(Name, Stg_VIL_Mst_Cngr_Cnge.Name);
        Rec_CngrCnge.Validate("Address Id", Stg_VIL_Mst_Cngr_Cnge."Address Id");
        Rec_CngrCnge.Validate(isActive, Stg_VIL_Mst_Cngr_Cnge.isActive);
        Rec_CngrCnge.Validate("Updated By", Stg_VIL_Mst_Cngr_Cnge."Updated By");
        Rec_CngrCnge.Validate("Updated On", Stg_VIL_Mst_Cngr_Cnge."Updated On");
        Rec_CngrCnge.Validate(CreatedBy, Stg_VIL_Mst_Cngr_Cnge.CreatedBy);
        Rec_CngrCnge.Validate(CreatedOn, Stg_VIL_Mst_Cngr_Cnge.CreatedOn);
    end;


    procedure ProcessBranchMappingTransaction()
    var
        Stg_BranchMappingDivision1: Record Stg_BranchMappingDivision;
        JsonObj: JsonObject;
        JsonArray: JsonArray;
    begin
        Clear(JsonArray);
        Stg_BranchMappingDivision1.Reset();
        Stg_BranchMappingDivision1.SetRange(Error, false);
        // Stg_BranchMappingDivision1.SetRange("Branch Created", false);
        // Stg_BranchMappingDivision1.SetRange("Branch No.", '');
        if Stg_BranchMappingDivision1.FindSet() then
            repeat
                Clear(JsonObj);
                ClearLastError();
                BranchMappingDivision.Init();
                success := CreateBranchMapping(BranchMappingDivision, Stg_BranchMappingDivision1);
                if not success then begin
                    Stg_BranchMappingDivision1.Error := true;
                    Stg_BranchMappingDivision1."Error Message" := GetLastErrorText(); // Capturing the actual error
                    Stg_BranchMappingDivision1."Branch Created" := false;
                    Stg_BranchMappingDivision1."Branch No." := '';
                    Stg_BranchMappingDivision1.Modify();
                    JsonObj := CreateJsonData('Stg_BranchMappingDivision', Stg_BranchMappingDivision1.locId, 'Failed', GetLastErrorText(), '');
                end else begin
                    if not BranchMappingDivision.Insert(true) then
                        BranchMappingDivision.Modify();
                    Stg_BranchMappingDivision1.Error := false;
                    Stg_BranchMappingDivision1."Error Message" := '';
                    Stg_BranchMappingDivision1."Branch Created" := true;
                    Stg_BranchMappingDivision1."Branch No." := BranchMappingDivision.locId;
                    Stg_BranchMappingDivision1.Modify();
                    JsonObj := CreateJsonData('Stg_BranchMappingDivision', Stg_BranchMappingDivision1.locId, 'Success', 'Success response', '');
                end;
                JsonArray.Add(JsonObj);//AJ
            until Stg_BranchMappingDivision1.Next() = 0;
        //Call API
        CallRestAPI(JsonArray);
    end;

    [Tryfunction]
    procedure CreateBranchMapping(var Rec_BranchMappingDivision: Record "Branch Mapping Division Master"; Stg_BranchMappingDivision: Record Stg_BranchMappingDivision)
    var
        rec_Loc: Record Location;
        Dimval: Record "Dimension Value";
        GetLocID: Integer;
        getCompId: Integer;
    begin
        Rec_BranchMappingDivision.Validate("SR No.", Stg_BranchMappingDivision."SR No.");
        rec_Loc.Reset();
        Evaluate(GetLocID, Stg_BranchMappingDivision.locId);
        rec_Loc.SetRange("Loc Id", GetLocID);
        if not rec_Loc.FindFirst() then begin
            Error('Loc Id not Exist')
        end else
            Rec_BranchMappingDivision.Validate(locId, Format(rec_Loc."Loc Id"));

        Dimval.Reset();
        Dimval.SetRange("Dimension Code", 'DIVISION');
        Evaluate(getCompId, Stg_BranchMappingDivision."Company Id");
        Dimval.SetRange("Staging Code", getCompId);
        if Not Dimval.FindFirst() then begin
            Error('Comp Id not Exist')
        end else
            Rec_BranchMappingDivision.Validate("Company Id", Dimval."Staging Code");
        Rec_BranchMappingDivision.Validate("Default Company Id", Stg_BranchMappingDivision."Default Company Id");
        Rec_BranchMappingDivision.Validate(compid, Stg_BranchMappingDivision.compid);
        Rec_BranchMappingDivision.Validate("Active Flag", Stg_BranchMappingDivision."Active Flag");
        Rec_BranchMappingDivision.Validate(CreatedBy, Stg_BranchMappingDivision.CreatedBy);
        Rec_BranchMappingDivision.Validate(CreatedOn, Stg_BranchMappingDivision.CreatedOn);
        Rec_BranchMappingDivision.Validate(LastUpdatedOn, Stg_BranchMappingDivision.LastUpdatedOn);
    end;

    procedure ProcessMarketVehicleOwner()
    var
        Sgt_VIL_Mst_MarketVehicleOwner1: Record Sgt_VIL_Mst_MarketVehicleOwner;
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Sgt_VIL_Mst_MarketVehicleOwner1.Reset();
        Sgt_VIL_Mst_MarketVehicleOwner1.SetRange(Error, false);
        //Sgt_VIL_Mst_MarketVehicleOwner1.SetRange("Vendor Created", false);
        //Sgt_VIL_Mst_MarketVehicleOwner1.SetRange("Vendor No.", '');
        if Sgt_VIL_Mst_MarketVehicleOwner1.FindSet() then
            repeat
                Clear(JsonObj);
                ClearLastError();
                Owner_Vendor.Init();
                success := CreateMarketVehOwner(Owner_Vendor, Sgt_VIL_Mst_MarketVehicleOwner1);
                if not success then begin
                    Sgt_VIL_Mst_MarketVehicleOwner1.Error := true;
                    Sgt_VIL_Mst_MarketVehicleOwner1."Error Message" := GetLastErrorText(); // Capturing the actual error
                    Sgt_VIL_Mst_MarketVehicleOwner1."Vendor Created" := false;
                    Sgt_VIL_Mst_MarketVehicleOwner1."Vendor No." := '';
                    Sgt_VIL_Mst_MarketVehicleOwner1.Modify();
                    JsonObj := CreateJsonData('Sgt_VIL_Mst_MarketVehicleOwner', Format(Sgt_VIL_Mst_MarketVehicleOwner1.OwnerId), 'Failed', GetLastErrorText(), '');
                end else begin
                    if not Owner_Vendor.Insert(true) then
                        Owner_Vendor.Modify();
                    Sgt_VIL_Mst_MarketVehicleOwner1.Error := false;
                    Sgt_VIL_Mst_MarketVehicleOwner1."Error Message" := '';
                    Sgt_VIL_Mst_MarketVehicleOwner1."Vendor Created" := true;
                    Sgt_VIL_Mst_MarketVehicleOwner1."Vendor No." := Owner_Vendor."No.";
                    Sgt_VIL_Mst_MarketVehicleOwner1.Modify();
                    JsonObj := CreateJsonData('Sgt_VIL_Mst_MarketVehicleOwner', Format(Sgt_VIL_Mst_MarketVehicleOwner1.OwnerId), 'Success', 'Success response', '');
                end;
                JsonArray.Add(JsonObj);//AJ
            until Sgt_VIL_Mst_MarketVehicleOwner1.Next() = 0;
        CallRestAPI(JsonArray);//AJ
    end;

    [TryFunction]
    procedure CreateMarketVehOwner(var Rec_vendor: Record Vendor; Sgt_VIL_Mst_MarketVehicleOwner: Record Sgt_VIL_Mst_MarketVehicleOwner)
    var
        Rec_PostCode: Record "Post Code";
        Rec_State: Record State;
    begin
        Rec_vendor.Validate("No.", Sgt_VIL_Mst_MarketVehicleOwner."OWNER CODE");
        Rec_vendor.Validate(Name, Sgt_VIL_Mst_MarketVehicleOwner.Name);
        Rec_vendor.Validate(OwnerId, Sgt_VIL_Mst_MarketVehicleOwner.OwnerId);
        Rec_vendor.Validate(Address, Sgt_VIL_Mst_MarketVehicleOwner.Address);
        Rec_vendor.Validate(City, Sgt_VIL_Mst_MarketVehicleOwner.City);
        Rec_vendor.Validate(IsPanLinkedAdhar, Sgt_VIL_Mst_MarketVehicleOwner.IsPanLinkedAdhaar);
        Rec_PostCode.Reset();
        Rec_PostCode.SetRange(Code, Sgt_VIL_Mst_MarketVehicleOwner.PIN);
        if Rec_PostCode.FindFirst() then begin
            Rec_vendor.Validate("Post Code", Sgt_VIL_Mst_MarketVehicleOwner.PIN);
        end;
        Rec_State.Reset();
        Rec_State.SetRange(Code, Sgt_VIL_Mst_MarketVehicleOwner.State);
        if Rec_State.FindFirst() then begin
            Rec_vendor.Validate("State Code", Rec_State.Code);
        end;
        Rec_vendor.Validate("P.A.N. No.", Sgt_VIL_Mst_MarketVehicleOwner."PAN No");
        Rec_vendor.Validate("Phone No.", Sgt_VIL_Mst_MarketVehicleOwner."Phone No");
        Rec_vendor.Validate("vendor Bank Account No", Sgt_VIL_Mst_MarketVehicleOwner."Account No");
        Rec_vendor.Validate("Bank Name", Sgt_VIL_Mst_MarketVehicleOwner."Bank Name");
        Rec_vendor.Validate("Vendor Ifsc Code", Sgt_VIL_Mst_MarketVehicleOwner."Ifsc Code");
        Rec_vendor.Validate(_15GSubmitted, Sgt_VIL_Mst_MarketVehicleOwner._15GSubmitted);
        Rec_vendor.Validate(fk_ownerid, Sgt_VIL_Mst_MarketVehicleOwner.fk_ownerid);
        Rec_vendor.Validate(Pkownerdtlid, Sgt_VIL_Mst_MarketVehicleOwner.Pkownerdtlid);
        Rec_vendor.Validate("Holder Name", Sgt_VIL_Mst_MarketVehicleOwner."Holder Name");
        Rec_vendor.Validate("From Date", Sgt_VIL_Mst_MarketVehicleOwner."From Date");
        Rec_vendor.Validate("To Date", Sgt_VIL_Mst_MarketVehicleOwner."To Date");
        Rec_Vendor.Validate("Vendor Posting Group", 'TPT');
        Rec_Vendor.Validate("Gen. Bus. Posting Group", 'DOMESTIC');
        Rec_vendor.Validate("GST Vendor Type", Rec_vendor."GST Vendor Type"::Unregistered);
        Rec_vendor.Validate("Updated By", Sgt_VIL_Mst_MarketVehicleOwner."Updated By");
        //Rec_vendor.Validate(Sgt_VIL_Mst_MarketVehicleOwner.CreatedBy);
    end;

    procedure ProcessCustAddMapTransaction()
    var
        Stg_Vil_mst_Cust_Add_Mapping1: Record Stg_Vil_mst_Cust_Add_Mapping;
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;
    begin
        Clear(JsonArray);
        Stg_Vil_mst_Cust_Add_Mapping1.Reset();
        Stg_Vil_mst_Cust_Add_Mapping1.SetRange(Error, false);
        // Stg_Vil_mst_Cust_Add_Mapping1.SetRange("Address Created", false);
        // Stg_Vil_mst_Cust_Add_Mapping1.SetRange("Address No.", '');
        if Stg_Vil_mst_Cust_Add_Mapping1.FindSet() then
            repeat
                Clear(JsonObj);
                ClearLastError();
                CustAddMapp.Init();
                success := CreateCustAddMap(CustAddMapp, Stg_Vil_mst_Cust_Add_Mapping1);
                if not success then begin
                    Stg_Vil_mst_Cust_Add_Mapping1.Error := true;
                    Stg_Vil_mst_Cust_Add_Mapping1."Error Message" := GetLastErrorText(); // Capturing the actual error
                    Stg_Vil_mst_Cust_Add_Mapping1."Address Created" := false;
                    Stg_Vil_mst_Cust_Add_Mapping1."Address No." := '';
                    Stg_Vil_mst_Cust_Add_Mapping1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_Country', Stg_Vil_mst_Cust_Add_Mapping1.AddressID, 'Failed', GetLastErrorText(), '');
                end else begin
                    if not CustAddMapp.Insert(true) then
                        CustAddMapp.Modify();
                    Stg_Vil_mst_Cust_Add_Mapping1.Error := false;
                    Stg_Vil_mst_Cust_Add_Mapping1."Error Message" := '';
                    Stg_Vil_mst_Cust_Add_Mapping1."Address Created" := true;
                    Stg_Vil_mst_Cust_Add_Mapping1."Address No." := CustAddMapp.AddressID;
                    Stg_Vil_mst_Cust_Add_Mapping1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Mst_Country', Stg_Vil_mst_Cust_Add_Mapping1.AddressID, 'Success', 'Success response', '');
                end;
                JsonArray.Add(JsonObj);
            until Stg_Vil_mst_Cust_Add_Mapping1.Next() = 0;
        CallRestAPI(JsonArray);
    end;

    [TryFunction]
    procedure CreateCustAddMap(var Rec_CustAddMapp: Record "Customer Address Mapping"; Stg_Vil_mst_Cust_Add_Mapping: Record Stg_Vil_mst_Cust_Add_Mapping)
    var
        ShiptoAdd: Record "Ship-to Address";
        Custmast: Record Customer;
        CngerCnge: Record "Consigner Consignee Master";
    begin
        ShiptoAdd.Reset();
        ShiptoAdd.SetRange(Code, Stg_Vil_mst_Cust_Add_Mapping.AddressID);
        if ShiptoAdd.FindFirst() then begin
            Rec_CustAddMapp.Validate(AddressID, ShiptoAdd.Code);
        end;
        Custmast.Reset();
        Custmast.SetRange("Customer ID", Stg_Vil_mst_Cust_Add_Mapping."Customer ID");
        if Custmast.FindFirst() then begin
            Rec_CustAddMapp.Validate("Customer ID", Custmast."Customer ID");
        end;
        CngerCnge.Reset();
        CngerCnge.SetRange(ConsiConseId, Stg_Vil_mst_Cust_Add_Mapping.Cngr_Cnge_ID);
        if CngerCnge.FindFirst() then begin
            Rec_CustAddMapp.Validate(Cngr_Cnge_ID, CngerCnge.ConsiConseId);
        end;
    end;

    procedure ProcessEmployeeMapDivisionTransaction()
    var
        Stg_EmployeeMapping_Division1: Record Stg_EmployeeMapping_Division;
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Stg_EmployeeMapping_Division1.Reset();
        Stg_EmployeeMapping_Division1.SetRange(Error, false);
        Stg_EmployeeMapping_Division1.SetRange("Emp Created", false);
        Stg_EmployeeMapping_Division1.SetRange("Emp No.", '');
        if Stg_EmployeeMapping_Division1.FindSet() then
            repeat
                Clear(JsonObj);
                ClearLastError();
                Rec_EmpDivMap.Init();
                success := CreateEmpMapDiv(Rec_EmpDivMap, Stg_EmployeeMapping_Division1);
                if not success then begin
                    Stg_EmployeeMapping_Division1.Error := true;
                    Stg_EmployeeMapping_Division1."Error Message" := GetLastErrorText(); // Capturing the actual error
                    Stg_EmployeeMapping_Division1."Emp Created" := false;
                    Stg_EmployeeMapping_Division1."Emp No." := '';
                    Stg_EmployeeMapping_Division1.Modify();
                    JsonObj := CreateJsonData('Stg_EmployeeMapping_Division', Format(Stg_EmployeeMapping_Division1."SR No."), 'Failed', GetLastErrorText(), '');
                end else begin
                    if not Rec_EmpDivMap.Insert(true) then
                        Rec_EmpDivMap.Modify();
                    Stg_EmployeeMapping_Division1.Error := false;
                    Stg_EmployeeMapping_Division1."Error Message" := '';
                    Stg_EmployeeMapping_Division1."Emp Created" := true;
                    Stg_EmployeeMapping_Division1."Emp No." := Rec_EmpDivMap."Emp Id";
                    Stg_EmployeeMapping_Division1.Modify();
                    JsonObj := CreateJsonData('Stg_EmployeeMapping_Division', Format(Stg_EmployeeMapping_Division1."SR No."), 'Success', 'Success response', '');
                end;
                JsonArray.Add(JsonObj);
            until Stg_EmployeeMapping_Division1.Next() = 0;
        CallRestAPI(JsonArray);
    end;

    [TryFunction]
    procedure CreateEmpMapDiv(var EmpDivMapp: Record "Employee Mapping Division"; Stg_EmployeeMapping_Division: Record Stg_EmployeeMapping_Division)
    var
        rec_usermaster: Record "User Master";
        Dimval: Record "Dimension Value";
        GetLocID: Integer;
        getCompId: Integer;
    begin
        EmpDivMapp.Validate("SR No.", Stg_EmployeeMapping_Division."SR No.");
        EmpDivMapp.Validate("Active Flag", Stg_EmployeeMapping_Division."Active Flag");
        EmpDivMapp.Validate(CreatedOn, Stg_EmployeeMapping_Division.CreatedOn);

        // rec_usermaster.Reset();
        // rec_usermaster.SetRange("User Id", Stg_EmployeeMapping_Division."Emp Id");
        // if not rec_usermaster.FindFirst() then begin
        //     Error('User Id not exist');
        // end else

        EmpDivMapp.Validate("Emp Id", Stg_EmployeeMapping_Division."Emp Id");

        // rec_usermaster.Reset();
        // rec_usermaster.SetRange("User Id", Stg_EmployeeMapping_Division.CreatedBy);
        // if not rec_usermaster.FindFirst() then begin
        //     Error('User Id not exist');
        // end else
        EmpDivMapp.Validate(CreatedBy, Stg_EmployeeMapping_Division.CreatedBy);

        // Dimval.Reset();
        // Dimval.SetRange("Dimension Code", 'DIVISION');
        // Evaluate(getCompId, Stg_EmployeeMapping_Division."Company Id");
        // Dimval.SetRange("Staging Code", getCompId);
        // if Not Dimval.FindFirst() then begin
        //     Error('Comp Id not Exist')
        // end else begin
        EmpDivMapp.Validate("Company Id", Format(Dimval."Staging Code"));
        // end;

        // Dimval.Reset();
        // Dimval.SetRange("Dimension Code", 'DIVISION');
        // Evaluate(GetLocID, Stg_EmployeeMapping_Division."Default Company Id");
        // Dimval.SetRange("Staging Code", GetLocID);
        // if Not Dimval.FindFirst() then begin
        //     Error('Comp Id not Exist')
        // end else begin
        EmpDivMapp.Validate("Default Company Id", Format(Dimval."Staging Code"));
        // end;
    end;

    procedure ProcessTDSRatediffTransaction()
    var
        Stg_VIL_Tds_RateDiffMaster1: Record Stg_VIL_Tds_RateDiffMaster;
        VendorNo: Code[20];
        rec_vendor: Record Vendor;
        AllowedSections: Record "Allowed Sections";
        ShouldProcess: Boolean;
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Stg_VIL_Tds_RateDiffMaster1.Reset();
        Stg_VIL_Tds_RateDiffMaster1.SetRange(Error, false);

        if Stg_VIL_Tds_RateDiffMaster1.FindSet(true) then begin
            repeat
                Clear(JsonObj);
                ClearLastError();
                ShouldProcess := true;

                // Check if PAN exists in Vendor
                rec_vendor.Reset();
                rec_vendor.SetRange("P.A.N. No.", Stg_VIL_Tds_RateDiffMaster1."PAN No");
                if not rec_vendor.FindFirst() then begin
                    Stg_VIL_Tds_RateDiffMaster1.Error := true;
                    Stg_VIL_Tds_RateDiffMaster1."Error Message" := 'PAN NOT Found';
                    Stg_VIL_Tds_RateDiffMaster1.Modify();
                    ShouldProcess := false;
                end;

                if ShouldProcess then begin
                    // Insert into Allowed Sections if not exists
                    Clear(AllowedSections);
                    if not AllowedSections.Get(rec_vendor."No.", '194C.') then begin
                        AllowedSections.Init();
                        AllowedSections.Validate("Vendor No", rec_vendor."No.");
                        AllowedSections.Validate("TDS Section", '194C.');
                        AllowedSections.Insert(true);
                    end;

                    // Insert into TDS Concessional Code if not exists
                    Clear(I_TdsconCode);
                    if not I_TdsconCode.Get(
                        rec_vendor."No.",
                        '194C.',
                        'T',
                        Stg_VIL_Tds_RateDiffMaster1."Certificate No.",
                        Stg_VIL_Tds_RateDiffMaster1."Valid From",
                        Stg_VIL_Tds_RateDiffMaster1."Valid Upto") then begin

                        I_TdsconCode.Init();
                        I_TdsconCode.Validate("Vendor No.", rec_vendor."No.");
                        I_TdsconCode.Validate(Section, '194C.');
                        I_TdsconCode.Validate("Concessional Code", 'T');
                        I_TdsconCode.Validate("Certificate No.", Stg_VIL_Tds_RateDiffMaster1."Certificate No.");
                        I_TdsconCode.Validate("PkTds Id", Stg_VIL_Tds_RateDiffMaster1."PkTds Id");
                        I_TdsconCode.Validate("Start Date", Stg_VIL_Tds_RateDiffMaster1."Valid From");
                        I_TdsconCode.Validate("End Date", Stg_VIL_Tds_RateDiffMaster1."Valid Upto");
                        I_TdsconCode.Validate(TdsType, Stg_VIL_Tds_RateDiffMaster1.TdsType);
                        I_TdsconCode.Validate("PAN No", Stg_VIL_Tds_RateDiffMaster1."PAN No");
                        I_TdsconCode.Validate(BusinessVolume, Stg_VIL_Tds_RateDiffMaster1.BusinessVolume);
                        I_TdsconCode.Validate(RateOfTds, Stg_VIL_Tds_RateDiffMaster1.RateOfTds);
                        I_TdsconCode.Validate(EntryBy, Stg_VIL_Tds_RateDiffMaster1.EntryBy);
                        I_TdsconCode.Validate(EntryOn, Stg_VIL_Tds_RateDiffMaster1.EntryOn);
                        I_TdsconCode.Validate("Updated By", Stg_VIL_Tds_RateDiffMaster1."Updated By");
                        I_TdsconCode.Validate("Updated On", Stg_VIL_Tds_RateDiffMaster1."Updated On");
                        I_TdsconCode.Insert(true);
                    end;

                    // Update the staging record
                    Stg_VIL_Tds_RateDiffMaster1.Error := false;
                    Stg_VIL_Tds_RateDiffMaster1."Error Message" := '';
                    Stg_VIL_Tds_RateDiffMaster1."TDS Created" := true;
                    Stg_VIL_Tds_RateDiffMaster1."TDS No." := Stg_VIL_Tds_RateDiffMaster1."PAN No";
                    Stg_VIL_Tds_RateDiffMaster1.Modify();
                    JsonObj := CreateJsonData('Stg_VIL_Tds_RateDiffMaster', Format(Stg_VIL_Tds_RateDiffMaster1."PkTds Id"), 'Success', 'Success response', '');
                end;
                JsonArray.Add(JsonObj);//
            until Stg_VIL_Tds_RateDiffMaster1.Next() = 0;
            CallRestAPI(JsonArray);//AJ
        end;
    end;

    [TryFunction]
    procedure CreateTdsSection(var AllowedSections: Record "Allowed Sections"; Stg_VIL_Tds_RateDiffMaster: Record Stg_VIL_Tds_RateDiffMaster; var VendorNo: Code[20])
    var
        rec_vendor: Record Vendor;
    begin
        rec_vendor.Reset();
        rec_vendor.SetRange("P.A.N. No.", Stg_VIL_Tds_RateDiffMaster."PAN No");
        if not rec_vendor.FindFirst() then
            Error('Vendor not found for PAN No: %1', Stg_VIL_Tds_RateDiffMaster."PAN No");

        VendorNo := rec_vendor."No.";
        Message('Vendor No. found: %1 for PAN No: %2', VendorNo, Stg_VIL_Tds_RateDiffMaster."PAN No"); // Debugging message

        AllowedSections.Reset();
        AllowedSections.SetRange("Vendor No", VendorNo);
        AllowedSections.SetRange("TDS Section", '194C.');
        if not AllowedSections.FindFirst() then
            exit;
    end;

    procedure InsertAllowedSection(VendorNo: Code[20])
    var
        AllowedSections: Record "Allowed Sections";
    begin
        AllowedSections.Init();
        AllowedSections.Validate("Vendor No", VendorNo);
        AllowedSections.Validate("TDS Section", '194C.');
        AllowedSections.Insert();
        Message('Successfully inserted Allowed Section for Vendor No: %1', VendorNo); // Debugging message
    end;

    [TryFunction]
    procedure CreateTdsRateDiff(var Rec_TdsConsCode: Record "TDS Concessional Code"; Stg_VIL_Tds_RateDiffMaster: Record Stg_VIL_Tds_RateDiffMaster)
    var
        rec_vendor: Record Vendor;
        AllowedSections: Record "Allowed Sections";
    begin
        rec_vendor.Reset();
        rec_vendor.SetRange("P.A.N. No.", Stg_VIL_Tds_RateDiffMaster."PAN No");
        if not rec_vendor.FindFirst() then
            Error('PAN NOT Found')
        else begin
            Rec_TdsConsCode.Validate("Vendor No.", rec_vendor."No.");
            Rec_TdsConsCode.Validate(Section, '194C.');
        end;
        Rec_TdsConsCode.Validate("Concessional Code", 'T');
        Rec_TdsConsCode.Validate("Certificate No.", Stg_VIL_Tds_RateDiffMaster."Certificate No.");
        Rec_TdsConsCode.Validate("PkTds Id", Stg_Vil_Tds_RateDiffMaster."PkTds Id");
        Rec_TdsConsCode.Validate("Start Date", Stg_VIL_Tds_RateDiffMaster."Valid From");
        Rec_TdsConsCode.Validate("End Date", Stg_VIL_Tds_RateDiffMaster."Valid Upto");
        Rec_TdsConsCode.Validate(TdsType, Stg_VIL_Tds_RateDiffMaster.TdsType);
        Rec_TdsConsCode.Validate("PAN No", Stg_VIL_Tds_RateDiffMaster."PAN No");
        Rec_TdsConsCode.Validate(BusinessVolume, Stg_VIL_Tds_RateDiffMaster.BusinessVolume);
        Rec_TdsConsCode.Validate(RateOfTds, Stg_VIL_Tds_RateDiffMaster.RateOfTds);
        Rec_TdsConsCode.Validate(EntryBy, Stg_VIL_Tds_RateDiffMaster.EntryBy);
        Rec_TdsConsCode.Validate(EntryOn, Stg_VIL_Tds_RateDiffMaster.EntryOn);
        Rec_TdsConsCode.Validate("Updated By", Stg_VIL_Tds_RateDiffMaster."Updated By");
        Rec_TdsConsCode.Validate("Updated On", Stg_VIL_Tds_RateDiffMaster."Updated On");
    end;

    //Process Darwin Employee
    procedure ProcessDarwinEmp()
    var
        Stg_Vil_EmployeeDetails1: Record Stg_Vil_EmployeeDetails;
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Stg_Vil_EmployeeDetails1.Reset();
        Stg_Vil_EmployeeDetails1.SetRange(Error, false);
        Stg_Vil_EmployeeDetails1.SetRange("Emp Created", false);
        Stg_Vil_EmployeeDetails1.SetRange("Emp No.", '');
        if Stg_Vil_EmployeeDetails1.FindSet() then
            repeat
                Clear(JsonObj);
                ClearLastError();
                Darwin_Dim.Init();
                success := CreateDarwinDim(Darwin_Dim, Stg_Vil_EmployeeDetails1);
                if not success then begin
                    Stg_Vil_EmployeeDetails1.Error := true;
                    Stg_Vil_EmployeeDetails1."Error Message Dim" := GetLastErrorText(); // Capturing the actual error
                    Stg_Vil_EmployeeDetails1."Emp Created" := false;
                    Stg_Vil_EmployeeDetails1."Emp No." := '';
                    Stg_Vil_EmployeeDetails1.Modify();
                    JsonObj := CreateJsonData('Stg_Vil_EmployeeDetails', Format(Stg_Vil_EmployeeDetails1.srno1), 'Failed', GetLastErrorText(), '');
                end else begin
                    if not Darwin_Dim.Insert(true) then
                        Darwin_Dim.Modify();
                    Stg_Vil_EmployeeDetails1.Error := false;
                    Stg_Vil_EmployeeDetails1."Error Message Dim" := '';
                    Stg_Vil_EmployeeDetails1."Error Message Emp" := '';
                    Stg_Vil_EmployeeDetails1."Error Message Darwin" := '';
                    Stg_Vil_EmployeeDetails1."Emp Created" := true;
                    Stg_Vil_EmployeeDetails1.Modify();
                    JsonObj := CreateJsonData('Stg_Vil_EmployeeDetails', Format(Stg_Vil_EmployeeDetails1.srno1), 'Success', 'Success response', '');
                end;
                JsonArray.Add(JsonObj);//AJ
            until Stg_Vil_EmployeeDetails1.Next() = 0;
        CallRestAPI(JsonArray);//AJ
    end;

    procedure ProcessDarwinEmp1()
    var
        Stg_Vil_EmployeeDetails1: Record Stg_Vil_EmployeeDetails;
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Stg_Vil_EmployeeDetails1.Reset();
        Stg_Vil_EmployeeDetails1.SetRange(Error, false);
        //  Stg_Vil_EmployeeDetails1.SetRange("Emp Created", false);
        Stg_Vil_EmployeeDetails1.SetRange("Emp No.", '');
        if Stg_Vil_EmployeeDetails1.FindSet() then
            repeat
                Clear(JsonObj);
                ClearLastError();
                Rec_Employee.Init();
                success := CreateDarwinEmp(Rec_Employee, Stg_Vil_EmployeeDetails1);
                if not success then begin
                    Stg_Vil_EmployeeDetails1.Error := true;
                    Stg_Vil_EmployeeDetails1."Error Message Emp" := GetLastErrorText(); // Capturing the actual error
                    Stg_Vil_EmployeeDetails1."Emp Created" := false;
                    Stg_Vil_EmployeeDetails1."Emp No." := '';
                    Stg_Vil_EmployeeDetails1.Modify();
                    JsonObj := CreateJsonData('Stg_Vil_EmployeeDetails', Stg_Vil_EmployeeDetails1.employee_id, 'Failed', GetLastErrorText(), '');
                end else begin
                    if not Rec_Employee.Insert(true) then
                        Stg_Vil_EmployeeDetails1.Error := false;
                    Stg_Vil_EmployeeDetails1."Error Message Dim" := '';
                    Stg_Vil_EmployeeDetails1."Error Message Emp" := '';
                    Stg_Vil_EmployeeDetails1."Error Message Darwin" := '';
                    Stg_Vil_EmployeeDetails1."Emp Created" := true;
                    Stg_Vil_EmployeeDetails1.Modify();
                    JsonObj := CreateJsonData('Stg_Vil_EmployeeDetails', Stg_Vil_EmployeeDetails1.employee_id, 'Success', 'Success response', '');
                end;
                JsonArray.Add(JsonObj);//AJ
            until Stg_Vil_EmployeeDetails1.Next() = 0;
        CallRestAPI(JsonArray);//AJ
    end;

    procedure ProcessDarwinEmp2()
    var
        Stg_Vil_EmployeeDetails1: Record Stg_Vil_EmployeeDetails;
        JsonObj: JsonObject;//AJ
        JsonArray: JsonArray;//AJ
    begin
        Clear(JsonArray);
        Stg_Vil_EmployeeDetails1.Reset();
        Stg_Vil_EmployeeDetails1.SetRange(Error, false);
        //Stg_Vil_EmployeeDetails1.SetRange("Emp Created", false);
        Stg_Vil_EmployeeDetails1.SetRange("Emp No.", '');
        if Stg_Vil_EmployeeDetails1.FindSet() then begin
            repeat
                Clear(JsonObj);
                ClearLastError();
                //Emp Master
                Rec_DarwinEmp.Init();
                success := CreateDarwinEmpMaster(Rec_DarwinEmp, Stg_Vil_EmployeeDetails1);
                if not success then begin
                    Stg_Vil_EmployeeDetails1.Error := true;
                    Stg_Vil_EmployeeDetails1."Error Message Darwin" := GetLastErrorText(); // Capturing the actual error
                    Stg_Vil_EmployeeDetails1."Emp Created" := false;
                    Stg_Vil_EmployeeDetails1."Emp No." := '';
                    Stg_Vil_EmployeeDetails1.Modify();
                    JsonObj := CreateJsonData('Stg_Vil_EmployeeDetails', Stg_Vil_EmployeeDetails1.employee_id, 'Failed', GetLastErrorText(), '');
                end else begin
                    if not Rec_DarwinEmp.Insert(true) then
                        Rec_DarwinEmp.Modify();
                    Stg_Vil_EmployeeDetails1.Error := false;
                    Stg_Vil_EmployeeDetails1."Error Message Dim" := '';
                    Stg_Vil_EmployeeDetails1."Error Message Emp" := '';
                    Stg_Vil_EmployeeDetails1."Error Message Darwin" := '';
                    Stg_Vil_EmployeeDetails1."Emp Created" := true;
                    Stg_Vil_EmployeeDetails1.Modify();
                    JsonObj := CreateJsonData('Stg_Vil_EmployeeDetails', Stg_Vil_EmployeeDetails1.employee_id, 'Success', 'Success response', '');//AJ
                end;
                JsonArray.Add(JsonObj);//AJ
            until Stg_Vil_EmployeeDetails1.Next() = 0;
            CallRestAPI(JsonArray);//AJ
        end;
    end;

    [TryFunction]
    procedure CreateDarwinDim(var Rec_DarDim: Record "Dimension Value"; Stg_Vil_EmployeeDetails: Record Stg_Vil_EmployeeDetails)
    begin
        Rec_DarDim.Validate("Dimension Code", 'EMPLOYEE');
        Rec_DarDim.Validate(Code, Stg_Vil_EmployeeDetails.employee_id);
        Rec_DarDim.Validate(Name, CopyStr(Stg_Vil_EmployeeDetails.full_name, 1, 50));
        Rec_DarDim.Validate("Staging Code", Stg_Vil_EmployeeDetails.srno1);
    end;

    [TryFunction]
    procedure CreateDarwinEmp(var Rec_Emp: Record Employee; Stg_Vil_EmployeeDetailsEmp: Record Stg_Vil_EmployeeDetails)
    var
        Rec_PostCode: Record "Post Code";
    begin
        Rec_Emp.Validate("No.", Stg_Vil_EmployeeDetailsEmp.employee_id);
        Rec_Emp.Validate("First Name", Stg_Vil_EmployeeDetailsEmp.first_name);
        Rec_Emp.Validate("Last Name", Stg_Vil_EmployeeDetailsEmp.last_name);
        Rec_Emp.Validate("Search Name", Stg_Vil_EmployeeDetailsEmp.full_name);
        // if Stg_Vil_EmployeeDetailsEmp.Active then begin
        //   Rec_Emp.Validate(Status, Rec_Emp.Status::Active);
        //end;
        Rec_Emp.Validate("Bank Account No.", Stg_Vil_EmployeeDetailsEmp.bank_account);
        Rec_Emp.Validate("Bank Branch No.", Stg_Vil_EmployeeDetailsEmp.bank_branch);
        Rec_Emp.Validate(Address, CopyStr(Stg_Vil_EmployeeDetailsEmp.current_address, 1, 100));
        Rec_PostCode.Reset();
        Rec_PostCode.SetRange(Code, Stg_Vil_EmployeeDetailsEmp.current_pin_code);
        if Rec_PostCode.FindFirst() then begin
            Rec_Emp.Validate("Post Code", Rec_PostCode.Code);
        end;
        Rec_Emp.Validate("Birth Date", Stg_Vil_EmployeeDetailsEmp.date_of_birth);
        Rec_Emp.Validate("Employment Date", Stg_Vil_EmployeeDetailsEmp.date_of_joining);
        Rec_Emp.Validate("Job Title", Stg_Vil_EmployeeDetailsEmp.designation);
        // Rec_Emp.Validate(srno1, Stg_Vil_EmployeeDetailsEmp.srno1);// AB 090725
        Rec_Emp.Validate(Gender, Stg_Vil_EmployeeDetailsEmp.gender);
        Rec_Emp.Validate("Phone No.", Stg_Vil_EmployeeDetailsEmp.office);
        Rec_Emp.Validate("E-Mail", Stg_Vil_EmployeeDetailsEmp.personal_email_id);
        Rec_Emp.Validate(bank_name, Stg_Vil_EmployeeDetailsEmp.bank_name);
        Rec_Emp.Validate(grade, Stg_Vil_EmployeeDetailsEmp.grade);
        Rec_Emp.Validate("bank_name", Stg_Vil_EmployeeDetailsEmp.bank_name);
        Rec_Emp.Validate("grade", Stg_Vil_EmployeeDetailsEmp.grade);
        Rec_Emp.Validate("job_level", Stg_Vil_EmployeeDetailsEmp.job_level);
        Rec_Emp.Validate("job_level_code", Stg_Vil_EmployeeDetailsEmp.job_level_code);
        Rec_Emp.Validate("role_name", Stg_Vil_EmployeeDetailsEmp.role_name);
        Rec_Emp.Validate("role_code", Stg_Vil_EmployeeDetailsEmp.role_code);
        Rec_Emp.Validate("company_email_id", Stg_Vil_EmployeeDetailsEmp.company_email_id);
        // Rec_Emp.Validate("separation_status", Stg_Vil_EmployeeDetailsEmp.separation_status); Raja 02072025
        Rec_Emp.Validate("dependents", Stg_Vil_EmployeeDetailsEmp.dependents);
        Rec_Emp.Validate("hod_employee_id", Stg_Vil_EmployeeDetailsEmp.hod_employee_id);
        Rec_Emp.Validate("group_company_code", Stg_Vil_EmployeeDetailsEmp.group_company_code);
        Rec_Emp.Validate("department_code", Stg_Vil_EmployeeDetailsEmp.department_code);
        Rec_Emp.Validate("work_area_code", Stg_Vil_EmployeeDetailsEmp.work_area_code);
        Rec_Emp.Validate("date_of_exit", Stg_Vil_EmployeeDetailsEmp.date_of_exit);
        Rec_Emp.Validate("office_mobile_no", Stg_Vil_EmployeeDetailsEmp.office_mobile_no);
        Rec_Emp.Validate("primary_mobile_number", Stg_Vil_EmployeeDetailsEmp.primary_mobile_number);
        Rec_Emp.Validate("bank_pan", Stg_Vil_EmployeeDetailsEmp.bank_pan);
        Rec_Emp.Validate("direct_manager_employee_id", Stg_Vil_EmployeeDetailsEmp.direct_manager_employee_id);
        Rec_Emp.Validate("departments_hierarchy", Stg_Vil_EmployeeDetailsEmp.departments_hierarchy);
        Rec_Emp.Validate("department_name", Stg_Vil_EmployeeDetailsEmp.department_name);
        Rec_Emp.Validate("office_location", Stg_Vil_EmployeeDetailsEmp.office_location);
        Rec_Emp.Validate("band", Stg_Vil_EmployeeDetailsEmp.band);
        Rec_Emp.Validate("Entryon", Stg_Vil_EmployeeDetailsEmp.Entryon);
        Rec_Emp.Validate("Updateon", Stg_Vil_EmployeeDetailsEmp.Updateon);
        Rec_Emp.Validate("Active", Stg_Vil_EmployeeDetailsEmp.Active);
        Rec_Emp.Validate("admin_deactivate_reason", Stg_Vil_EmployeeDetailsEmp.admin_deactivate_reason);
        Rec_Emp.Validate("admin_deactivation_type", Stg_Vil_EmployeeDetailsEmp.admin_deactivation_type);
        Rec_Emp.Validate("attendance_policy", Stg_Vil_EmployeeDetailsEmp.attendance_policy);
        Rec_Emp.Validate("business_unit", Stg_Vil_EmployeeDetailsEmp.business_unit);
        Rec_Emp.Validate("business_unit_cost_center", Stg_Vil_EmployeeDetailsEmp.business_unit_cost_center);
        Rec_Emp.Validate("ctc", Stg_Vil_EmployeeDetailsEmp.ctc);
        Rec_Emp.Validate("ctc_in_base_currency", Stg_Vil_EmployeeDetailsEmp.ctc_in_base_currency);
        Rec_Emp.Validate("checkin_access", Stg_Vil_EmployeeDetailsEmp.checkin_access);
        Rec_Emp.Validate("cost_center", Stg_Vil_EmployeeDetailsEmp.cost_center);
        Rec_Emp.Validate("cost_center_id", Stg_Vil_EmployeeDetailsEmp.cost_center_id);
        Rec_Emp.Validate("cost_center_name", Stg_Vil_EmployeeDetailsEmp.cost_center_name);
        Rec_Emp.Validate("date_of_activation", Stg_Vil_EmployeeDetailsEmp.date_of_activation);
        Rec_Emp.Validate("department", Stg_Vil_EmployeeDetailsEmp.department);
        Rec_Emp.Validate("department_cost_center", Stg_Vil_EmployeeDetailsEmp.department_cost_center);
        Rec_Emp.Validate("departments_hierarchy_with_codes", Stg_Vil_EmployeeDetailsEmp.departments_hierarchy_with_codes);
        Rec_Emp.Validate("designation_alias", Stg_Vil_EmployeeDetailsEmp.designation_alias);
        Rec_Emp.Validate("designation_effective_from", Stg_Vil_EmployeeDetailsEmp.designation_effective_from);
        Rec_Emp.Validate("direct_manager", Stg_Vil_EmployeeDetailsEmp.direct_manager);
        Rec_Emp.Validate("direct_manager_position_id", Stg_Vil_EmployeeDetailsEmp.direct_manager_position_id);
        Rec_Emp.Validate("direct_manager_email", Stg_Vil_EmployeeDetailsEmp.direct_manager_email);
        Rec_Emp.Validate("direct_manager_name", Stg_Vil_EmployeeDetailsEmp.direct_manager_name);
        Rec_Emp.Validate("division", Stg_Vil_EmployeeDetailsEmp.division);
        Rec_Emp.Validate("direct_reportees_employee_id", Stg_Vil_EmployeeDetailsEmp.direct_reportees_employee_id);
        Rec_Emp.Validate("do_not_hire", Stg_Vil_EmployeeDetailsEmp.do_not_hire);
        Rec_Emp.Validate("do_not_hire_comment", Stg_Vil_EmployeeDetailsEmp.do_not_hire_comment);
        Rec_Emp.Validate("dotted_line_manager", Stg_Vil_EmployeeDetailsEmp.dotted_line_manager);
        Rec_Emp.Validate("dotted_line_manager_email", Stg_Vil_EmployeeDetailsEmp.dotted_line_manager_email);
        Rec_Emp.Validate("dotted_line_manager_employee_id", Stg_Vil_EmployeeDetailsEmp.dotted_line_manager_employee_id);
        Rec_Emp.Validate("dotted_line_manager_name", Stg_Vil_EmployeeDetailsEmp.dotted_line_manager_name);
        Rec_Emp.Validate("functional_area", Stg_Vil_EmployeeDetailsEmp.functional_area);
        Rec_Emp.Validate("functional_area_code", Stg_Vil_EmployeeDetailsEmp.functional_area_code);
        Rec_Emp.Validate("functional_area_cost_center", Stg_Vil_EmployeeDetailsEmp.functional_area_cost_center);
        Rec_Emp.Validate("functional_head", Stg_Vil_EmployeeDetailsEmp.functional_head);
        Rec_Emp.Validate("group_company", Stg_Vil_EmployeeDetailsEmp.group_company);
        Rec_Emp.Validate("hod", Stg_Vil_EmployeeDetailsEmp.hod);
        Rec_Emp.Validate("hod_email_id", Stg_Vil_EmployeeDetailsEmp.hod_email_id);
        Rec_Emp.Validate("hrbp_email_id", Stg_Vil_EmployeeDetailsEmp.hrbp_email_id);
        Rec_Emp.Validate("hrbp_employee_id", Stg_Vil_EmployeeDetailsEmp.hrbp_employee_id);
        Rec_Emp.Validate("hrbp_name", Stg_Vil_EmployeeDetailsEmp.hrbp_name);
        Rec_Emp.Validate("is_on_notice_period", Stg_Vil_EmployeeDetailsEmp.is_on_notice_period);
        Rec_Emp.Validate("mobile_access", Stg_Vil_EmployeeDetailsEmp.mobile_access);
        Rec_Emp.Validate("notice_period_assigned", Stg_Vil_EmployeeDetailsEmp.notice_period_assigned);
        // Rec_Emp.Validate("pms_active_goal_plan", Stg_Vil_EmployeeDetailsEmp.pms_active_goal_plan); // AB 040725
        Rec_Emp.Validate("notice_period_start_date", Stg_Vil_EmployeeDetailsEmp.notice_period_start_date);
        Rec_Emp.Validate("pending_employees", Stg_Vil_EmployeeDetailsEmp.pending_employees);
        Rec_Emp.Validate("performance_designation_department", Stg_Vil_EmployeeDetailsEmp.performance_designation_department);
        Rec_Emp.Validate("performance_manager", Stg_Vil_EmployeeDetailsEmp.performance_manager);
        // Rec_Emp.Validate("probation_period", Stg_Vil_EmployeeDetailsEmp.probation_period);// AB 040725
        Rec_Emp.Validate("rehire_by", Stg_Vil_EmployeeDetailsEmp.rehire_by);
        Rec_Emp.Validate("rehire_on", Stg_Vil_EmployeeDetailsEmp.rehire_on);
        Rec_Emp.Validate("rehire_reason", Stg_Vil_EmployeeDetailsEmp.rehire_reason);
        Rec_Emp.Validate("salary_structure", Stg_Vil_EmployeeDetailsEmp.salary_structure);
        Rec_Emp.Validate("termination_comment", Stg_Vil_EmployeeDetailsEmp.termination_comment);
        Rec_Emp.Validate("total_ctc", Stg_Vil_EmployeeDetailsEmp.total_ctc);
        Rec_Emp.Validate("total_ctc_in_base_currency", Stg_Vil_EmployeeDetailsEmp.total_ctc_in_base_currency);
        Rec_Emp.Validate("variable_pay", Stg_Vil_EmployeeDetailsEmp.variable_pay);
        Rec_Emp.Validate("total_experience", Stg_Vil_EmployeeDetailsEmp.total_experience);
        Rec_Emp.Validate("variable_pay_in_base_currency", Stg_Vil_EmployeeDetailsEmp.variable_pay_in_base_currency);
        Rec_Emp.Validate("variable_pay_with_name", Stg_Vil_EmployeeDetailsEmp.variable_pay_with_name);
        Rec_Emp.Validate("variable_pay_with_name_in_base_currency", Stg_Vil_EmployeeDetailsEmp.variable_pay_with_name_in_base_currency);
        Rec_Emp.Validate("absconding_from_date", Stg_Vil_EmployeeDetailsEmp.absconding_from_date);
        Rec_Emp.Validate("anniversary_date", Stg_Vil_EmployeeDetailsEmp.anniversary_date);
        Rec_Emp.Validate("base_office_location", Stg_Vil_EmployeeDetailsEmp.base_office_location);
        Rec_Emp.Validate("blood_group", Stg_Vil_EmployeeDetailsEmp.blood_group);
        Rec_Emp.Validate("candidate_id", Stg_Vil_EmployeeDetailsEmp.candidate_id);
        Rec_Emp.Validate("center_type", Stg_Vil_EmployeeDetailsEmp.center_type);
        Rec_Emp.Validate("city_type", Stg_Vil_EmployeeDetailsEmp.city_type);
        Rec_Emp.Validate("date_of_birth_access", Stg_Vil_EmployeeDetailsEmp.date_of_birth_access);
        Rec_Emp.Validate("date_of_resignation", Stg_Vil_EmployeeDetailsEmp.date_of_resignation);
        Rec_Emp.Validate("esic_applicable", Stg_Vil_EmployeeDetailsEmp.esic_applicable);
        Rec_Emp.Validate("esic_applicable_from", Stg_Vil_EmployeeDetailsEmp.esic_applicable_from);
        Rec_Emp.Validate("esic_number", Stg_Vil_EmployeeDetailsEmp.esic_number);
        Rec_Emp.Validate("esic_registration_code", Stg_Vil_EmployeeDetailsEmp.esic_registration_code);
        Rec_Emp.Validate("education_details", Stg_Vil_EmployeeDetailsEmp.education_details);
        Rec_Emp.Validate("emergency_contact_number", Stg_Vil_EmployeeDetailsEmp.emergency_contact_number);
        Rec_Emp.Validate("emergency_contact_person", Stg_Vil_EmployeeDetailsEmp.emergency_contact_person);
        Rec_Emp.Validate("emergency_contact_relation", Stg_Vil_EmployeeDetailsEmp.emergency_contact_relation);
        Rec_Emp.Validate("emergency_contact_country_code", Stg_Vil_EmployeeDetailsEmp.emergency_contact_country_code);
        Rec_Emp.Validate("existing_member_of_eps", Stg_Vil_EmployeeDetailsEmp.existing_member_of_eps);
        Rec_Emp.Validate("facebook_id", Stg_Vil_EmployeeDetailsEmp.facebook_id);
        Rec_Emp.Validate("gratuity_number", Stg_Vil_EmployeeDetailsEmp.gratuity_number);
        Rec_Emp.Validate("group_date_of_joining", Stg_Vil_EmployeeDetailsEmp.group_date_of_joining);
        Rec_Emp.Validate("is_aadhaar_document_uploaded", Stg_Vil_EmployeeDetailsEmp.is_aadhaar_document_uploaded);
        Rec_Emp.Validate("is_absconding", Stg_Vil_EmployeeDetailsEmp.is_absconding);
        Rec_Emp.Validate("is_attachments_uploaded", Stg_Vil_EmployeeDetailsEmp.is_attachments_uploaded);
        Rec_Emp.Validate("is_document_for_offer_uploaded", Stg_Vil_EmployeeDetailsEmp.is_document_for_offer_uploaded);
        Rec_Emp.Validate("is_documents_for_offer_uploaded", Stg_Vil_EmployeeDetailsEmp.is_documents_for_offer_uploaded);
        Rec_Emp.Validate("is_driving_licence_document_uploaded", Stg_Vil_EmployeeDetailsEmp.is_driving_licence_document_uploaded);
        Rec_Emp.Validate("is_election_id_card_document_uploaded", Stg_Vil_EmployeeDetailsEmp.is_election_id_card_document_uploaded);
        Rec_Emp.Validate("is_pan_card_document_uploaded", Stg_Vil_EmployeeDetailsEmp.is_pan_card_document_uploaded);
        Rec_Emp.Validate("is_passbook_of_bank_or_post_office_document_uploaded", Stg_Vil_EmployeeDetailsEmp.is_passbook_of_bank_or_post_office_document_uploaded);
        Rec_Emp.Validate("is_passport_document_uploaded", Stg_Vil_EmployeeDetailsEmp.is_passport_document_uploaded);
        Rec_Emp.Validate("is_profile_picture_document_uploaded", Stg_Vil_EmployeeDetailsEmp.is_profile_picture_document_uploaded);
        Rec_Emp.Validate("location_type", Stg_Vil_EmployeeDetailsEmp.location_type);
        Rec_Emp.Validate("linkedin_id", Stg_Vil_EmployeeDetailsEmp.linkedin_id);
        Rec_Emp.Validate("marriage_anniversary_access", Stg_Vil_EmployeeDetailsEmp.marriage_anniversary_access);
        Rec_Emp.Validate("name_as_per_aadhar", Stg_Vil_EmployeeDetailsEmp.name_as_per_aadhar);
        Rec_Emp.Validate("name_as_per_esic", Stg_Vil_EmployeeDetailsEmp.name_as_per_esic);
        Rec_Emp.Validate("office_address", Stg_Vil_EmployeeDetailsEmp.office_address);
        Rec_Emp.Validate("office_area", Stg_Vil_EmployeeDetailsEmp.office_area);
        Rec_Emp.Validate("office_city", Stg_Vil_EmployeeDetailsEmp.office_city);
        Rec_Emp.Validate("office_country", Stg_Vil_EmployeeDetailsEmp.office_country);
        Rec_Emp.Validate("office_region", Stg_Vil_EmployeeDetailsEmp.office_region);
        Rec_Emp.Validate("office_location_cost_center", Stg_Vil_EmployeeDetailsEmp.office_location_cost_center);
        Rec_Emp.Validate("office_mobile_country_code", Stg_Vil_EmployeeDetailsEmp.office_mobile_country_code);
        Rec_Emp.Validate("office_state", Stg_Vil_EmployeeDetailsEmp.office_state);
        // Rec_Emp.Validate("pf_contribution", Stg_Vil_EmployeeDetailsEmp.pf_contribution);// AB 040725
        Rec_Emp.Validate("pf_applicable_from", Stg_Vil_EmployeeDetailsEmp.pf_applicable_from);
        Rec_Emp.Validate("pf_number", Stg_Vil_EmployeeDetailsEmp.pf_number);
        Rec_Emp.Validate("pf_registration_location", Stg_Vil_EmployeeDetailsEmp.pf_registration_location);
        Rec_Emp.Validate("pf_restricted", Stg_Vil_EmployeeDetailsEmp.pf_restricted);
        Rec_Emp.Validate("pt_state", Stg_Vil_EmployeeDetailsEmp.pt_state);
        Rec_Emp.Validate("primary_mobile_country_code", Stg_Vil_EmployeeDetailsEmp.primary_mobile_country_code);
        Rec_Emp.Validate("self_service", Stg_Vil_EmployeeDetailsEmp.self_service);
        Rec_Emp.Validate("restrict_company_pf", Stg_Vil_EmployeeDetailsEmp.restrict_company_pf);
        Rec_Emp.Validate("user_unique_id", Stg_Vil_EmployeeDetailsEmp.user_unique_id);
        Rec_Emp.Validate("uan_number", Stg_Vil_EmployeeDetailsEmp.uan_number);
        Rec_Emp.Validate("actual_dob", Stg_Vil_EmployeeDetailsEmp.actual_dob);
        Rec_Emp.Validate("accommodation_type", Stg_Vil_EmployeeDetailsEmp.accommodation_type);
        Rec_Emp.Validate("avg_kra_rating", Stg_Vil_EmployeeDetailsEmp.avg_kra_rating);
        // Rec_Emp.Validate("concern_raised_by_employee", Stg_Vil_EmployeeDetailsEmp.concern_raised_by_employee);// 040725
        Rec_Emp.Validate("exit_analyst_hr", Stg_Vil_EmployeeDetailsEmp.exit_analyst_hr);
        Rec_Emp.Validate("fathers_name", Stg_Vil_EmployeeDetailsEmp.fathers_name);
        Rec_Emp.Validate("group_hr_head", Stg_Vil_EmployeeDetailsEmp.group_hr_head);
        Rec_Emp.Validate("gross_sal", Stg_Vil_EmployeeDetailsEmp.gross_sal);
        Rec_Emp.Validate("hod_zh_fh", Stg_Vil_EmployeeDetailsEmp.hod_zh_fh);
        // Rec_Emp.Validate("letter_of_concern", Stg_Vil_EmployeeDetailsEmp.letter_of_concern);// AB 040725
        Rec_Emp.Validate("letter_of_concern_detail", Stg_Vil_EmployeeDetailsEmp.letter_of_concern_detail);
        Rec_Emp.Validate("md_chairman_director_group_ops", Stg_Vil_EmployeeDetailsEmp.md_chairman_director_group_ops);
        Rec_Emp.Validate("no_of_absent", Stg_Vil_EmployeeDetailsEmp.no_of_absent);
        Rec_Emp.Validate("no_of_high_negligence", Stg_Vil_EmployeeDetailsEmp.no_of_high_negligence);
        Rec_Emp.Validate("no_of_low_negligence", Stg_Vil_EmployeeDetailsEmp.no_of_low_negligence);
        Rec_Emp.Validate("no_of_incidents", Stg_Vil_EmployeeDetailsEmp.no_of_incidents);
        Rec_Emp.Validate("no_of_shabash_cards", Stg_Vil_EmployeeDetailsEmp.no_of_shabash_cards);
        Rec_Emp.Validate("no_of_tickets", Stg_Vil_EmployeeDetailsEmp.no_of_tickets);
        Rec_Emp.Validate("pli_frequency", Stg_Vil_EmployeeDetailsEmp.pli_frequency);
        // Rec_Emp.Validate("pli", Stg_Vil_EmployeeDetailsEmp.pli);// AB 
        Rec_Emp.Validate("shirt_size", Stg_Vil_EmployeeDetailsEmp.shirt_size);
        Rec_Emp.Validate("work_from_home_applicability", Stg_Vil_EmployeeDetailsEmp.work_from_home_applicability);
        Rec_Emp.Validate("work_from_home_ops", Stg_Vil_EmployeeDetailsEmp.work_from_home_ops);
        Rec_Emp.Validate("current_city", Stg_Vil_EmployeeDetailsEmp.current_city);
        Rec_Emp.Validate("current_state", Stg_Vil_EmployeeDetailsEmp.current_state);
        Rec_Emp.Validate("current_country", Stg_Vil_EmployeeDetailsEmp.current_country);
        Rec_Emp.Validate("emergency_address", Stg_Vil_EmployeeDetailsEmp.emergency_address);
        // Rec_Emp.Validate("office_mobile_access", Stg_Vil_EmployeeDetailsEmp.office_mobile_access); // AB 
        Rec_Emp.Validate("permanent_address", Stg_Vil_EmployeeDetailsEmp.permanent_address);
        Rec_Emp.Validate("permanent_pin_code", Stg_Vil_EmployeeDetailsEmp.permanent_pin_code);
        Rec_Emp.Validate("permanent_city", Stg_Vil_EmployeeDetailsEmp.permanent_city);
        Rec_Emp.Validate("permanent_country", Stg_Vil_EmployeeDetailsEmp.permanent_country);
        Rec_Emp.Validate("permanent_state", Stg_Vil_EmployeeDetailsEmp.permanent_state);
        Rec_Emp.Validate("personal_mobile_access", Stg_Vil_EmployeeDetailsEmp.personal_mobile_access);
        Rec_Emp.Validate("personal_mobile_no", Stg_Vil_EmployeeDetailsEmp.personal_mobile_no);
        Rec_Emp.Validate("personal_email_id_access", Stg_Vil_EmployeeDetailsEmp.personal_email_id_access);
        Rec_Emp.Validate("home", Stg_Vil_EmployeeDetailsEmp.home);
        Rec_Emp.Validate("fax", Stg_Vil_EmployeeDetailsEmp.fax);
        Rec_Emp.Validate("blackberry_pin", Stg_Vil_EmployeeDetailsEmp.blackberry_pin);
        Rec_Emp.Validate("personal", Stg_Vil_EmployeeDetailsEmp.personal);
        Rec_Emp.Validate("bank_ifsc", Stg_Vil_EmployeeDetailsEmp.bank_ifsc);
        Rec_Emp.Validate("aadhaar_number", Stg_Vil_EmployeeDetailsEmp.aadhaar_number);
        Rec_Emp.Validate("eps_applicability", Stg_Vil_EmployeeDetailsEmp.eps_applicability);

    end;

    [TryFunction]
    procedure CreateDarwinEmpMaster(var Rec_EmpMst: Record "Employee Master"; Stg_Vil_EmployeeDetailsEmp: Record Stg_Vil_EmployeeDetails)
    var
        Rec_PostCode: Record "Post Code";
    begin
        Rec_EmpMst.Validate("Employee Code", Stg_Vil_EmployeeDetailsEmp.employee_id);
        Rec_EmpMst.Validate("First Name", Stg_Vil_EmployeeDetailsEmp.first_name);
        Rec_EmpMst.Validate("Last Name", Stg_Vil_EmployeeDetailsEmp.last_name);
        Rec_EmpMst.Validate(Active, Stg_Vil_EmployeeDetailsEmp.Active);
        Rec_EmpMst.Validate("Bank Account", Stg_Vil_EmployeeDetailsEmp.bank_account);
        Rec_EmpMst.Validate("Bank Branch", Stg_Vil_EmployeeDetailsEmp.bank_branch);
        Rec_EmpMst.Validate("Current Address", CopyStr(Stg_Vil_EmployeeDetailsEmp.current_address, 1, 100));
        Rec_EmpMst.Validate("Date of Birth", Stg_Vil_EmployeeDetailsEmp.date_of_birth);
        Rec_EmpMst.Validate("Group Date of Joining", Stg_Vil_EmployeeDetailsEmp.date_of_joining);
        Rec_EmpMst.Validate(Designation, Stg_Vil_EmployeeDetailsEmp.designation);
        Rec_EmpMst.Validate("Entry No.", Stg_Vil_EmployeeDetailsEmp.srno1);
        Rec_EmpMst.Validate(Gender, Stg_Vil_EmployeeDetailsEmp.gender);
        Rec_EmpMst.Validate(office, Stg_Vil_EmployeeDetailsEmp.office);
        Rec_EmpMst.Validate("Personal Email ID", Stg_Vil_EmployeeDetailsEmp.personal_email_id);
        Rec_EmpMst.Validate("Employee Bank Name", Stg_Vil_EmployeeDetailsEmp.bank_name);
        Rec_EmpMst.Validate("Employee Grade", Stg_Vil_EmployeeDetailsEmp.grade);
        Rec_EmpMst.Validate("Job Level", Stg_Vil_EmployeeDetailsEmp.job_level);
        Rec_EmpMst.Validate("Job Level Code", Stg_Vil_EmployeeDetailsEmp.job_level_code);
        Rec_EmpMst.Validate("Role Name", Stg_Vil_EmployeeDetailsEmp.role_name);
        Rec_EmpMst.Validate("Role Code", Stg_Vil_EmployeeDetailsEmp.role_code);
        Rec_EmpMst.Validate("Company E-mail ID", Stg_Vil_EmployeeDetailsEmp.company_email_id);
        Rec_EmpMst.Validate("Separate Status", Stg_Vil_EmployeeDetailsEmp.separation_status);
        Rec_EmpMst.Validate("HOD Employee ID", Stg_Vil_EmployeeDetailsEmp.hod_employee_id);
        Rec_EmpMst.Validate("Group Company Code", Stg_Vil_EmployeeDetailsEmp.group_company_code);
        Rec_EmpMst.Validate("Department Code", Stg_Vil_EmployeeDetailsEmp.department_code);
        Rec_EmpMst.Validate("work area code", Stg_Vil_EmployeeDetailsEmp.work_area_code);
        Rec_EmpMst.Validate("Date of Exit", Stg_Vil_EmployeeDetailsEmp.date_of_exit);
        Rec_EmpMst.Validate("Office Mob No.", Stg_Vil_EmployeeDetailsEmp.office_mobile_no);
        Rec_EmpMst.Validate("Primary Mob No.", Stg_Vil_EmployeeDetailsEmp.primary_mobile_number);
        Rec_EmpMst.Validate("PAN No.", Stg_Vil_EmployeeDetailsEmp.bank_pan);
        Rec_EmpMst.Validate("Direct Manager Emp ID", Stg_Vil_EmployeeDetailsEmp.direct_manager_employee_id);
        Rec_EmpMst.Validate("Department Hierarchy", Stg_Vil_EmployeeDetailsEmp.departments_hierarchy);
        Rec_EmpMst.Validate("Department Name", Stg_Vil_EmployeeDetailsEmp.department_name);
        Rec_EmpMst.Validate("Off Location", Stg_Vil_EmployeeDetailsEmp.office_location);
        Rec_EmpMst.Validate("band", Stg_Vil_EmployeeDetailsEmp.band);
        Rec_EmpMst.Validate("Active", Stg_Vil_EmployeeDetailsEmp.Active);
        Rec_EmpMst.Validate("attendance policy", Stg_Vil_EmployeeDetailsEmp.attendance_policy);
        Rec_EmpMst.Validate("business unit", Stg_Vil_EmployeeDetailsEmp.business_unit);
        Rec_EmpMst.Validate("Business Unit Cost Centre", Stg_Vil_EmployeeDetailsEmp.business_unit_cost_center);
        Rec_EmpMst.Validate("ctc", Stg_Vil_EmployeeDetailsEmp.ctc);
        Rec_EmpMst.Validate("ctc in base currency", Stg_Vil_EmployeeDetailsEmp.ctc_in_base_currency);
        Rec_EmpMst.Validate("Check in Access", Stg_Vil_EmployeeDetailsEmp.checkin_access);
        Rec_EmpMst.Validate("Cost Centre", Stg_Vil_EmployeeDetailsEmp.cost_center);
        Rec_EmpMst.Validate("cost Centre id", Stg_Vil_EmployeeDetailsEmp.cost_center_id);
        Rec_EmpMst.Validate("cost Centre name", Stg_Vil_EmployeeDetailsEmp.cost_center_name);
        //Rec_EmpMst.Validate("date of activation", Stg_Vil_EmployeeDetailsEmp.date_of_activation);
        Rec_EmpMst.Validate("department", Stg_Vil_EmployeeDetailsEmp.department);
        Rec_EmpMst.Validate("department cost center", Stg_Vil_EmployeeDetailsEmp.department_cost_center);
        Rec_EmpMst.Validate("departments hierarchy with codes", Stg_Vil_EmployeeDetailsEmp.departments_hierarchy_with_codes);
        Rec_EmpMst.Validate("designation alias", Stg_Vil_EmployeeDetailsEmp.designation_alias);
        Rec_EmpMst.Validate("designation effective from", Stg_Vil_EmployeeDetailsEmp.designation_effective_from);
        Rec_EmpMst.Validate("direct manager", Stg_Vil_EmployeeDetailsEmp.direct_manager);
        Rec_EmpMst.Validate("direct manager position id", Stg_Vil_EmployeeDetailsEmp.direct_manager_position_id);
        Rec_EmpMst.Validate("direct manager email", Stg_Vil_EmployeeDetailsEmp.direct_manager_email);
        Rec_EmpMst.Validate("direct manager name", Stg_Vil_EmployeeDetailsEmp.direct_manager_name);
        Rec_EmpMst.Validate("division", Stg_Vil_EmployeeDetailsEmp.division);
        Rec_EmpMst.Validate("Direct Reportees Employee ID", Stg_Vil_EmployeeDetailsEmp.direct_reportees_employee_id);
        Rec_EmpMst.Validate("do not hire", Stg_Vil_EmployeeDetailsEmp.do_not_hire);
        Rec_EmpMst.Validate("do not hire comment", Stg_Vil_EmployeeDetailsEmp.do_not_hire_comment);
        Rec_EmpMst.Validate("dotted line manager", Stg_Vil_EmployeeDetailsEmp.dotted_line_manager);
        Rec_EmpMst.Validate("dotted line manager email", Stg_Vil_EmployeeDetailsEmp.dotted_line_manager_email);
        Rec_EmpMst.Validate("dotted line manager employee id", Stg_Vil_EmployeeDetailsEmp.dotted_line_manager_employee_id);
        Rec_EmpMst.Validate("dotted line manager name", Stg_Vil_EmployeeDetailsEmp.dotted_line_manager_name);
        Rec_EmpMst.Validate("functional area", Stg_Vil_EmployeeDetailsEmp.functional_area);
        Rec_EmpMst.Validate("functional area code", Stg_Vil_EmployeeDetailsEmp.functional_area_code);
        Rec_EmpMst.Validate("functional area cost center", Stg_Vil_EmployeeDetailsEmp.functional_area_cost_center);
        Rec_EmpMst.Validate("functional head", Stg_Vil_EmployeeDetailsEmp.functional_head);
        Rec_EmpMst.Validate("group company", Stg_Vil_EmployeeDetailsEmp.group_company);
        Rec_EmpMst.Validate("hod", Stg_Vil_EmployeeDetailsEmp.hod);
        Rec_EmpMst.Validate("hod email id", Stg_Vil_EmployeeDetailsEmp.hod_email_id);
        Rec_EmpMst.Validate("hrbp email id", Stg_Vil_EmployeeDetailsEmp.hrbp_email_id);
        Rec_EmpMst.Validate("hrbp employee id", Stg_Vil_EmployeeDetailsEmp.hrbp_employee_id);
        Rec_EmpMst.Validate("hrbp name", Stg_Vil_EmployeeDetailsEmp.hrbp_name);
        Rec_EmpMst.Validate("is on notice period", Stg_Vil_EmployeeDetailsEmp.is_on_notice_period);
        Rec_EmpMst.Validate("mobile access", Stg_Vil_EmployeeDetailsEmp.mobile_access);
        Rec_EmpMst.Validate("notice period assigned", Stg_Vil_EmployeeDetailsEmp.notice_period_assigned);
        Rec_EmpMst.Validate("pms active goal plan", Stg_Vil_EmployeeDetailsEmp.pms_active_goal_plan);
        Rec_EmpMst.Validate("notice period start date", Stg_Vil_EmployeeDetailsEmp.notice_period_start_date);
        Rec_EmpMst.Validate("pending employees", Stg_Vil_EmployeeDetailsEmp.pending_employees);
        Rec_EmpMst.Validate("performance designation department", Stg_Vil_EmployeeDetailsEmp.performance_designation_department);
        Rec_EmpMst.Validate("performance manager", Stg_Vil_EmployeeDetailsEmp.performance_manager);
        Rec_EmpMst.Validate("probation period", Stg_Vil_EmployeeDetailsEmp.probation_period);
        Rec_EmpMst.Validate("rehire by", Stg_Vil_EmployeeDetailsEmp.rehire_by);
        Rec_EmpMst.Validate("rehire on", Stg_Vil_EmployeeDetailsEmp.rehire_on);
        Rec_EmpMst.Validate("rehire reason", Stg_Vil_EmployeeDetailsEmp.rehire_reason);
        Rec_EmpMst.Validate("salary structure", Stg_Vil_EmployeeDetailsEmp.salary_structure);
        Rec_EmpMst.Validate("termination comment", Stg_Vil_EmployeeDetailsEmp.termination_comment);
        Rec_EmpMst.Validate("total ctc", Stg_Vil_EmployeeDetailsEmp.total_ctc);
        Rec_EmpMst.Validate("total ctc in base currency", Stg_Vil_EmployeeDetailsEmp.total_ctc_in_base_currency);
        Rec_EmpMst.Validate("variable pay", Stg_Vil_EmployeeDetailsEmp.variable_pay);
        Rec_EmpMst.Validate("total experience", Stg_Vil_EmployeeDetailsEmp.total_experience);
        Rec_EmpMst.Validate("variable pay in base currency", Stg_Vil_EmployeeDetailsEmp.variable_pay_in_base_currency);
        Rec_EmpMst.Validate("variable pay with name", Stg_Vil_EmployeeDetailsEmp.variable_pay_with_name);
        Rec_EmpMst.Validate("variable pay with name in base currency", Stg_Vil_EmployeeDetailsEmp.variable_pay_with_name_in_base_currency);
        Rec_EmpMst.Validate("absconding from date", Stg_Vil_EmployeeDetailsEmp.absconding_from_date);
        Rec_EmpMst.Validate("anniversary date", Stg_Vil_EmployeeDetailsEmp.anniversary_date);
        Rec_EmpMst.Validate("base office location", Stg_Vil_EmployeeDetailsEmp.base_office_location);
        Rec_EmpMst.Validate("blood group", Stg_Vil_EmployeeDetailsEmp.blood_group);
        Rec_EmpMst.Validate("candidate id", Stg_Vil_EmployeeDetailsEmp.candidate_id);
        Rec_EmpMst.Validate("center type", Stg_Vil_EmployeeDetailsEmp.center_type);
        Rec_EmpMst.Validate("city type", Stg_Vil_EmployeeDetailsEmp.city_type);
        Rec_EmpMst.Validate("date of birth access", Stg_Vil_EmployeeDetailsEmp.date_of_birth_access);
        Rec_EmpMst.Validate("date of resignation", Stg_Vil_EmployeeDetailsEmp.date_of_resignation);
        Rec_EmpMst.Validate("esic applicable", Stg_Vil_EmployeeDetailsEmp.esic_applicable);
        Rec_EmpMst.Validate("esic applicable from", Stg_Vil_EmployeeDetailsEmp.esic_applicable_from);
        Rec_EmpMst.Validate("esic number", Stg_Vil_EmployeeDetailsEmp.esic_number);
        Rec_EmpMst.Validate("esic registration code", Stg_Vil_EmployeeDetailsEmp.esic_registration_code);
        Rec_EmpMst.Validate("education details", Stg_Vil_EmployeeDetailsEmp.education_details);
        Rec_EmpMst.Validate("emergency contact number", Stg_Vil_EmployeeDetailsEmp.emergency_contact_number);
        Rec_EmpMst.Validate("emergency contact person", Stg_Vil_EmployeeDetailsEmp.emergency_contact_person);
        Rec_EmpMst.Validate("emergency contact relation", Stg_Vil_EmployeeDetailsEmp.emergency_contact_relation);
        Rec_EmpMst.Validate("emergency contact country code", Stg_Vil_EmployeeDetailsEmp.emergency_contact_country_code);
        Rec_EmpMst.Validate("existing member of eps", Stg_Vil_EmployeeDetailsEmp.existing_member_of_eps);
        Rec_EmpMst.Validate("facebook id", Stg_Vil_EmployeeDetailsEmp.facebook_id);
        Rec_EmpMst.Validate("gratuity number", Stg_Vil_EmployeeDetailsEmp.gratuity_number);
        Rec_EmpMst.Validate("group date of joining", Stg_Vil_EmployeeDetailsEmp.group_date_of_joining);
        Rec_EmpMst.Validate("is aadhaar document uploaded", Stg_Vil_EmployeeDetailsEmp.is_aadhaar_document_uploaded);
        Rec_EmpMst.Validate("is absconding", Stg_Vil_EmployeeDetailsEmp.is_absconding);
        Rec_EmpMst.Validate("is attachments uploaded", Stg_Vil_EmployeeDetailsEmp.is_attachments_uploaded);
        Rec_EmpMst.Validate("is document for offer uploaded", Stg_Vil_EmployeeDetailsEmp.is_document_for_offer_uploaded);
        Rec_EmpMst.Validate("is documents for offer uploaded", Stg_Vil_EmployeeDetailsEmp.is_documents_for_offer_uploaded);
        Rec_EmpMst.Validate("is driving licence document uploaded", Stg_Vil_EmployeeDetailsEmp.is_driving_licence_document_uploaded);
        Rec_EmpMst.Validate("is election id card document uploaded", Stg_Vil_EmployeeDetailsEmp.is_election_id_card_document_uploaded);
        Rec_EmpMst.Validate("is pan card document uploaded", Stg_Vil_EmployeeDetailsEmp.is_pan_card_document_uploaded);
        Rec_EmpMst.Validate("is passbook of bank or post office document uploaded", Stg_Vil_EmployeeDetailsEmp.is_passbook_of_bank_or_post_office_document_uploaded);
        Rec_EmpMst.Validate("is passport document uploaded", Stg_Vil_EmployeeDetailsEmp.is_passport_document_uploaded);
        Rec_EmpMst.Validate("is profile picture document uploaded", Stg_Vil_EmployeeDetailsEmp.is_profile_picture_document_uploaded);
        Rec_EmpMst.Validate("location type", Stg_Vil_EmployeeDetailsEmp.location_type);
        Rec_EmpMst.Validate("linkedin id", Stg_Vil_EmployeeDetailsEmp.linkedin_id);
        Rec_EmpMst.Validate("marriage anniversary access", Stg_Vil_EmployeeDetailsEmp.marriage_anniversary_access);
        Rec_EmpMst.Validate("name as per esic", Stg_Vil_EmployeeDetailsEmp.name_as_per_esic);
        Rec_EmpMst.Validate("office address", Stg_Vil_EmployeeDetailsEmp.office_address);
        Rec_EmpMst.Validate("office area", Stg_Vil_EmployeeDetailsEmp.office_area);
        Rec_EmpMst.Validate("office city", Stg_Vil_EmployeeDetailsEmp.office_city);
        Rec_EmpMst.Validate("office country", Stg_Vil_EmployeeDetailsEmp.office_country);
        Rec_EmpMst.Validate("office region", Stg_Vil_EmployeeDetailsEmp.office_region);
        Rec_EmpMst.Validate("office location cost center", Stg_Vil_EmployeeDetailsEmp.office_location_cost_center);
        Rec_EmpMst.Validate("office mobile country code", Stg_Vil_EmployeeDetailsEmp.office_mobile_country_code);
        Rec_EmpMst.Validate("office state", Stg_Vil_EmployeeDetailsEmp.office_state);
        Rec_EmpMst.Validate("pf contribution", Stg_Vil_EmployeeDetailsEmp.pf_contribution);
        Rec_EmpMst.Validate("pf applicable from", Stg_Vil_EmployeeDetailsEmp.pf_applicable_from);
        Rec_EmpMst.Validate("pf number", Stg_Vil_EmployeeDetailsEmp.pf_number);
        Rec_EmpMst.Validate("pf registration location", Stg_Vil_EmployeeDetailsEmp.pf_registration_location);
        Rec_EmpMst.Validate("pf restricted", Stg_Vil_EmployeeDetailsEmp.pf_restricted);
        Rec_EmpMst.Validate("pt state", Stg_Vil_EmployeeDetailsEmp.pt_state);
        Rec_EmpMst.Validate("primary mobile country code", Stg_Vil_EmployeeDetailsEmp.primary_mobile_country_code);
        Rec_EmpMst.Validate("self service", Stg_Vil_EmployeeDetailsEmp.self_service);
        Rec_EmpMst.Validate("restrict company pf", Stg_Vil_EmployeeDetailsEmp.restrict_company_pf);
        Rec_EmpMst.Validate("user unique id", Stg_Vil_EmployeeDetailsEmp.user_unique_id);
        Rec_EmpMst.Validate("uan number", Stg_Vil_EmployeeDetailsEmp.uan_number);
        Rec_EmpMst.Validate("actual dob", Stg_Vil_EmployeeDetailsEmp.actual_dob);
        Rec_EmpMst.Validate("accommodation type", Stg_Vil_EmployeeDetailsEmp.accommodation_type);
        Rec_EmpMst.Validate("avg kra rating", Stg_Vil_EmployeeDetailsEmp.avg_kra_rating);
        Rec_EmpMst.Validate("concern raised by employee", Stg_Vil_EmployeeDetailsEmp.concern_raised_by_employee);
        Rec_EmpMst.Validate("exit analyst hr", Stg_Vil_EmployeeDetailsEmp.exit_analyst_hr);
        Rec_EmpMst.Validate("Father's Name", Stg_Vil_EmployeeDetailsEmp.fathers_name);
        Rec_EmpMst.Validate("group hr head", Stg_Vil_EmployeeDetailsEmp.group_hr_head);
        Rec_EmpMst.Validate("Gross Salary", Stg_Vil_EmployeeDetailsEmp.gross_sal);
        Rec_EmpMst.Validate("HOD/ZH/FH", Stg_Vil_EmployeeDetailsEmp.hod_zh_fh);
        Rec_EmpMst.Validate("letter of concern", Stg_Vil_EmployeeDetailsEmp.letter_of_concern);
        Rec_EmpMst.Validate("letter of concern detail", Stg_Vil_EmployeeDetailsEmp.letter_of_concern_detail);
        Rec_EmpMst.Validate("MD/Chairman/Director/Group Ops", Stg_Vil_EmployeeDetailsEmp.md_chairman_director_group_ops);
        Rec_EmpMst.Validate("no. of absent", Stg_Vil_EmployeeDetailsEmp.no_of_absent);
        Rec_EmpMst.Validate("no. of high negligence", Stg_Vil_EmployeeDetailsEmp.no_of_high_negligence);
        Rec_EmpMst.Validate("no. of low negligence", Stg_Vil_EmployeeDetailsEmp.no_of_low_negligence);
        Rec_EmpMst.Validate("no. of incidents", Stg_Vil_EmployeeDetailsEmp.no_of_incidents);
        Rec_EmpMst.Validate("No. of Shabash Cards", Stg_Vil_EmployeeDetailsEmp.no_of_shabash_cards);
        Rec_EmpMst.Validate("No. of Tickets", Stg_Vil_EmployeeDetailsEmp.no_of_tickets);
        Rec_EmpMst.Validate("pli frequency", Stg_Vil_EmployeeDetailsEmp.pli_frequency);
        Rec_EmpMst.Validate("pli", Stg_Vil_EmployeeDetailsEmp.pli);
        Rec_EmpMst.Validate("shirt size", Stg_Vil_EmployeeDetailsEmp.shirt_size);
        Rec_EmpMst.Validate("work from home applicability", Stg_Vil_EmployeeDetailsEmp.work_from_home_applicability);
        Rec_EmpMst.Validate("work from home ops", Stg_Vil_EmployeeDetailsEmp.work_from_home_ops);
        Rec_EmpMst.Validate("current city", Stg_Vil_EmployeeDetailsEmp.current_city);
        Rec_EmpMst.Validate("current state", Stg_Vil_EmployeeDetailsEmp.current_state);
        Rec_EmpMst.Validate("current country", Stg_Vil_EmployeeDetailsEmp.current_country);
        Rec_EmpMst.Validate("emergency address", Stg_Vil_EmployeeDetailsEmp.emergency_address);
        Rec_EmpMst.Validate("office mobile access", Stg_Vil_EmployeeDetailsEmp.office_mobile_access);
        Rec_EmpMst.Validate("permanent address", Stg_Vil_EmployeeDetailsEmp.permanent_address);
        Rec_EmpMst.Validate("permanent pin code", Stg_Vil_EmployeeDetailsEmp.permanent_pin_code);
        Rec_EmpMst.Validate("permanent city", Stg_Vil_EmployeeDetailsEmp.permanent_city);
        Rec_EmpMst.Validate("permanent country", Stg_Vil_EmployeeDetailsEmp.permanent_country);
        Rec_EmpMst.Validate("permanent state", Stg_Vil_EmployeeDetailsEmp.permanent_state);
        Rec_EmpMst.Validate("personal mobile access", Stg_Vil_EmployeeDetailsEmp.personal_mobile_access);
        Rec_EmpMst.Validate("personal mobile no", Stg_Vil_EmployeeDetailsEmp.personal_mobile_no);
        Rec_EmpMst.Validate("personal email id access", Stg_Vil_EmployeeDetailsEmp.personal_email_id_access);
        Rec_EmpMst.Validate("home", Stg_Vil_EmployeeDetailsEmp.home);
        Rec_EmpMst.Validate("fax", Stg_Vil_EmployeeDetailsEmp.fax);
        Rec_EmpMst.Validate("blackberry pin", Stg_Vil_EmployeeDetailsEmp.blackberry_pin);
        Rec_EmpMst.Validate("personal", Stg_Vil_EmployeeDetailsEmp.personal);
        Rec_EmpMst.Validate("bank ifsc", Stg_Vil_EmployeeDetailsEmp.bank_ifsc);
        Rec_EmpMst.Validate("aadhaar number", Stg_Vil_EmployeeDetailsEmp.aadhaar_number);
        Rec_EmpMst.Validate("eps applicability", Stg_Vil_EmployeeDetailsEmp.eps_applicability);
    end;

    // AB 130326
    procedure StaffImprestPaymentGenJournal()
    var
        myInt: Integer;
        StaffImprestPayment: Record "Staff Imprest Payment";
    begin
        StaffImprestPayment.SetRange(Created, false);
        // StaffImprestPayment.SetRange("Doc No",'');
        if StaffImprestPayment.FindFirst() then
            repeat
                if not CreateGJ(StaffImprestPayment) then begin
                    StaffImprestPayment.Error := true;
                    if StrLen(GetLastErrorText) > 250 then
                        StaffImprestPayment."Error Message" := CopyStr(GetLastErrorText, 1, 250) else
                        StaffImprestPayment."Error Message" := GetLastErrorText;
                end else begin
                    StaffImprestPayment.Created := true;
                    StaffImprestPayment."Voucehr No." := DocumentNo;
                end;
                StaffImprestPayment.Modify();
            until StaffImprestPayment.Next() = 0;
    end;

    [TryFunction]
    local procedure CreateGJ(StaffImprestPayment: Record "Staff Imprest Payment")
    var
        GenJournalLine: Record "Gen. Journal Line";
        GenJournalLine2: Record "Gen. Journal Line";
        GenJournalBatch: Record "Gen. Journal Batch";
        LineNo: Integer;
        GenJnlTemplate: Code[20];
        GenJnlBatchName: Code[20];
        GeneralLedSetup: Record "General Ledger Setup";
        Year: Integer;
        PostingDate: Date;

    begin
        GeneralLedSetup.Get();
        GeneralLedSetup.TestField("Staff intrest Credit");
        GeneralLedSetup.TestField("Staff intrest Debit");
        GenJournalLine2.Reset();
        GenJournalLine2.SetRange("Journal Template Name", 'GENERAL');
        GenJournalLine2.SetRange("Journal Batch Name", 'STAFF');
        if GenJournalLine2.FindLast() then
            LineNo := GenJournalLine2."Line No." + 10000
        else
            LineNo := 10000;
        GenJnlTemplate := 'GENERAL';
        GenJnlBatchName := 'STAFF';
        if GenJournalBatch.Get(GenJnlTemplate, GenJnlBatchName) then;
        Clear(MonName);
        GenJournalLine.Init();
        GenJournalLine."Journal Template Name" := GenJnlTemplate;
        GenJournalLine."Journal Batch Name" := GenJnlBatchName;
        GenJournalLine."Line No." := LineNo;
        PostingDate := DT2DATE(StaffImprestPayment.ApprovedOn);
        if PostingDate = 0D then
            Error('Approved On Date must have a value');
        GetMonthName(Date2DMY(PostingDate, 2));
        Year := Date2DMY(PostingDate, 3);
        DocumentNo := NoSeries.GetNextNo(GenJournalBatch."No. Series");
        GenJournalLine.Validate("Posting Date", PostingDate);
        GenJournalLine.Validate("Document Type", GenJournalLine."Document Type"::Payment);
        GenJournalLine.Validate("Document No.", DocumentNo);
        GenJournalLine.Validate("Account Type", GenJournalLine."Account Type"::"G/L Account");
        GenJournalLine.Validate("Account No.", GeneralLedSetup."Staff intrest Debit");
        GenJournalLine.Validate(Amount, StaffImprestPayment.Approved_Amount); // Line-Level Amount
        GenJournalLine.Validate("Bal. Account Type", GenJournalLine."Bal. Account Type"::"G/L Account");
        GenJournalLine.Validate("Bal. Account No.", GeneralLedSetup."Staff intrest Credit");
        GenJournalLine.Validate("Location Code", StaffImprestPayment.BranchCode);// Fixed G/L Account for IBT
        GenJournalLine.IsGen := true;
        GenJournalLine.Validate("Integrated Mst", true);
        GenJournalLine.Insert();
        GenJournalLine.Validate("Shortcut Dimension 1 Code", StaffImprestPayment.BranchCode);
        GenJournalLine.Validate("Shortcut Dimension 2 Code", (MonName + '-' + Format(Year)));
        GenJournalLine.Validate("Emp Code", StaffImprestPayment.Emp_Code);
        GenJournalLine.Modify();

    end;

    procedure GetMonthName(IMonth: Integer)
    begin
        case IMonth of
            1:
                MonName := 'JAN';
            2:
                MonName := 'FEB';
            3:
                MonName := 'MAR';
            4:
                MonName := 'APR';
            5:
                MonName := 'MAY';
            6:
                MonName := 'JUN';
            7:
                MonName := 'AUG';
            8:
                MonName := 'AUG';
            9:
                MonName := 'SEP';
            10:
                MonName := 'OCT';
            11:
                MonName := 'NOV';
            12:
                MonName := 'DEC'
        end;
    end;

    ///Update API
    procedure CreateJsonData(masterType: Text; MasterID: Code[20]; PostingStatus: Text; Response: Text; AddInfo: Text): JsonObject
    var
        JsonObject: JsonObject;
    begin
        Clear(JsonObject);
        JsonObject.Add('masterType', masterType);
        JsonObject.Add('masterId', MasterID);
        JsonObject.Add('bcPostingStatus', PostingStatus);
        JsonObject.Add('bcPostingResponse', Response);
        JsonObject.Add('bcAdditionalPostingInfo', AddInfo);
        exit(JsonObject)
    end;

    // procedure CreateJsonData(masterType: Text; MasterID: Integer; PostingStatus: Text; Response: Text; AddInfo: Text): JsonObject
    // var
    //     JsonObject: JsonObject;
    // begin
    //     Clear(JsonObject);
    //     JsonObject.Add('masterType', masterType);
    //     JsonObject.Add('masterId', MasterID);
    //     JsonObject.Add('bcPostingStatus', PostingStatus);
    //     JsonObject.Add('bcPostingResponse', Response);
    //     JsonObject.Add('bcAdditionalPostingInfo', AddInfo);
    //     exit(JsonObject)
    // end;



    local procedure CallRestAPI(JsonArray: JsonArray)
    var
        StatusCode: Integer;
        IsSuccess: Text;
        ResStr: Text;
        ReqStr: Text;
        JsonObject: JsonObject;
        JsonToken: JsonToken;
        JsonValue: JsonValue;
        Error: Text;
        ResponseStatusCode: Integer;
        ResponseStatusMsg: Text;
        client: HttpClient;
        request: HttpRequestMessage;
        response: HttpResponseMessage;
        contentHeaders: HttpHeaders;
        content: HttpContent;
        StrApiAddress: Text;
        responseText: Text;
        Token: Text;
        GLSetup: Record "General Ledger Setup";
        JsonText: Text;
    begin
        GLSetup.Get();
        contentHeaders.Clear();
        content.Clear();
        Clear(request);
        client.Clear();

        JsonArray.WriteTo(JsonText);

        Message(JsonText);
        if JsonText <> '' then begin
            request.GetHeaders(contentHeaders);
            // request.SetRequestUri('http://uat.vilbc365vapi.varuna.net/api/ReverseIntegration/update-masters-bcpostinginfo');
            request.SetRequestUri('https://newuatvilbc365api.varuna.net/API/ReverseIntegration/update-masters-bcpostinginfo');
            request.Method := 'POST';
            request.Content.WriteFrom(JsonText);
            request.Content.GetHeaders(contentHeaders);
            If contentHeaders.Contains('Content-Type') then
                contentHeaders.Remove('Content-Type');
            contentHeaders.Add('Content-Type', 'application/json');
            contentHeaders.Add('token', GLSetup.Token);

            client.Send(request, response);

            if response.IsSuccessStatusCode then begin
                content := response.Content;
                content.ReadAs(responseText);
                Message(responseText);
            end;
        end;
    end;

    local procedure ReadJson(data: Text) result: JsonObject
    begin
        result.ReadFrom(data);
    end;

    procedure UpdateReverseAPIBatch()
    var
        GlledgerSetup: Record "General Ledger Setup";
        StgCust: Record Stg_VIL_Mst_Customer;
        Client: HttpClient;
        Request: HttpRequestMessage;
        Response: HttpResponseMessage;
        Content: HttpContent;
        JsonObject: JsonObject;
        JsonArray: JsonArray;
        Token: Text;
    begin
        GlledgerSetup.Get();
        Token := GlledgerSetup.Token;
    end;

    var
        success: Boolean;
        Window: Dialog;
        DocumentNo: Code[20];
        StaningTryCodeunit: Codeunit "Staning Table Data Process TRY";
        DimValue: Record "Dimension Value";
        ShiptoAddress: Record "Ship-to Address";
        GeneralMaster: Record "General Master";
        Irec_Vendor: Record Vendor;
        UserMaster: Record "User Master";
        DimValue_Veh: Record "Dimension Value";
        DimValue_Cluster: Record "Dimension Value";
        DimValue_SubCluster: Record "Dimension Value";
        DimValue_Division: Record "Dimension Value";
        CityMaster: Record "City Master";
        DriverMaster: Record "Driver Master";
        Customergroup: Record "Customer Group";
        ChargeMaster: Record "Charge Master";
        I_State: Record State;
        I_PostCode: Record "Post Code";
        SubCity: Record "Sub City";
        CountryRegion: Record "Country/Region";
        I_Location: Record Location;
        I_Customer: Record Customer;
        ConsignerConsignee: Record "Consigner Consignee Master";
        BranchMappingDivision: Record "Branch Mapping Division Master";
        Owner_Vendor: Record Vendor;
        MonName: Text;
        CustAddMapp: Record "Customer Address Mapping";
        Rec_EmpDivMap: Record "Employee Mapping Division";
        I_TdsconCode: Record "TDS Concessional Code";
        I_TdsSection: Record "Allowed Sections";
        Darwin_Dim: Record "Dimension Value";
        Rec_Employee: Record Employee;
        Rec_DarwinEmp: Record "Employee Master";
        SalaryGenJournal: Record "Gen. Journal Line";
        Rec_Vehiclemast: Record "Vehicle Master";
        Rec_ClusterMst: Record "Cluster Master";
        SkipStateValidation: Boolean;
        NoSeries: Codeunit "No. Series";
}