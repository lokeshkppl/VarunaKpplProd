codeunit 50130 "Staning Data Process Rework"
{

    trigger OnRun()
    begin

    end;

    procedure Stg_VIL_CustomerPostingGroupUpdate()
    var
        Stg_VIL_CustomerPostingGrp: Record Stg_VIL_Mst_Customer_Group;
        Rec_CustomerGroup: Record "Customer Group";
    begin
        Stg_VIL_CustomerPostingGrp.Reset();
        // Stg_VIL_CustomerPostingGrp.SetRange(Updated, true);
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
                    Rec_CustomerGroup.Modify(true);
                Stg_VIL_CustomerPostingGrp.Processed := true;
                Stg_VIL_CustomerPostingGrp.Modify();
            until Stg_VIL_CustomerPostingGrp.Next() = 0;
    end;

    procedure Stg_VIL_General_MasterUpdate()
    var
        Stg_VIL_GeneralMaster: Record Stg_VIL_General_Master;
        Rec_GeneralMaster: Record "General Master";
    begin
        Stg_VIL_GeneralMaster.Reset();
        Stg_VIL_GeneralMaster.SetRange(Updated, true);
        if Stg_VIL_GeneralMaster.FindSet() then
            repeat
                Rec_GeneralMaster.Init();
                Rec_GeneralMaster.Validate("Gen ID", Stg_VIL_GeneralMaster."Gen ID");
                Rec_GeneralMaster.Validate("Code ID", Stg_VIL_GeneralMaster."Code ID");
                Rec_GeneralMaster.Validate("Code Type", Stg_VIL_GeneralMaster."Code Type");
                Rec_GeneralMaster.Validate("Code Description", Stg_VIL_GeneralMaster."Code Description");
                Rec_GeneralMaster.Validate("Status Code", Stg_VIL_GeneralMaster."Status Code");
                Rec_GeneralMaster.Validate("Entry By", Stg_VIL_GeneralMaster."Entry By");
                Rec_GeneralMaster.Validate("Date And Time", Stg_VIL_GeneralMaster."Date And Time");
                Rec_GeneralMaster.Validate(LastUpdatedBy, Stg_VIL_GeneralMaster.LastUpdatedBy);
                Rec_GeneralMaster.Validate(LastUpdatedDate, Stg_VIL_GeneralMaster.LastUpdatedDate);
                Rec_GeneralMaster.Validate(CodeAccess, Stg_VIL_GeneralMaster.CodeAccess);
                if not Rec_GeneralMaster.Insert() then
                    Rec_GeneralMaster.Modify();
                Stg_VIL_GeneralMaster.Updated := false;
                Stg_VIL_GeneralMaster.Modify(true);
            until Stg_VIL_GeneralMaster.Next() = 0;
    end;

    procedure Stg_VIL_Mst_SubCityUpdate()
    var
        Stg_VIL_SubCity: Record Stg_VIL_Mst_SubCity;
        Rec_SubCity: Record "Sub City";
    begin
        Stg_VIL_SubCity.Reset();
        // Stg_VIL_SubCity.SetRange(Updated, true);
        if Stg_VIL_SubCity.FindSet() then
            repeat
                Rec_SubCity.Init();
                Rec_SubCity.Validate(SubCityID, Stg_VIL_SubCity.SubCityID);
                Rec_SubCity.Validate("City ID", Stg_VIL_SubCity."City ID");
                Rec_SubCity.Validate("City Name", Stg_VIL_SubCity."City ID");
                Rec_SubCity.Validate("State Code", Stg_VIL_SubCity."State Code");
                //Rec_SubCity.Validate(Branch, Stg_VIL_SubCity.Branch);
                Rec_SubCity.Validate("Post Code", Stg_VIL_SubCity."Post Code");
                Rec_SubCity.Validate(CreatedBy, Stg_VIL_SubCity.CreatedBy);
                Rec_SubCity.Validate("Date And Time", Stg_VIL_SubCity."Date And Time");
                // Rec_SubCity.Validate(Region, Stg_VIL_SubCity.Region);
                //Rec_SubCity.Validate("Cluster ID", Stg_VIL_SubCity."Cluster ID");
                Rec_SubCity.Validate("Fleet City ID", Stg_VIL_SubCity."Fleet City ID");
                Rec_SubCity.Validate("Updated By", Stg_VIL_SubCity."Updated By");
                Rec_SubCity.Validate("Updated On", Stg_VIL_SubCity."Updated On");
                Rec_SubCity.Validate(CreatedOn, Stg_VIL_SubCity.CreatedOn);
                Rec_SubCity.Validate(Updated, Stg_VIL_SubCity.Updated);
                if not Rec_SubCity.Insert() then
                    Stg_VIL_SubCity.Updated := false;
                Stg_VIL_SubCity.Modify(true)
            until Stg_VIL_SubCity.Next() = 0;
    end;

    procedure Stg_VIL_CustomerUpdate()
    var
        Stg_VilCustomer: Record Stg_VIL_Mst_Customer;
        Rec_Customer: Record Customer;
        Rec_subcity: Record Stg_VIL_Mst_SubCity;
        Stg_VIL_Pincode_Mst: Record Stg_VIL_Pincode_Mst;
        Stg_VIL_Mst_Gen: Record Stg_VIL_General_Master;
        Stg_VIL_Mst_Users: Record Stg_VIL_Mst_Users;
    begin
        Stg_VilCustomer.Reset();
        //Stg_VilCustomer.SetRange(Updated, true);
        if Stg_VilCustomer.FindSet() then
            repeat
                Rec_Customer.Init();
                Rec_Customer."No." := '';
                Rec_Customer.Validate(Name, Stg_VilCustomer."Customer Name");
                Rec_Customer.Validate("Customer ID", Stg_VilCustomer."Customer ID");
                Rec_Customer.Validate("Customer Group ID", Stg_VilCustomer."Customer Group ID");
                Rec_Customer.Validate("No.", Stg_VilCustomer."Customer No.");
                Rec_Customer.Validate("Customer Category", Stg_VilCustomer."Customer Category");
                Rec_Customer.Validate("Employee Id", Stg_VilCustomer."Updated By");
                Rec_Customer.Validate("Updated Date And Time", Stg_VilCustomer."Updated Date And Time");
                Rec_Customer.Validate("E-mail ID", Stg_VilCustomer."E-mail ID");
                //Rec_Customer.Validate(Blocked, Stg_VilCustomer.Bolcked);
                Rec_Customer.Validate(Address, Stg_VilCustomer.Address);
                Rec_Customer.Validate("Address 2", Stg_VilCustomer."Address 2");
                //Update City 
                if Rec_subcity.Get(Stg_VilCustomer.City) then
                    Rec_Customer.Validate(City, Rec_subcity."City ID");
                //Update Post Code
                if Stg_VIL_Pincode_Mst.Get(Stg_VilCustomer."Post Code") then
                    Rec_Customer.Validate("Post Code", Stg_VIL_Pincode_Mst.Pincode);
                Rec_Customer.Validate("P.A.N. No.", Stg_VilCustomer."PAN No.");
                //update industry
                // if Stg_VIL_Mst_Gen.Get(Stg_VilCustomer.Industry) then begin
                //     Rec_Customer.Validate(Industry, Stg_VIL_Mst_Gen."Code ID");
                //     Rec_Customer.Validate("Customer Type", Stg_VIL_Mst_Gen."Code Type");
                //     // Rec_Customer.Validate("Customer Category Type", Stg_VIL_Mst_Gen."Customer Category Type");
                // end;
                //update emp id
                if Stg_VIL_Mst_Users.Get(Stg_VilCustomer."Created By") then
                    Rec_Customer.Validate("Employee Id", Stg_VIL_Mst_Users.Name);
                Rec_Customer.Validate(SystemCreatedAt, Stg_VilCustomer."Entred Date And Time");

                Rec_Customer.Validate("Inactive Reason", Stg_VilCustomer."Inactive Reason");
              //  Rec_Customer.Validate("Is Mail Customer", Stg_VilCustomer."Is Mail Customer");
                Rec_Customer.Validate("Customer Black List", Stg_VilCustomer."Customer Black List");
                Rec_Customer.Validate("Customer Black List Reason", Stg_VilCustomer."Customer Black List Reason");
                Rec_Customer.Validate("GST Registration No.", Stg_VilCustomer."GSTN No.");
                //Rec_Customer.Insert(true);
                if not Rec_Customer.Insert() then
                    Rec_Customer.Modify();
                Stg_VilCustomer.Processed := true;
                Stg_VilCustomer.Modify();
            until Stg_VilCustomer.Next() = 0;

    end;

    procedure Stg_VIL_Mst_DivisionMaster()
    var
        Stg_VIL_Mst_DivisionMaster: Record Stg_VIL_Mst_DivisionMaster;
        Rec_Dimension: Record Dimension;
    begin
        Stg_VIL_Mst_DivisionMaster.Reset();
        //Stg_VIL_Mst_DivisionMaster.SetRange(Updated, true);
        if Stg_VIL_Mst_DivisionMaster.FindSet() then
            repeat
                Rec_Dimension.Init();
                Rec_Dimension.Validate(Code, Stg_VIL_Mst_DivisionMaster.Code);
                Rec_Dimension.Validate(Name, Stg_VIL_Mst_DivisionMaster.Name);
                Rec_Dimension.Validate(Blocked, Stg_VIL_Mst_DivisionMaster.ACTIVEFLAG);
                if not Rec_Dimension.Insert() then
                    Rec_Dimension.Modify();
                Stg_VIL_Mst_DivisionMaster.Updated := false;
                Stg_VIL_Mst_DivisionMaster.Modify();
            until Stg_VIL_Mst_DivisionMaster.Next() = 0;
    end;

    procedure Stg_VIL_Mst_Zone()
    var
        Stg_VIL_Mst_Zone: Record "Stg_VIL_Mst_Zone";
        Rec_Dim: Record Dimension;
    begin
        Stg_VIL_Mst_Zone.Reset();
        //Stg_VIL_Mst_DivisionMaster.SetRange(Updated, true);
        if Stg_VIL_Mst_Zone.FindSet() then
            repeat
                Rec_Dim.Init();
                Rec_Dim.Validate(Code, Stg_VIL_Mst_Zone.ShortCode);
                Rec_Dim.Validate(Name, Stg_VIL_Mst_Zone."Zone Name");
                Rec_Dim.Validate(Blocked, Stg_VIL_Mst_Zone.ACTIVEFLAG);
                if not Rec_Dim.Insert() then
                    Rec_Dim.Modify();
                Stg_VIL_Mst_Zone.processed := true;
                Stg_VIL_Mst_Zone.Modify();
            until Stg_VIL_Mst_Zone.Next() = 0;
    end;

    procedure Stg_VIL_Mst_Country()
    var
        Stg_VIL_Mst_Country: Record "Stg_VIL_Mst_Country";
        Rec_CountryRegion: Record "Country/Region";
    begin
        Stg_VIL_Mst_Country.Reset();
        if Stg_VIL_Mst_Country.FindSet() then begin
            repeat
                Rec_CountryRegion.Init();
                Rec_CountryRegion.Validate(Code, Stg_VIL_Mst_Country."Country Code");
                Rec_CountryRegion.Validate(Name, Stg_VIL_Mst_Country."Country Name");
                // Rec_CountryRegion.Validate(SystemCreatedBy, Stg_VIL_Mst_Country."Updated By");
                // Rec_CountryRegion.Validate(SystemCreatedAt, Stg_VIL_Mst_Country."Updated On");
                if not Rec_CountryRegion.Insert() then
                    Rec_CountryRegion.Modify();
                Stg_VIL_Mst_Country.Processed := true;
                Stg_VIL_Mst_Country.Modify();
            until Stg_VIL_Mst_Country.Next() = 0;
        end
    end;

    procedure Stg_VIL_Mst_State()
    var
        Stg_VIL_Mst_State: Record "Stg_VIL_Mst_State";
        Rec_State: Record State;
    begin
        Stg_VIL_Mst_State.Reset();
        if Stg_VIL_Mst_State.FindSet() then begin
            repeat
                Rec_State.Init();
                Rec_State.Validate(Code, Stg_VIL_Mst_State."State Code");
                Rec_State.Validate(Description, Stg_VIL_Mst_State."State Name");
                if not Rec_State.Insert() then
                    Rec_State.Modify();
                Stg_VIL_Mst_State.Processed := true;
                Stg_VIL_Mst_State.Modify();
            until Stg_VIL_Mst_State.Next() = 0;
        end
    end;

    procedure Sgt_VIl_Cluster_Mst()
    var
        Sgt_VIl_Cluster_Mst: Record "Sgt_VIl_Cluster_Mst";
        Rec_ClusMaster: Record "Cluster Master";
    begin
        Sgt_VIl_Cluster_Mst.Reset();
        if Sgt_VIl_Cluster_Mst.FindSet() then
            repeat
                Rec_ClusMaster.Init();
                Rec_ClusMaster.Validate("Cluster ID", Sgt_VIl_Cluster_Mst."Cluster ID");
                Rec_ClusMaster.Validate("Cluster Name", Sgt_VIl_Cluster_Mst."Cluster Name");
                Rec_ClusMaster.Validate("Adjecent CluserID", Sgt_VIl_Cluster_Mst."Adjecent CluserID");
                Rec_ClusMaster.Validate(Is_Active, Sgt_VIl_Cluster_Mst.Is_Active);
                Rec_ClusMaster.Validate(EntryBy, Sgt_VIl_Cluster_Mst.EntryBy);
                Rec_ClusMaster.Validate(EntryDate, Sgt_VIl_Cluster_Mst.EntryDate);
                Rec_ClusMaster.Validate("Updated By", Sgt_VIl_Cluster_Mst."Updated By");
                Rec_ClusMaster.Validate("Updated On", Sgt_VIl_Cluster_Mst."Updated On");
                Rec_ClusMaster.Validate(SubCID, Sgt_VIl_Cluster_Mst.SubCID);
                Rec_ClusMaster.Validate(ClusterID, Sgt_VIl_Cluster_Mst."Cluster ID");
                Rec_ClusMaster.Validate(SubClusterName, Sgt_VIl_Cluster_Mst.SubClusterName);
                Rec_ClusMaster.Validate(IsActive, Sgt_VIl_Cluster_Mst.Is_Active);
                if Not Rec_ClusMaster.Insert() then
                    Rec_ClusMaster.Modify();
                Sgt_VIl_Cluster_Mst.Processed := true;
                Sgt_VIl_Cluster_Mst.Modify();
            until Sgt_VIl_Cluster_Mst.Next() = 0;
    end;

    procedure Stg_VIL_General_Master()
    var
        Stg_VIL_General_Master: Record Stg_VIL_General_Master;
        Rec_GenMaster: Record "General Master";
    begin
        Stg_VIL_General_Master.Reset();
        if Stg_VIL_General_Master.FindSet() then
            repeat
                Rec_GenMaster.Init();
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
                Stg_VIL_General_Master.Processed := true;
                Stg_VIL_General_Master.Modify();
            until Stg_VIL_General_Master.Next() = 0;
    end;

    procedure Stg_VIL_Mst_SubCity()
    var
        Stg_VIL_Mst_SubCity: Record Stg_VIL_Mst_SubCity;
        Rec_SubCity: Record "Sub City";
    begin
        Stg_VIL_Mst_SubCity.Reset();
        if Stg_VIL_Mst_SubCity.FindSet() then
            repeat
                Rec_SubCity.Init();
                Rec_SubCity.Validate("City ID", Stg_VIL_Mst_SubCity."City ID");
                Rec_SubCity.Validate("City Name", Stg_VIL_Mst_SubCity."City Name");
                Rec_SubCity.Validate(SubCityID, Stg_VIL_Mst_SubCity.SubCityID);
                Rec_SubCity.Validate("State Code", Stg_VIL_Mst_SubCity."State Code");
                //Rec_SubCity.Validate(Branch, Stg_VIL_Mst_SubCity.Branch);
                Rec_SubCity.Validate("Post Code", Stg_VIL_Mst_SubCity."Post Code");
                Rec_SubCity.Validate(CreatedBy, Stg_VIL_Mst_SubCity.CreatedBy);
                Rec_SubCity.Validate("Date And Time", Stg_VIL_Mst_SubCity."Date And Time");
                Rec_SubCity.Validate("Date And Time", Stg_VIL_Mst_SubCity."Date And Time");
                //Rec_SubCity.Validate(Region, Stg_VIL_Mst_SubCity.Region);
                //Rec_SubCity.Validate("Cluster ID", Stg_VIL_Mst_SubCity."Cluster ID");
                Rec_SubCity.Validate("Fleet City ID", Stg_VIL_Mst_SubCity."Fleet City ID");
                Rec_SubCity.Validate("Updated By", Stg_VIL_Mst_SubCity."Updated By");
                Rec_SubCity.Validate("Updated On", Stg_VIL_Mst_SubCity."Updated On");
                Rec_SubCity.Validate(CreatedOn, Stg_VIL_Mst_SubCity.CreatedOn);
                if Not Rec_SubCity.Insert() then
                    Rec_SubCity.Modify();
                Stg_VIL_Mst_SubCity.Processed := true;
                Stg_VIL_Mst_SubCity.Modify();
            until Stg_VIL_Mst_SubCity.Next() = 0;
    end;

    procedure Stg_VIL_Mst_DriverMaster()
    var
        Stg_VIL_Mst_DriverMaster: Record Stg_VIL_Mst_DriverMaster;
        RecDimvalue: Record "Dimension Value";
        Rec_DriverMaster: Record "Driver Master";
    begin
        Stg_VIL_Mst_DriverMaster.Reset();
        if Stg_VIL_Mst_DriverMaster.FindSet() then
            repeat
                RecDimvalue.Init();
                RecDimvalue.Validate(Code, Stg_VIL_Mst_DriverMaster."Driver Id");
                RecDimvalue.Validate(Name, Stg_VIL_Mst_DriverMaster."Driver Name");
                RecDimvalue.Validate(Blocked, Stg_VIL_Mst_DriverMaster.ACTIVEFLAG);
                if not RecDimvalue.Insert() then
                    RecDimvalue.Modify();
                Rec_DriverMaster.Init();
                Rec_DriverMaster.Validate("Driver Id", Stg_VIL_Mst_DriverMaster."Driver Id");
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
                if not Rec_DriverMaster.Insert() then
                    Rec_DriverMaster.Modify();
                //Stg_VIL_Mst_DriverMaster.Updated := false;
                Stg_VIL_Mst_DriverMaster.Processed := true;
                Stg_VIL_Mst_DriverMaster.Modify();
            until Stg_VIL_Mst_DriverMaster.Next() = 0;
    end;

    procedure Stg_VIL_Mst_VehicleMaster()
    var
        Stg_VIL_Mst_VehicleMaster: Record Stg_VIL_Mst_VehicleMaster;
        Rec_VehicleMaster: Record "Vehicle Master";
    begin
        Stg_VIL_Mst_VehicleMaster.Reset();
        // Stg_VIL_Mst_DriverMaster.SetRange(Updated, true);
        if Stg_VIL_Mst_VehicleMaster.FindSet() then
            repeat
                Rec_VehicleMaster.Init();
                Rec_VehicleMaster.Validate("Vehicle_Id", Stg_VIL_Mst_VehicleMaster."Vehicle_Id");
                Rec_VehicleMaster.Validate("Vehicle_TypeId", Stg_VIL_Mst_VehicleMaster."Vehicle_TypeId");
                Rec_VehicleMaster.Validate(VEHNO, Stg_VIL_Mst_VehicleMaster.VEHNO);
                Rec_VehicleMaster.Validate("Vehicle Size", Stg_VIL_Mst_VehicleMaster."Vehicle Size");
                Rec_VehicleMaster.Validate("Veh_Manuf_Year", Stg_VIL_Mst_VehicleMaster."Veh_Manuf_Year");
                Rec_VehicleMaster.Validate("ConrtlbranchId", Stg_VIL_Mst_VehicleMaster."ConrtlbranchId");
                Rec_VehicleMaster.Validate("Veh_HUB", Stg_VIL_Mst_VehicleMaster."Veh_HUB");
                Rec_VehicleMaster.Validate(ACTIVEFLAG, Stg_VIL_Mst_VehicleMaster.ACTIVEFLAG);
                Rec_VehicleMaster.Validate("Updated By", Stg_VIL_Mst_VehicleMaster."Updated By");
                Rec_VehicleMaster.Validate("Updated On", Stg_VIL_Mst_VehicleMaster."Updated On");
                Rec_VehicleMaster.Validate(Vendor_Own, Stg_VIL_Mst_VehicleMaster.Vendor_Own);
                if not Rec_VehicleMaster.Insert() then
                    Rec_VehicleMaster.Modify();
                //Stg_VIL_Mst_DriverMaster.Updated := false;
                Stg_VIL_Mst_VehicleMaster.Processed := true;
                Stg_VIL_Mst_VehicleMaster.Modify();
            until Stg_VIL_Mst_VehicleMaster.Next() = 0;
    end;

    procedure Stg_EmployeeMapping_Division()
    var
        Stg_EmployeeMapping_Division: Record Stg_EmployeeMapping_Division;
        Rec_Dim: Record Dimension;
    begin
        Stg_EmployeeMapping_Division.Reset();
        //Stg_VIL_Mst_DivisionMaster.SetRange(Updated, true);
        if Stg_EmployeeMapping_Division.FindSet() then
            repeat
                Rec_Dim.Init();
                Rec_Dim.Validate(Code, Stg_EmployeeMapping_Division."Emp Id");
                // Rec_Dim.Validate(Name, Stg_EmployeeMapping_Division.Name);
                // Rec_Dim.Validate(Blocked, Stg_EmployeeMapping_Division.ACTIVEFLAG);
                if not Rec_Dim.Insert() then
                    Rec_Dim.Modify();
                Stg_EmployeeMapping_Division.Modify();
            //Stg_EmployeeMapping_Division.
            until Stg_EmployeeMapping_Division.Next() = 0;
    end;

    procedure Stg_VIL_Mst_Branch()
    var
        Stg_VIL_Mst_Branch: Record Stg_VIL_Mst_Branch;
        Rec_Location: Record Location;
    begin
        Stg_VIL_Mst_Branch.Reset();
        if Stg_VIL_Mst_Branch.FindSet() then
            repeat
                Rec_Location.Init();
                Rec_Location.Validate(Code, Stg_VIL_Mst_Branch."Loc Code");
                Rec_Location.Validate(Name, Stg_VIL_Mst_Branch."Loc Name");
                Rec_Location.Validate(Address, Stg_VIL_Mst_Branch.LocAddr);
                Rec_Location.Validate("Address 2", Stg_VIL_Mst_Branch.LocAddr1);
                //Rec_Location.Validate("State Code", Stg_VIL_Mst_Branch.LocStateId);
                Rec_Location.Validate("Post Code", Stg_VIL_Mst_Branch.LocPincode);
                Rec_Location.Validate("E-Mail", Stg_VIL_Mst_Branch."E-mail ID");
                Rec_Location.Validate(Contact, Stg_VIL_Mst_Branch."Contact No.");
                // Rec_Location.Validate("GST Registration No.", Stg_VIL_Mst_Branch.Gstin);
                // Rec_Location.Validate(SystemCreatedBy, Stg_VIL_Mst_Branch."Updated By");
                // Rec_Location.Validate(SystemCreatedAt, Stg_VIL_Mst_Branch."Updated On");
                if Not Rec_Location.Insert() then
                    Rec_Location.Modify();
                Stg_VIL_Mst_Branch.Processed := true;
                Stg_VIL_Mst_Branch.Modify();
            until Stg_VIL_Mst_Branch.Next() = 0;
    end;

    procedure Stg_VIL_Mst_City()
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
                // Rec_CityMst.Validate("State Id", Stg_VIL_Mst_City."State Id");
                Rec_CityMst.Validate(CntrlbrId, Stg_VIL_Mst_City.CntrlbrId);
                if Not Rec_CityMst.Insert() then
                    Rec_CityMst.Modify();
                Stg_VIL_Mst_City.Processed := true;
                Stg_VIL_Mst_City.Modify();
            until Stg_VIL_Mst_City.Next() = 0;
    end;

    procedure Stg_CustomerAddressMaster()
    var
        Stg_CustomerAddressMaster: Record Stg_CustomerAddressMaster;
        Rec_ShiptoAdd: Record "Ship-to Address";
    begin
        Stg_CustomerAddressMaster.Reset();
        if Stg_CustomerAddressMaster.FindSet() then
            repeat
                Rec_ShiptoAdd.Init();
                Rec_ShiptoAdd.Validate(Code, Stg_CustomerAddressMaster."Address Id");
                Rec_ShiptoAdd.Validate(Address, Stg_CustomerAddressMaster.Address_line1);
                Rec_ShiptoAdd.Validate("Address 2", Stg_CustomerAddressMaster.Address_line2);
                Rec_ShiptoAdd.Validate("Registered On", Stg_CustomerAddressMaster."Registered On");
                Rec_ShiptoAdd.Validate("Phone No.", Stg_CustomerAddressMaster.Phone);
                Rec_ShiptoAdd.Validate("E-Mail", Stg_CustomerAddressMaster.Email);
                Rec_ShiptoAdd.Validate(Active, Stg_CustomerAddressMaster.ActiveFlag);
                if not Rec_ShiptoAdd.Insert() then
                    Rec_ShiptoAdd.Modify();
                Stg_CustomerAddressMaster.Processed := true;
                Stg_CustomerAddressMaster.Modify();
            until Stg_CustomerAddressMaster.Next() = 0;
    end;

    procedure Stg_VIL_Mst_Cngr_Cnge()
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
                Stg_VIL_Mst_Cngr_Cnge.Processed := true;
                Stg_VIL_Mst_Cngr_Cnge.Modify();
            until Stg_VIL_Mst_Cngr_Cnge.Next() = 0;
    end;

    procedure Stg_VIL_Mst_Users()
    var
        Stg_VIL_Mst_Users: Record Stg_VIL_Mst_Users;
        Rec_usermst: Record "User Master";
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
                Stg_VIL_Mst_Users.Processed := true;
                Stg_VIL_Mst_Users.Modify();
            until Stg_VIL_Mst_Users.Next() = 0;
    end;

    procedure Stg_VIL_Mst_Charge()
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
                Stg_VIL_Mst_Charge.Processed := true;
                Stg_VIL_Mst_Charge.Modify();
            until Stg_VIL_Mst_Charge.Next() = 0;
    end;

    procedure Stg_VIL_Mst_VendorMaster()
    var
        Stg_VIL_Mst_VendorMaster: Record Stg_VIL_Mst_VendorMaster;
        Rec_Vendor: Record Vendor;
        Rec_subcity: Record Stg_VIL_Mst_SubCity;
        Stg_VIL_Pincode_Mst: Record Stg_VIL_Pincode_Mst;
        Stg_VIL_Mst_Gen: Record Stg_VIL_General_Master;
        Stg_VIL_Mst_Users: Record Stg_VIL_Mst_Users;
    begin
        Stg_VIL_Mst_VendorMaster.Reset();
        //Stg_VilCustomer.SetRange(Updated, true);
        if Stg_VIL_Mst_VendorMaster.FindSet() then
            repeat
                Rec_Vendor.Init();
                Rec_Vendor."No." := '';
                Rec_Vendor.Validate(Name, Stg_VIL_Mst_VendorMaster."Vendor Name");
                Rec_Vendor.Validate("Vendor Id", Stg_VIL_Mst_VendorMaster."Vendor Id");
                //Rec_Vendor.Validate("Vendor Type Id", Stg_VIL_Mst_VendorMaster."Vendor Type Id");
                Rec_Vendor.Validate("No.", Stg_VIL_Mst_VendorMaster."Vendor Code");
                Rec_Vendor.Validate("P.A.N. No.", Stg_VIL_Mst_VendorMaster."PAN No");
                Rec_Vendor.Validate(Address, Stg_VIL_Mst_VendorMaster."Default Address 1");
                Rec_Vendor.Validate("Address 2", Stg_VIL_Mst_VendorMaster."Default Address 2");
                Rec_Vendor.Validate(ISPanNo, Stg_VIL_Mst_VendorMaster.ISPanNo);
                Rec_Vendor.Validate("vendor Bank Account No", Stg_VIL_Mst_VendorMaster."Account No");
                Rec_Vendor.Validate("Vendor Ifsc Code", Stg_VIL_Mst_VendorMaster."Ifsc Code");
                Rec_Vendor.Validate("Payment Terms Code", Stg_VIL_Mst_VendorMaster."Credit Period");
                Rec_Vendor.Validate("Payment Method Code", Stg_VIL_Mst_VendorMaster."Mode Of Payment");
                //Rec_Vendor.Validate(County, Stg_VIL_Mst_VendorMaster."Country Id");
                Rec_Vendor.Validate("Phone No.", Stg_VIL_Mst_VendorMaster."Phone Number");
                Rec_Vendor.Validate("State Code", Stg_VIL_Mst_VendorMaster."State Id");
                Rec_Vendor.Validate("Bank Name", Stg_VIL_Mst_VendorMaster."Bank Name");
                Rec_Vendor.Validate("Beneficiary Name", Stg_VIL_Mst_VendorMaster."Beneficiary Name");
                Rec_Vendor.Validate("Post Code", Stg_VIL_Pincode_Mst.Pincode);
                Rec_Vendor.Validate("GST Registration No.", Stg_VIL_Mst_VendorMaster.Gstin);
                Rec_Vendor.Validate("MSME Registered", Stg_VIL_Mst_VendorMaster.regMSMED);
                // Rec_Vendor.Validate("Location Code", Stg_VIL_Mst_VendorMaster.VENDORBRCD);
                // Rec_Vendor.Validate("Updated By", Stg_VIL_Mst_VendorMaster."Updated By");
                //Rec_Customer.Insert(true);
                if not Rec_Vendor.Insert() then
                    Rec_Vendor.Modify();
                Stg_VIL_Mst_VendorMaster.Processed := true;
                Stg_VIL_Mst_VendorMaster.Modify();
            until Stg_VIL_Mst_VendorMaster.Next() = 0;

    end;

}