codeunit 50131 "Staning Data Process NewImp"
{
    trigger OnRun()
    begin
        //Functinno1 Zone
    end;

    //Error Handling With try function
    procedure ProcessDivisionTransaction()
    var
        Stg_VIL_Mst_DivisionMaster: Record Stg_VIL_Mst_DivisionMaster;
        DimvalueDivision: Record "Dimension Value";
    begin
        Stg_VIL_Mst_DivisionMaster.Reset();
        if Stg_VIL_Mst_DivisionMaster.FindSet() then
            repeat
                DimvalueDivision.Init();
                DimvalueDivision.Validate("Dimension Code", 'DIVISION');
                DimvalueDivision.Validate(Code, Stg_VIL_Mst_DivisionMaster.Code);
                DimvalueDivision.Validate(Name, Stg_VIL_Mst_DivisionMaster.Name);
                DimvalueDivision.Validate("Staging Code", Stg_VIL_Mst_DivisionMaster.DivisionId);
                if not DimvalueDivision.Insert() then
                    DimvalueDivision.Modify();
                Stg_VIL_Mst_DivisionMaster."Dim Created" := true;
                Stg_VIL_Mst_DivisionMaster.Modify();
            until Stg_VIL_Mst_DivisionMaster.Next() = 0;
    end;

    procedure ProcessZONETransaction()
    var
        Stg_VIL_Mst_Zone: Record Stg_VIL_Mst_Zone;
        DimvalueZone: Record "Dimension Value";
    begin
        Stg_VIL_Mst_Zone.Reset();
        if Stg_VIL_Mst_Zone.FindSet() then
            repeat
                DimvalueZone.Init();
                DimvalueZone.Validate("Dimension Code", 'ZONE');
                DimvalueZone.Validate(Code, Stg_VIL_Mst_Zone.ShortCode);
                DimvalueZone.Validate(Name, Stg_VIL_Mst_Zone."Zone Name");
                DimvalueZone.Validate("Staging Code", Stg_VIL_Mst_Zone.ZoneId);
                if not DimvalueZone.Insert() then
                    DimvalueZone.Modify();
                Stg_VIL_Mst_Zone."Dim Created" := true;
                Stg_VIL_Mst_Zone.Modify();
            until Stg_VIL_Mst_Zone.Next() = 0;
    end;

    procedure ProcessVehicleTransaction()
    var
        Stg_VIL_Mst_VehicleMaster: Record Stg_VIL_Mst_VehicleMaster;
        DimvalueVehicle: Record "Dimension Value";
    begin
        Stg_VIL_Mst_VehicleMaster.Reset();
        if Stg_VIL_Mst_VehicleMaster.FindSet() then
            repeat
                DimvalueVehicle.Init();
                DimvalueVehicle.Validate("Dimension Code", 'VEHICLE');
                DimvalueVehicle.Validate(Code, Stg_VIL_Mst_VehicleMaster.VEHNO);
                DimvalueVehicle.Validate(Name, Stg_VIL_Mst_VehicleMaster.VEHNO);
                DimvalueVehicle.Validate("Staging Code", Stg_VIL_Mst_VehicleMaster.Vehicle_Id);
                DimvalueVehicle.Validate(Blocked, Stg_VIL_Mst_VehicleMaster.ACTIVEFLAG);
                if not DimvalueVehicle.Insert() then
                    DimvalueVehicle.Modify();
                Stg_VIL_Mst_VehicleMaster."Dim Created" := true;
                Stg_VIL_Mst_VehicleMaster.Modify();
            until Stg_VIL_Mst_VehicleMaster.Next() = 0;
    end;

    Procedure CreateVehicleMaster()
    var
        VehMaster: Record "Vehicle Master";
        Stg_VIL_Mst_VehicleMaster: Record Stg_VIL_Mst_VehicleMaster;
    begin
        Stg_VIL_Mst_VehicleMaster.Reset();
        if Stg_VIL_Mst_VehicleMaster.FindSet() then
            repeat
                VehMaster.Init();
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
                if not VehMaster.Insert() then
                    VehMaster.Modify();
                Stg_VIL_Mst_VehicleMaster."Dim Created" := true;
                Stg_VIL_Mst_VehicleMaster.Modify();
            until Stg_VIL_Mst_VehicleMaster.Next() = 0;
    end;

    procedure ProcessClusterTransaction()
    var
        Sgt_VIl_Cluster_Mst: Record Sgt_VIl_Cluster_Mst;
        DimvalueCluster: Record "Dimension Value";
    begin
        Sgt_VIl_Cluster_Mst.Reset();
        if Sgt_VIl_Cluster_Mst.FindSet() then
            repeat
                DimvalueCluster.Init();
                DimvalueCluster.Validate("Dimension Code", 'CLUSTER');
                DimvalueCluster.Validate(Code, Format(Sgt_VIl_Cluster_Mst."Cluster ID"));
                DimvalueCluster.Validate(Name, Sgt_VIl_Cluster_Mst."Cluster Name");
                DimvalueCluster.Validate("Staging Code", Sgt_VIl_Cluster_Mst.ClusterID);
                DimvalueCluster.Validate(Blocked, Sgt_VIl_Cluster_Mst.IsActive);
                if not DimvalueCluster.Insert() then
                    DimvalueCluster.Modify();
                Sgt_VIl_Cluster_Mst."Dim Created" := true;
                Sgt_VIl_Cluster_Mst.Modify();
            until Sgt_VIl_Cluster_Mst.Next() = 0;
    end;

    procedure ProcessSubClusterTransaction()
    var
        Stg_Vil_SubCluster_Mst: Record Stg_Vil_SubCluster_Mst;
        DimvalueSubCluster: Record "Dimension Value";

    begin
        Stg_Vil_SubCluster_Mst.Reset();
        if Stg_Vil_SubCluster_Mst.FindSet() then
            repeat
                DimvalueSubCluster.Init();
                DimvalueSubCluster.Validate("Dimension Code", 'SUB CLUSTER');
                DimvalueSubCluster.Validate(Code, Format(Stg_Vil_SubCluster_Mst.SubCID));
                DimvalueSubCluster.Validate(Name, Stg_Vil_SubCluster_Mst.SubClusterName);
                DimvalueSubCluster.Validate("Staging Code", Stg_Vil_SubCluster_Mst.ClusterID);
                if not DimvalueSubCluster.Insert() then
                    DimvalueSubCluster.Modify();
                Stg_Vil_SubCluster_Mst."Dim Created" := true;
                Stg_Vil_SubCluster_Mst.Modify();
            until Stg_Vil_SubCluster_Mst.Next() = 0;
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
        Stg_CustomerAddressMaster: Record Stg_CustomerAddressMaster;
        ShiptoAdd: Record "Ship-to Address";
        Rec_customer: Record Customer;
        Rec_PostCode: Record "Post Code";
    begin
        Stg_CustomerAddressMaster.Reset();
        if Stg_CustomerAddressMaster.FindSet() then
            repeat
                ShiptoAdd.Init();
                ShiptoAdd.Validate(Code, Stg_CustomerAddressMaster."Address Id");
                ShiptoAdd.Validate("Cust Id", Stg_CustomerAddressMaster."Cust Id");
                Rec_customer.Reset();
                Rec_customer.SetRange("Customer ID", Stg_CustomerAddressMaster."Cust Id");
                if Rec_customer.FindFirst() then begin
                    ShiptoAdd.Validate("Customer No.", Rec_customer."No.");
                    ShiptoAdd.Validate(Name, Rec_customer.Name);
                end;
                ShiptoAdd.Validate(Address, CopyStr(Stg_CustomerAddressMaster.Address_line1, 1, 100));
                ShiptoAdd.Validate("Address 2", CopyStr(Stg_CustomerAddressMaster.Address_line2, 50));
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
                if not ShiptoAdd.Insert() then
                    ShiptoAdd.Modify();
                Stg_CustomerAddressMaster."Address Created" := true;
                Stg_CustomerAddressMaster.Modify();
            until Stg_CustomerAddressMaster.Next() = 0;
    end;

    procedure ProcessGeneralmMster()
    var
        Stg_VIL_General_Master1: Record Stg_VIL_General_Master;
        Rec_GenMaster: Record "General Master";
        Stg_VIL_General_Master: Record Stg_VIL_General_Master;
    begin
        Stg_VIL_General_Master.Reset();
        if Stg_VIL_General_Master.FindSet() then
            repeat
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
                if Not Rec_GenMaster.Insert() then
                    Rec_GenMaster.Modify();
                Stg_VIL_General_Master."Gen Created" := true;
                Stg_VIL_General_Master.Modify();
            until Stg_VIL_General_Master.Next() = 0;
    end;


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
        Stg_VIL_Mst_VendorMaster: Record Stg_VIL_Mst_VendorMaster;
        Rec_subcity: Record Stg_VIL_Mst_SubCity;
        Stg_VIL_Pincode_Mst: Record Stg_VIL_Pincode_Mst;
        Stg_VIL_Mst_Gen: Record Stg_VIL_General_Master;
        Stg_VIL_Mst_Users: Record Stg_VIL_Mst_Users;
        Rec_State: Record State;
        Rec_Vendor: Record Vendor;
    begin
        Stg_VIL_Mst_VendorMaster.Reset();
        if Stg_VIL_Mst_VendorMaster.FindSet() then
            repeat
                Rec_Vendor.Init();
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
                Rec_Vendor.Validate("Vendor Posting Group", 'DOMESTIC');
                Rec_Vendor.Validate("Gen. Bus. Posting Group", 'DOMESTIC');
                if not Rec_Vendor.Insert() then
                    Rec_Vendor.Modify();
                Stg_VIL_Mst_VendorMaster."Vendor Created" := true;
                Stg_VIL_Mst_VendorMaster.Modify();
            until Stg_VIL_Mst_VendorMaster.Next() = 0;
    end;

    procedure ProcessUserTransaction()
    var
        Rec_usermst: Record "User Master";
        Stg_VIL_Mst_Users: Record Stg_VIL_Mst_Users;
    begin
        Stg_VIL_Mst_Users.Reset();
        if Stg_VIL_Mst_Users.FindSet() then
            repeat
                Rec_usermst.Init();
                Rec_usermst.Validate(Id, Stg_VIL_Mst_Users.Id);
                Rec_usermst.Validate("User Id", Stg_VIL_Mst_Users."User Id");
                Rec_usermst.Validate(Name, Stg_VIL_Mst_Users.Name);
                //Rec_usermst.Validate("Branch Id", Stg_VIL_Mst_Users."Branch Id");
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
                if not Rec_usermst.Insert() then
                    Rec_usermst.Modify();
                Stg_VIL_Mst_Users."User Created" := true;
                Stg_VIL_Mst_Users.Modify();
            until Stg_VIL_Mst_Users.Next() = 0;
    end;

    procedure ProcessCityTransaction()
    var
        Stg_VIL_Mst_City: Record Stg_VIL_Mst_City;
        Rec_CityMst: Record "City Master";
    begin
        Stg_VIL_Mst_City.Reset();
        if Stg_VIL_Mst_City.FindSet() then
            repeat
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
            until Stg_VIL_Mst_City.Next() = 0;
    end;

    procedure ProcessDriverTransaction()
    var
        Stg_VIL_Mst_DriverMaster: Record Stg_VIL_Mst_DriverMaster;
        Rec_DriverMaster: Record "Driver Master";
    begin
        Stg_VIL_Mst_DriverMaster.Reset();
        if Stg_VIL_Mst_DriverMaster.FindSet() then
            repeat
                Rec_DriverMaster.Init();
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
                if not Rec_DriverMaster.Insert() then
                    Rec_DriverMaster.Modify();
                Stg_VIL_Mst_DriverMaster."Driver Created" := true;
                Stg_VIL_Mst_DriverMaster.Modify();
            until Stg_VIL_Mst_DriverMaster.Next() = 0;
    end;

    procedure ProcessCustomerGroupTransaction()
    var
        Stg_VIL_CustomerPostingGrp: Record Stg_VIL_Mst_Customer_Group;
        Rec_CustomerGroup: Record "Customer Group";
    begin
        Stg_VIL_CustomerPostingGrp.Reset();
        if Stg_VIL_CustomerPostingGrp.FindSet() then
            repeat
                Rec_CustomerGroup.Init();
                Rec_CustomerGroup.Validate("Group ID", Stg_VIL_CustomerPostingGrp."Group ID");
                Rec_CustomerGroup.Validate("Group Code", Stg_VIL_CustomerPostingGrp."Group Code");
                Rec_CustomerGroup.Validate("Group Name", Stg_VIL_CustomerPostingGrp."Group Name");
                Rec_CustomerGroup.Validate(Active, Stg_VIL_CustomerPostingGrp.Active);
                Rec_CustomerGroup.Validate("User ID", Stg_VIL_CustomerPostingGrp."User ID");
                Rec_CustomerGroup.Validate("Is Main Group", Stg_VIL_CustomerPostingGrp."Is Main Group");
                Rec_CustomerGroup.Validate("Main Grp Code", Stg_VIL_CustomerPostingGrp."Main Grp Code");
                Rec_CustomerGroup.Validate("Date & Time", Stg_VIL_CustomerPostingGrp."Date & Time");
                if not Rec_CustomerGroup.Insert() then
                    Rec_CustomerGroup.Modify();
                Stg_VIL_CustomerPostingGrp."Custgroup Created" := true;
                Stg_VIL_CustomerPostingGrp.Modify();
            until Stg_VIL_CustomerPostingGrp.Next() = 0;
    end;


    procedure ProcessChargeTransaction()
    var
        Stg_VIL_Mst_Charge: Record Stg_VIL_Mst_Charge;
        Rec_ChargeMaster: Record "Charge Master";
    begin
        Stg_VIL_Mst_Charge.Reset();
        if Stg_VIL_Mst_Charge.FindSet() then
            repeat
                Rec_ChargeMaster.Init();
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
                if not Rec_ChargeMaster.Insert() then
                    Rec_ChargeMaster.Modify();
                Stg_VIL_Mst_Charge."Charge Created" := true;
                Stg_VIL_Mst_Charge.Modify();
            until Stg_VIL_Mst_Charge.Next() = 0;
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
        Stg_VIL_Mst_State: Record "Stg_VIL_Mst_State";
        Rec_State: Record State;
    begin
        Stg_VIL_Mst_State.Reset();
        if Stg_VIL_Mst_State.FindSet() then
            repeat
                Rec_State.Init();
                Rec_State.Validate(Code, Stg_VIL_Mst_State."State Code");
                Rec_State.Validate("State Code (GST Reg. No.)", Stg_VIL_Mst_State."State Code");
                Rec_State.Validate(Description, Stg_VIL_Mst_State."State Name");
                Rec_State.Validate(StateId, Stg_VIL_Mst_State.StateId);
                Rec_State.Validate("Country Id", Stg_VIL_Mst_State."Country Id");
                Rec_State.Validate("Country Id", Stg_VIL_Mst_State."Country Id");
                Rec_State.Validate(Gstin, Stg_VIL_Mst_State.Gstin);
                Rec_State.Validate(CreatedOn, Stg_VIL_Mst_State.CreatedOn);
                if not Rec_State.Insert() then
                    Rec_State.Modify();
                Stg_VIL_Mst_State."State Created" := true;
                Stg_VIL_Mst_State.Modify();
            until Stg_VIL_Mst_State.Next() = 0;
    end;

    procedure ProcessPinTransaction()
    var
        Stg_VIL_Pincode_Mst1: Record Stg_VIL_Pincode_Mst;
        Rec_PostCode: Record "Post Code";
        Stg_VIL_Pincode_Mst: Record Stg_VIL_Pincode_Mst;
    begin
        Stg_VIL_Pincode_Mst.Reset();
        if Stg_VIL_Pincode_Mst.FindSet() then
            repeat
                Rec_PostCode.Init();
                Rec_PostCode.Validate(Code, Stg_VIL_Pincode_Mst.Pincode);
                Rec_PostCode.Validate(City, Stg_VIL_Pincode_Mst.Districtname);
                Rec_PostCode.Validate(StateId, Stg_VIL_Pincode_Mst.StateId);
                Rec_PostCode.Validate("State Name", Stg_VIL_Pincode_Mst."State Name");
                Rec_PostCode.Validate(Pinid, Stg_VIL_Pincode_Mst.Pinid);
                if not Rec_PostCode.Insert() then
                    Rec_PostCode.Modify();
                Stg_VIL_Pincode_Mst."Postcode Created" := true;
                Stg_VIL_Pincode_Mst.Modify();
            until Stg_VIL_Pincode_Mst.Next() = 0;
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
        Rec_SubCity: Record "Sub City";
        Stg_VIL_Mst_SubCity: Record Stg_VIL_Mst_SubCity;
    begin
        Stg_VIL_Mst_SubCity.Reset();
        if Stg_VIL_Mst_SubCity.FindSet() then
            repeat
                Rec_SubCity.Init();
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
              
                if not Rec_SubCity.Insert() then
                    Rec_SubCity.Modify();
                Stg_VIL_Mst_SubCity."SubCity Created" := true;
                Stg_VIL_Mst_SubCity.Modify();
            until Stg_VIL_Mst_SubCity.Next() = 0;
    end;

    procedure ProcessCountryTransaction()
    var
        Stg_VIL_Mst_Country: Record "Stg_VIL_Mst_Country";
        Rec_CountryRegion: Record "Country/Region";
    begin
        Stg_VIL_Mst_Country.Reset();
        if Stg_VIL_Mst_Country.FindSet() then
            repeat
                Rec_CountryRegion.Init();
                Rec_CountryRegion.Validate(Code, Stg_VIL_Mst_Country."Country Code");
                Rec_CountryRegion.Validate(Name, Stg_VIL_Mst_Country."Country Name");
                Rec_CountryRegion.Validate("Country Id", Stg_VIL_Mst_Country."Country Id");
                if not Rec_CountryRegion.Insert() then
                    Rec_CountryRegion.Modify();
                Stg_VIL_Mst_Country."Country Created" := true;
                Stg_VIL_Mst_Country.Modify();
            until Stg_VIL_Mst_Country.Next() = 0;
    end;

    procedure ProcessBranchTransaction()
    var
        Stg_VIL_Mst_Branch1: Record Stg_VIL_Mst_Branch;
        Rec_Location: Record Location;
        Stg_VIL_Mst_Branch: Record Stg_VIL_Mst_Branch;
        Stg_VIL_Mst_SubCity: Record Stg_VIL_Mst_SubCity;
        SubCityPostCode: Code[20];
    begin
        Stg_VIL_Mst_Branch.Reset();
        if Stg_VIL_Mst_Branch.FindSet() then
            repeat
                Rec_Location.Init();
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
                if not Rec_Location.Insert() then
                    Rec_Location.Modify();
                Stg_VIL_Mst_Branch."Loc Created" := true;
                Stg_VIL_Mst_Branch.Modify();
            until Stg_VIL_Mst_Branch.Next() = 0;
    end;

    procedure ProcessCustomerTransaction(Stg_VilCustomer: Record Stg_VIL_Mst_Customer)
    var
        Rec_Customer: Record Customer;
        Rec_subcity: Record Stg_VIL_Mst_SubCity;
        Stg_VIL_Pincode_Mst: Record Stg_VIL_Pincode_Mst;
        Stg_VIL_Mst_Gen: Record Stg_VIL_General_Master;
        Stg_VIL_Mst_Users: Record Stg_VIL_Mst_Users;
        Stg_VIL_Mst_Customer_Group: Record Stg_VIL_Mst_Customer_Group;
        Rec_PostCode: Record "Post Code";
        Rec_custGroup: Record "Customer Group";
        GetCustID: Integer;
    begin
        Stg_VilCustomer.Reset();
        if Stg_VilCustomer.FindSet() then
            repeat
                Rec_Customer.Init();
                Rec_Customer.Validate("No.", Stg_VilCustomer."Customer No.");
                Rec_Customer.Validate(Name, Stg_VilCustomer."Customer Name");
                Rec_Customer.Validate("Customer ID", Stg_VilCustomer."Customer ID");
                //Rec_Customer.Validate("Customer Group ID", Stg_VilCustomer."Customer Group ID");
                Rec_Customer.Validate("No.", Stg_VilCustomer."Customer No.");
                Rec_Customer.Validate("Customer Category", Stg_VilCustomer."Customer Category");
                Rec_Customer.Validate("Employee Id", Stg_VilCustomer."Updated By");
                Rec_Customer.Validate("Updated Date And Time", Stg_VilCustomer."Updated Date And Time");
                Rec_Customer."E-Mail" := CopyStr(Stg_VilCustomer."E-mail ID", 1, 80);
                // Rec_Customer.Validate(Bolcked, Stg_VilCustomer.Bolcked);
                Rec_Customer.Validate(Address, CopyStr(Stg_VilCustomer.Address, 1, 100));
                Rec_Customer.Validate("Address 2", CopyStr(Stg_VilCustomer."Address 1", 1, 50));
                Rec_Customer.Validate("Address 3", Stg_VilCustomer."Address 2");
                Rec_Customer.Validate("City ID", Stg_VilCustomer.City);
                Rec_Customer.Validate(Industry, Stg_VilCustomer.Industry);
                Rec_Customer.Validate("Customer Type", Stg_VilCustomer."Customer Type");
                Rec_Customer.Validate("Customer Category Type", Stg_VilCustomer."Customer Category Type");
                Rec_Customer.Validate("P.A.N. No.", Stg_VilCustomer."PAN No.");
                Rec_Customer.Validate("Entred By", Stg_VilCustomer."Entred By");
                Rec_Customer.Validate("Gen. Bus. Posting Group", 'DOMESTIC');
                Rec_Customer.Validate("Customer Posting Group", 'CDA0001');
                //Update City 
                Rec_subcity.Reset();
                Rec_subcity.SetRange(SubCityID, Stg_VilCustomer.City);
                if Rec_subcity.FindFirst() then begin
                    Rec_Customer.Validate("State Code", Rec_subcity."State Code");
                end;//Rs270125

                Rec_Customer.Validate("GST Registration No.", Stg_VilCustomer."GSTN No.");                                                           //Update Post Code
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
                Rec_custGroup.Reset();
                // Evaluate(GetCustID, Rec_Customer."Customer Group ID");
                Rec_custGroup.Reset();
                Rec_custGroup.SetRange("Group ID", Stg_VilCustomer."Customer Group ID");
                Rec_Customer.Validate("Customer Group ID", Rec_custGroup."Group ID");
                if not Rec_Customer.Insert() then
                    Rec_Customer.Modify();
                Stg_VilCustomer."Cust. Created" := true;
                Stg_VilCustomer.Modify();
            until Stg_VilCustomer.Next() = 0;
    end;

    procedure ProcessConsigneeTransaction()
    var
        Stg_VIL_Mst_Cngr_Cnge: Record Stg_VIL_Mst_Cngr_Cnge;
        Rec_CngrCnge: Record "Consigner Consignee Master";
    begin
        Stg_VIL_Mst_Cngr_Cnge.Reset();
        if Stg_VIL_Mst_Cngr_Cnge.FindSet() then
            repeat
                Rec_CngrCnge.Init();
                Rec_CngrCnge.Validate(ConsiConseId, Stg_VIL_Mst_Cngr_Cnge.ConsiConseId);
                Rec_CngrCnge.Validate(Name, Stg_VIL_Mst_Cngr_Cnge.Name);
                Rec_CngrCnge.Validate("Address Id", Stg_VIL_Mst_Cngr_Cnge."Address Id");
                Rec_CngrCnge.Validate(isActive, Stg_VIL_Mst_Cngr_Cnge.isActive);
                Rec_CngrCnge.Validate("Updated By", Stg_VIL_Mst_Cngr_Cnge."Updated By");
                Rec_CngrCnge.Validate("Updated On", Stg_VIL_Mst_Cngr_Cnge."Updated On");
                Rec_CngrCnge.Validate(CreatedBy, Stg_VIL_Mst_Cngr_Cnge.CreatedBy);
                Rec_CngrCnge.Validate(CreatedOn, Stg_VIL_Mst_Cngr_Cnge.CreatedOn);
                if not Rec_CngrCnge.Insert() then
                    Rec_CngrCnge.Modify();
                Stg_VIL_Mst_Cngr_Cnge."Cngr Created" := true;
                Stg_VIL_Mst_Cngr_Cnge.Modify();
            until Stg_VIL_Mst_Cngr_Cnge.Next() = 0;
    end;




    procedure ProcessBranchMappingTransaction()
    var
        Stg_BranchMappingDivision1: Record Stg_BranchMappingDivision;
        Rec_BranchMappingDivision: Record "Branch Mapping Division Master";
        Stg_BranchMappingDivision: Record Stg_BranchMappingDivision;
        rec_Loc: Record Location;
        Dimval: Record "Dimension Value";
        GetLocID: Integer;
        getCompId: Integer;
    begin
        Rec_BranchMappingDivision.Reset();
        if Rec_BranchMappingDivision.FindSet() then
            repeat
                Rec_BranchMappingDivision.Init();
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
                if not Rec_BranchMappingDivision.Insert() then
                    Rec_BranchMappingDivision.Modify();
                Stg_BranchMappingDivision."Branch Created" := true;
                Stg_BranchMappingDivision.Modify();
            until Stg_BranchMappingDivision.Next() = 0;
    end;

    procedure ProcessMarketVehicleOwner()
    var
        Sgt_VIL_Mst_MarketVehicleOwner1: Record Sgt_VIL_Mst_MarketVehicleOwner;
    begin
        Sgt_VIL_Mst_MarketVehicleOwner1.Reset();
        Sgt_VIL_Mst_MarketVehicleOwner1.SetRange(Error, false);
        Sgt_VIL_Mst_MarketVehicleOwner1.SetRange("Vendor Created", false);
        Sgt_VIL_Mst_MarketVehicleOwner1.SetRange("Vendor No.", '');
        if Sgt_VIL_Mst_MarketVehicleOwner1.FindSet() then
            repeat
                ClearLastError();
                Owner_Vendor.Init();
                success := CreateMarketVehOwner(Owner_Vendor, Sgt_VIL_Mst_MarketVehicleOwner1);
                if not success then begin
                    Sgt_VIL_Mst_MarketVehicleOwner1.Error := true;
                    Sgt_VIL_Mst_MarketVehicleOwner1."Error Message" := GetLastErrorText(); // Capturing the actual error
                    Sgt_VIL_Mst_MarketVehicleOwner1."Vendor Created" := false;
                    Sgt_VIL_Mst_MarketVehicleOwner1."Vendor No." := '';
                    Sgt_VIL_Mst_MarketVehicleOwner1.Modify();
                end else begin
                    if not Owner_Vendor.Insert(true) then
                        Owner_Vendor.Modify();
                    Sgt_VIL_Mst_MarketVehicleOwner1.Error := false;
                    Sgt_VIL_Mst_MarketVehicleOwner1."Error Message" := '';
                    Sgt_VIL_Mst_MarketVehicleOwner1."Vendor Created" := true;
                    Sgt_VIL_Mst_MarketVehicleOwner1."Vendor No." := Owner_Vendor."No.";
                    Sgt_VIL_Mst_MarketVehicleOwner1.Modify();
                end;
            until Sgt_VIL_Mst_MarketVehicleOwner1.Next() = 0;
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
        Rec_Vendor.Validate("Vendor Posting Group", 'DOMESTIC');
        Rec_Vendor.Validate("Gen. Bus. Posting Group", 'DOMESTIC');
        Rec_vendor.Validate("GST Vendor Type", Rec_vendor."GST Vendor Type"::Unregistered);
    end;

    procedure ProcessCustAddMapTransaction()
    var
        Stg_Vil_mst_Cust_Add_Mapping: Record Stg_Vil_mst_Cust_Add_Mapping;
        ShiptoAdd: Record "Ship-to Address";
        Custmast: Record Customer;
        CngerCnge: Record "Consigner Consignee Master";
        Rec_CustAddMapp: Record "Customer Address Mapping";
    begin
        Stg_Vil_mst_Cust_Add_Mapping.Reset();
        if Stg_Vil_mst_Cust_Add_Mapping.FindSet() then
            repeat
                Rec_CustAddMapp.Init();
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
                if not Rec_CustAddMapp.Insert() then
                    Rec_CustAddMapp.Modify();
                Stg_Vil_mst_Cust_Add_Mapping."Address Created" := true;
                Stg_Vil_mst_Cust_Add_Mapping.Modify();
            until Stg_Vil_mst_Cust_Add_Mapping.Next() = 0;
    end;

    procedure ProcessEmployeeMapDivisionTransaction()
    var
        Stg_EmployeeMapping_Division: Record Stg_EmployeeMapping_Division;
        EmpDivMapp: Record "Employee Mapping Division";
        rec_usermaster: Record "User Master";
        Dimval: Record "Dimension Value";
        GetLocID: Integer;
        getCompId: Integer;
    begin
        Stg_EmployeeMapping_Division.Reset();
        if Stg_EmployeeMapping_Division.FindSet() then
            repeat
                EmpDivMapp.Init();
                EmpDivMapp.Validate("SR No.", Stg_EmployeeMapping_Division."SR No.");
                EmpDivMapp.Validate("Active Flag", Stg_EmployeeMapping_Division."Active Flag");
                EmpDivMapp.Validate(CreatedOn, Stg_EmployeeMapping_Division.CreatedOn);

                rec_usermaster.Reset();
                rec_usermaster.SetRange("User Id", Stg_EmployeeMapping_Division."Emp Id");
                if not rec_usermaster.FindFirst() then begin
                    Error('User Id not exist');
                end else
                    EmpDivMapp.Validate("Emp Id", Stg_EmployeeMapping_Division."Emp Id");

                rec_usermaster.Reset();
                rec_usermaster.SetRange("User Id", Stg_EmployeeMapping_Division.CreatedBy);
                if not rec_usermaster.FindFirst() then begin
                    Error('User Id not exist');
                end else
                    EmpDivMapp.Validate(CreatedBy, Stg_EmployeeMapping_Division.CreatedBy);

                Dimval.Reset();
                Dimval.SetRange("Dimension Code", 'DIVISION');
                Evaluate(getCompId, Stg_EmployeeMapping_Division."Company Id");
                Dimval.SetRange("Staging Code", getCompId);
                if Not Dimval.FindFirst() then begin
                    Error('Comp Id not Exist')
                end else begin
                    EmpDivMapp.Validate("Company Id", Format(Dimval."Staging Code"));
                end;

                Dimval.Reset();
                Dimval.SetRange("Dimension Code", 'DIVISION');
                Evaluate(GetLocID, Stg_EmployeeMapping_Division."Default Company Id");
                Dimval.SetRange("Staging Code", GetLocID);
                if Not Dimval.FindFirst() then begin
                    Error('Comp Id not Exist')
                end else begin
                    EmpDivMapp.Validate("Default Company Id", Format(Dimval."Staging Code"));
                end;
                if not EmpDivMapp.Insert() then
                    EmpDivMapp.Modify();
                Stg_EmployeeMapping_Division."Emp Created" := true;
                Stg_EmployeeMapping_Division.Modify();
            until Stg_EmployeeMapping_Division.Next() = 0;
    end;

    procedure ProcessTDSRatediffTransaction()
    var
        Stg_VIL_Tds_RateDiffMaster1: Record Stg_VIL_Tds_RateDiffMaster;
        VendorNo: Code[20];
    begin

        Stg_VIL_Tds_RateDiffMaster1.Reset();
        Stg_VIL_Tds_RateDiffMaster1.SetRange(Error, false);
        Stg_VIL_Tds_RateDiffMaster1.SetRange("TDS Created", false);
        Stg_VIL_Tds_RateDiffMaster1.SetRange("TDS No.", '');
        if Stg_VIL_Tds_RateDiffMaster1.FindSet() then
            repeat
                ClearLastError();
                I_TdsconCode.Init();
                success := CreateTdsRateDiff(I_TdsconCode, Stg_VIL_Tds_RateDiffMaster1);
                if not success then begin
                    Stg_VIL_Tds_RateDiffMaster1.Error := true;
                    Stg_VIL_Tds_RateDiffMaster1."Error Message" := GetLastErrorText(); // Capturing the actual error
                    Stg_VIL_Tds_RateDiffMaster1."TDS Created" := false;
                    Stg_VIL_Tds_RateDiffMaster1."TDS No." := '';
                    Stg_VIL_Tds_RateDiffMaster1.Modify();
                end else begin
                    if not I_TdsconCode.Insert(true) then
                        I_TdsconCode.Modify();

                    Stg_VIL_Tds_RateDiffMaster1.Error := false;
                    Stg_VIL_Tds_RateDiffMaster1."Error Message" := '';
                    Stg_VIL_Tds_RateDiffMaster1."TDS Created" := true;
                    Stg_VIL_Tds_RateDiffMaster1."TDS No." := I_TdsconCode."PAN No";
                    Stg_VIL_Tds_RateDiffMaster1.Modify();
                end;
            until Stg_VIL_Tds_RateDiffMaster1.Next() = 0;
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
    begin
        Stg_Vil_EmployeeDetails1.Reset();
        Stg_Vil_EmployeeDetails1.SetRange(Error, false);
        Stg_Vil_EmployeeDetails1.SetRange("Emp Created", false);
        Stg_Vil_EmployeeDetails1.SetRange("Emp No.", '');
        if Stg_Vil_EmployeeDetails1.FindSet() then
            repeat
                ClearLastError();
                Darwin_Dim.Init();
                success := CreateDarwinDim(Darwin_Dim, Stg_Vil_EmployeeDetails1);
                if not success then begin
                    Stg_Vil_EmployeeDetails1.Error := true;
                    Stg_Vil_EmployeeDetails1."Error Message Dim" := GetLastErrorText(); // Capturing the actual error
                    Stg_Vil_EmployeeDetails1."Emp Created" := false;
                    Stg_Vil_EmployeeDetails1."Emp No." := '';
                    Stg_Vil_EmployeeDetails1.Modify();
                end else
                    if not Darwin_Dim.Insert(true) then
                        Darwin_Dim.Modify();
                Stg_Vil_EmployeeDetails1.Error := false;
                Stg_Vil_EmployeeDetails1."Error Message Dim" := '';
                Stg_Vil_EmployeeDetails1."Error Message Emp" := '';
                Stg_Vil_EmployeeDetails1."Error Message Darwin" := '';
                Stg_Vil_EmployeeDetails1."Emp Created" := true;
                Stg_Vil_EmployeeDetails1.Modify();
            until Stg_Vil_EmployeeDetails1.Next() = 0;
    end;

    procedure ProcessDarwinEmp1()
    var
        Stg_Vil_EmployeeDetails1: Record Stg_Vil_EmployeeDetails;
    begin
        Stg_Vil_EmployeeDetails1.Reset();
        Stg_Vil_EmployeeDetails1.SetRange(Error, false);
        //  Stg_Vil_EmployeeDetails1.SetRange("Emp Created", false);
        Stg_Vil_EmployeeDetails1.SetRange("Emp No.", '');
        if Stg_Vil_EmployeeDetails1.FindSet() then
            repeat
                ClearLastError();
                Rec_Employee.Init();
                success := CreateDarwinEmp(Rec_Employee, Stg_Vil_EmployeeDetails1);
                if not success then begin
                    Stg_Vil_EmployeeDetails1.Error := true;
                    Stg_Vil_EmployeeDetails1."Error Message Emp" := GetLastErrorText(); // Capturing the actual error
                    Stg_Vil_EmployeeDetails1."Emp Created" := false;
                    Stg_Vil_EmployeeDetails1."Emp No." := '';
                    Stg_Vil_EmployeeDetails1.Modify();
                end else
                    if not Rec_Employee.Insert(true) then
                        Stg_Vil_EmployeeDetails1.Error := false;
                Stg_Vil_EmployeeDetails1."Error Message Dim" := '';
                Stg_Vil_EmployeeDetails1."Error Message Emp" := '';
                Stg_Vil_EmployeeDetails1."Error Message Darwin" := '';
                Stg_Vil_EmployeeDetails1."Emp Created" := true;
                Stg_Vil_EmployeeDetails1.Modify();
            until Stg_Vil_EmployeeDetails1.Next() = 0;
    end;

    procedure ProcessDarwinEmp2()
    var
        Stg_Vil_EmployeeDetails1: Record Stg_Vil_EmployeeDetails;
    begin
        Stg_Vil_EmployeeDetails1.Reset();
        Stg_Vil_EmployeeDetails1.SetRange(Error, false);
        //Stg_Vil_EmployeeDetails1.SetRange("Emp Created", false);
        Stg_Vil_EmployeeDetails1.SetRange("Emp No.", '');
        if Stg_Vil_EmployeeDetails1.FindSet() then
            repeat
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
                end else
                    if not Rec_DarwinEmp.Insert(true) then
                        Rec_DarwinEmp.Modify();
                Stg_Vil_EmployeeDetails1.Error := false;
                Stg_Vil_EmployeeDetails1."Error Message Dim" := '';
                Stg_Vil_EmployeeDetails1."Error Message Emp" := '';
                Stg_Vil_EmployeeDetails1."Error Message Darwin" := '';
                Stg_Vil_EmployeeDetails1."Emp Created" := true;
                Stg_Vil_EmployeeDetails1.Modify();
            until Stg_Vil_EmployeeDetails1.Next() = 0;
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
        // Rec_Emp.Validate(srno1, Stg_Vil_EmployeeDetailsEmp.srno1);// AB 070925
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
        // Rec_Emp.Validate("pms_active_goal_plan", Stg_Vil_EmployeeDetailsEmp.pms_active_goal_plan);// AB 040725
        Rec_Emp.Validate("notice_period_start_date", Stg_Vil_EmployeeDetailsEmp.notice_period_start_date);
        Rec_Emp.Validate("pending_employees", Stg_Vil_EmployeeDetailsEmp.pending_employees);
        Rec_Emp.Validate("performance_designation_department", Stg_Vil_EmployeeDetailsEmp.performance_designation_department);
        Rec_Emp.Validate("performance_manager", Stg_Vil_EmployeeDetailsEmp.performance_manager);
        // Rec_Emp.Validate("probation_period", Stg_Vil_EmployeeDetailsEmp.probation_period); // AB 040725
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
        // Rec_Emp.Validate("concern_raised_by_employee", Stg_Vil_EmployeeDetailsEmp.concern_raised_by_employee); // AB 040725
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
        // Rec_Emp.Validate("office_mobile_access", Stg_Vil_EmployeeDetailsEmp.office_mobile_access);// AB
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

    var
        success: Boolean;
        Window: Dialog;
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
        CustAddMapp: Record "Customer Address Mapping";
        Rec_EmpDivMap: Record "Employee Mapping Division";
        I_TdsconCode: Record "TDS Concessional Code";
        I_TdsSection: Record "Allowed Sections";
        Darwin_Dim: Record "Dimension Value";
        Rec_Employee: Record Employee;
        Rec_DarwinEmp: Record "Employee Master";
        SalaryGenJournal: Record "Gen. Journal Line";
        Rec_Vehiclemast: Record "Vehicle Master";
}