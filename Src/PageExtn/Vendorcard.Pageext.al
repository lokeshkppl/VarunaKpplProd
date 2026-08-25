pageextension 50050 "Vendor Card Pageext" extends "Vendor Card"
{
    layout
    {
        // Add changes to page layout here
        addafter("Balance Due (LCY)")
        {

        }

        addafter("Preferred Bank Account Code")
        {
            field("Beneficiary Name"; Rec."Beneficiary Name") { ApplicationArea = all; }

            field("Bank Name"; Rec."Bank Name")
            {
                ApplicationArea = all;
            }
            field("vendor Bank Account No"; Rec."vendor Bank Account No")
            {
                ApplicationArea = all;
            }
            field("Vendor Ifsc Code"; Rec."Vendor Ifsc Code")
            {
                ApplicationArea = all;
            }
        }
        addafter(City)
        {
            field(CityName; CityName)
            {
                ApplicationArea = all;
                Editable = false;
            }
        }
        addafter(Blocked)
        {
            field("Vendor ID"; Rec."Vendor ID") { ApplicationArea = all; }
            field(OwnerId; Rec.OwnerId)
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                    Sgt_VIL_Mst_MarketVehicleOwner: Record Sgt_VIL_Mst_MarketVehicleOwner;
                begin
                    Sgt_VIL_Mst_MarketVehicleOwner.Reset();
                    Sgt_VIL_Mst_MarketVehicleOwner.SetRange(OwnerId, Rec.OwnerId);
                    if Page.RunModal(Page::Sgt_VIL_Mst_MarketVehicleOwner, Sgt_VIL_Mst_MarketVehicleOwner) = Action::LookupOK then
                        Rec.OwnerId := Sgt_VIL_Mst_MarketVehicleOwner.OwnerId;
                end;
            }
            field(OwnerName; OwnerName)
            {
                ApplicationArea = all;
                Editable = false;

            }
            field(_15GSubmitted; Rec._15GSubmitted)
            {
                ApplicationArea = all;
                Caption = '15 GSubmitted';
            }
            field(fk_ownerid; Rec.fk_ownerid)
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                    Sgt_VIL_Mst_MarketVehicleOwner: Record Sgt_VIL_Mst_MarketVehicleOwner;
                begin
                    Sgt_VIL_Mst_MarketVehicleOwner.Reset();
                    Sgt_VIL_Mst_MarketVehicleOwner.SetRange(fk_ownerid, Rec.fk_ownerid);
                    if Page.RunModal(Page::Sgt_VIL_Mst_MarketVehicleOwner, Sgt_VIL_Mst_MarketVehicleOwner) = Action::LookupOK then
                        Rec.fk_ownerid := Sgt_VIL_Mst_MarketVehicleOwner.fk_ownerid;
                end;
            }
            field(FkName; FkName)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field(Pkownerdtlid; Rec.Pkownerdtlid)
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                    Sgt_VIL_Mst_MarketVehicleOwner: Record Sgt_VIL_Mst_MarketVehicleOwner;
                begin
                    Sgt_VIL_Mst_MarketVehicleOwner.Reset();
                    Sgt_VIL_Mst_MarketVehicleOwner.SetRange(Pkownerdtlid, Rec.Pkownerdtlid);
                    if Page.RunModal(Page::Sgt_VIL_Mst_MarketVehicleOwner, Sgt_VIL_Mst_MarketVehicleOwner) = Action::LookupOK then
                        Rec.Pkownerdtlid := Sgt_VIL_Mst_MarketVehicleOwner.Pkownerdtlid;
                end;
            }
            field(PkName; PkName)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Holder Name"; Rec."Holder Name")
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                    Sgt_VIL_Mst_MarketVehicleOwner: Record Sgt_VIL_Mst_MarketVehicleOwner;
                begin
                    Sgt_VIL_Mst_MarketVehicleOwner.Reset();
                    Sgt_VIL_Mst_MarketVehicleOwner.SetRange("Holder Name", Rec."Holder Name");
                    if Page.RunModal(Page::Sgt_VIL_Mst_MarketVehicleOwner, Sgt_VIL_Mst_MarketVehicleOwner) = Action::LookupOK then
                        Rec."Holder Name" := Sgt_VIL_Mst_MarketVehicleOwner."Holder Name";
                end;
            }
            field("From Date"; Rec."From Date")
            {
                ApplicationArea = all;
            }
            field("To Date"; Rec."To Date")
            {
                ApplicationArea = all;
            }
            field("Vendor Type Id"; Rec."Vendor Type Id")
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                    StgVendor: Record Stg_VIL_Mst_VendorMaster;
                    Stg_VIL_Mst_GenMaster: Record Stg_VIL_General_Master;
                begin
                    if StgVendor.Get(Rec."Vendor ID", Rec."No.") then begin
                        Stg_VIL_Mst_GenMaster.SetRange("Gen ID", StgVendor."Vendor Type Id");
                        if Page.RunModal(Page::Stg_VIL_General_Master, Stg_VIL_Mst_GenMaster) = Action::LookupOK then
                            Rec."Vendor Type Id" := Stg_VIL_Mst_GenMaster."Gen ID";
                    end;
                end;
            }
            field(Vendortypename; Vendortypename)//alka
            {
                ApplicationArea = all;
                Editable = false;
            }
            field(IsActive; Rec.IsActive) { ApplicationArea = all; }
            field(ISPanNo; Rec.ISPanNo) { ApplicationArea = all; }
            field("MSME Registered"; Rec."MSME Registered") { ApplicationArea = all; }
            field(msme_wef; Rec.msme_wef) { ApplicationArea = all; }
            field("Marchent Code"; Rec."Marchent Code") { ApplicationArea = all; }
            field("Marchent Type"; Rec."Marchent Type")
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                    StgVendor: Record Stg_VIL_Mst_VendorMaster;
                    Stg_VIL_Mst_GenMaster: Record Stg_VIL_General_Master;
                    GetVendID: Integer;
                begin
                    if StgVendor.Get(Rec."Vendor ID", Rec."No.") then begin
                        if StgVendor."Marchent Type" <> '' then
                            Evaluate(GetVendID, StgVendor."Marchent Type");
                        Stg_VIL_Mst_GenMaster.SetRange("Gen ID", GetVendID);
                        if Page.RunModal(Page::Stg_VIL_General_Master, Stg_VIL_Mst_GenMaster) = Action::LookupOK then
                            Rec."Marchent Type" := Format(Stg_VIL_Mst_GenMaster."Gen ID");
                    end;
                end;
            }
            field(RIL_MID; Rec.RIL_MID) { ApplicationArea = all; }
            field(VIL_MID; Rec.VIL_MID) { ApplicationArea = all; }

            field(Emist_vendCode; Rec.Emist_vendCode)
            {
                ApplicationArea = all;
            }
            field(BIO_MID; Rec.BIO_MID) { ApplicationArea = all; }
            field(NPL_MID; Rec.NPL_MID) { ApplicationArea = all; }
            field("Credit Nature"; Rec."Credit Nature") { ApplicationArea = all; }
            field("Credit Period"; Rec."Credit Period") { ApplicationArea = all; }
            field("Mode Of Payment"; Rec."Mode Of Payment") { ApplicationArea = all; }
            field(Latitude; Rec.Latitude) { ApplicationArea = all; }
            field(Longitude; Rec.Longitude) { ApplicationArea = all; }
            field(regMSMED; Rec.regMSMED) { ApplicationArea = all; }
            field(VENDORBRCD; Rec.VENDORBRCD) { ApplicationArea = all; }
            field(VendorDiscount; Rec.VendorDiscount) { ApplicationArea = all; }
            field(rcm_fcm; Rec.rcm_fcm) { ApplicationArea = all; }
            field("Updated By"; Rec."Updated By")
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                    StgVendor: Record Stg_VIL_Mst_VendorMaster;
                    Stg_VIL_Mst_Users: Record Stg_VIL_Mst_Users;
                begin
                    if StgVendor.Get(Rec."Vendor ID", Rec."No.") then begin
                        Stg_VIL_Mst_Users.SetRange("User Id", StgVendor."Updated By");
                        if Page.RunModal(Page::Stg_VIL_Mst_Users, Stg_VIL_Mst_Users) = Action::LookupOK then
                            Rec."Updated By" := Stg_VIL_Mst_Users."User Id"
                    end;
                end;
            }
            field(UpdatedByName; UpdatedByName)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field(IsPanLinkedAdhar; Rec.IsPanLinkedAdhar)
            {
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
        addafter(PayVendor)
        {
            action("No dues Certificate")
            {
                ApplicationArea = All;
                Caption = 'No dues Certificate';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                runobject = Page "No Dues Certificate";
                RunPageLink = "Vendor No." = field("No.");
                RunPageMode = Create;
                //RunPageView = sorting("Vendor No.");

                trigger OnAction()
                var
                    CustomVendrecord: Record NDCvendorrecord;
                begin
                    // CustomVendrecord."Vendor No." = rec."No.";
                end;
            }

        }

    }

    trigger OnAfterGetRecord()
    var
        PaymentId: Integer;
        VenType: Integer;
    begin
        CountryName := '';
        CountryRegion.Reset();
        CountryRegion.SetRange("Country Id", Rec."Country Id");
        if CountryRegion.FindFirst() then begin
            if Rec."Country Id" <> 0 then
                CountryName := CountryRegion.Name;
        end;

        //PaymentName := '';
        // Rec_GenralMaster.Reset();
        // if (Rec."Payment Terms Code" <> '0') and (Rec."Payment Terms Code" <> '') then
        //     Evaluate(PaymentId, Rec."Payment Terms Code");
        // Rec_GenralMaster.SetRange("Gen ID", PaymentId);
        // if Rec_GenralMaster.FindFirst() then begin
        //     if (Rec."Payment Terms Code" <> '0') and (Rec."Payment Terms Code" <> '') then
        //         PaymentName := Rec_GenralMaster."Code Description";
        // end;

        Statename := '';
        Rec_State.Reset();
        Rec_State.SetRange(Code, Rec."State Code");
        if Rec_State.FindFirst() then begin
            if (Rec."State Code" <> '0') AND (Rec."State Code" <> '') then
                Statename := Rec_State.Description;
        end;

        UpdatedByName := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec."Updated By");
        if Rec_userMaster.FindFirst() then begin
            UpdatedByName := Rec_userMaster.Name;
        end;

        Vendortypename := '';
        Rec_GenralMaster.Reset();
        Rec_GenralMaster.SetRange("Gen ID", Rec."Vendor Type Id");
        if Rec_GenralMaster.FindFirst() then begin
            if Rec."Vendor Type Id" <> 0 then
                Vendortypename := Rec_GenralMaster."Code Description";
        end;

        CityName := '';
        Rec_SubCity.Reset();
        Rec_SubCity.SetRange(SubCityID, Rec.City);
        if Rec_SubCity.FindFirst() then begin
            if (Rec.City <> '0') and (Rec.City <> '') then
                CityName := Rec_SubCity."City Name";
        end;

        FkName := '';
        Sgt_VIL_Mst_MarketVehicleOwner.Reset();
        Sgt_VIL_Mst_MarketVehicleOwner.SetRange(fk_ownerid, Rec.fk_ownerid);
        if Sgt_VIL_Mst_MarketVehicleOwner.FindFirst() then begin
            FkName := Sgt_VIL_Mst_MarketVehicleOwner.Name;
        end;

        PkName := '';
        Sgt_VIL_Mst_MarketVehicleOwner.Reset();
        Sgt_VIL_Mst_MarketVehicleOwner.SetRange(Pkownerdtlid, Rec.Pkownerdtlid);
        if Sgt_VIL_Mst_MarketVehicleOwner.FindFirst() then begin
            PkName := Sgt_VIL_Mst_MarketVehicleOwner.Name;
        end;

        OwnerName := '';
        Sgt_VIL_Mst_MarketVehicleOwner.Reset();
        Sgt_VIL_Mst_MarketVehicleOwner.SetRange(OwnerId, Rec.OwnerId);
        if Sgt_VIL_Mst_MarketVehicleOwner.FindFirst() then begin
            OwnerName := Sgt_VIL_Mst_MarketVehicleOwner.Name;
        end;
    end;

    var
        CountryName: Text[100];
        CountryRegion: Record "Country/Region";
        PaymentName: Text[100];
        Rec_GenralMaster: Record "General Master";
        Statename: Text[100];
        Rec_State: Record State;
        UpdatedByName: Text[100];
        Vendortypename: Text[250];
        Rec_userMaster: Record "User Master";
        CityName: Text[100];
        Rec_SubCity: Record "Sub City";
        FkName: Text;
        PkName: Text;
        OwnerName: Text;
        Sgt_VIL_Mst_MarketVehicleOwner: Record Sgt_VIL_Mst_MarketVehicleOwner;
}

