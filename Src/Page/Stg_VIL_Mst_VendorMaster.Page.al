page 50012 Stg_VIL_Mst_VendorMaster
{
    ApplicationArea = All;
    Caption = 'Stg_VIL_Mst_VendorMaster';
    PageType = List;
    SourceTable = Stg_VIL_Mst_VendorMaster;
    UsageCategory = Lists;

    DeleteAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Vendor Id"; Rec."Vendor Id")
                {
                    ToolTip = 'Specifies the value of the Vendor Id field.', Comment = '%';
                }
                field("Vendor Code"; Rec."Vendor Code")
                {
                    ToolTip = 'Specifies the value of the Vendor Code field.', Comment = '%';
                }

                field("Account No"; Rec."Account No")
                {
                    ToolTip = 'Specifies the value of the Account No field.', Comment = '%';
                }
                field("Assesse Code"; Rec."Assesse Code")
                {
                    ToolTip = 'Specifies the value of the Assesse Code field.', Comment = '%';
                }
                field(BIO_MID; Rec.BIO_MID)
                {
                    ToolTip = 'Specifies the value of the BIO_MID field.', Comment = '%';
                }
                field("Bank Name"; Rec."Bank Name")
                {
                    ToolTip = 'Specifies the value of the Bank Name field.', Comment = '%';
                }
                field("Beneficiary Name"; Rec."Beneficiary Name")
                {
                    ToolTip = 'Specifies the value of the Beneficiary Name field.', Comment = '%';
                }
                field("Country Id"; Rec."Country Id")
                {
                    ToolTip = 'Specifies the value of the Country Id field.', Comment = '%';
                }
                field(CountryName; CountryName)//alka
                {
                    ApplicationArea = all;
                }
                field("Credit Nature"; Rec."Credit Nature")
                {
                    ToolTip = 'Specifies the value of the Credit Nature field.', Comment = '%';
                }
                field("Credit Period"; Rec."Credit Period")
                {
                    ToolTip = 'Specifies the value of the Credit Period field.', Comment = '%';
                }
                field("Default Address 1"; Rec."Default Address 1")
                {
                    ToolTip = 'Specifies the value of the Default Address 1 field.', Comment = '%';
                }
                field("Default Address 2"; Rec."Default Address 2")
                {
                    ToolTip = 'Specifies the value of the Default Address 2 field.', Comment = '%';
                }
                field("State Id"; Rec."State Id")
                {
                    ToolTip = 'Specifies the value of the State Id field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("PAN No"; Rec."PAN No")
                {
                    ToolTip = 'Specifies the value of the PAN No field.', Comment = '%';
                }

                field(Gstin; Rec.Gstin)
                {
                    ToolTip = 'Specifies the value of the Gstin field.', Comment = '%';
                }

                field(ISPanNo; Rec.ISPanNo)
                {
                    ToolTip = 'Specifies the value of the ISPanNo field.', Comment = '%';
                }
                field(IsPanLinkedAdhar; Rec.IsPanLinkedAdhar)
                {
                    ApplicationArea = all;
                }
                field("Ifsc Code"; Rec."Ifsc Code")
                {
                    ToolTip = 'Specifies the value of the Ifsc Code field.', Comment = '%';
                }
                field(IsActive; Rec.IsActive)
                {
                    ToolTip = 'Specifies the value of the IsActive field.', Comment = '%';
                }
                field("Last Entry Date"; Rec."Last Entry Date")
                {
                    ToolTip = 'Specifies the value of the Last Entry Date field.', Comment = '%';
                }
                field(Latitude; Rec.Latitude)
                {
                    ToolTip = 'Specifies the value of the Latitude field.', Comment = '%';
                }
                field(Longitude; Rec.Longitude)
                {
                    ToolTip = 'Specifies the value of the Longitude field.', Comment = '%';
                }
                field("Marchent Code"; Rec."Marchent Code")
                {
                    ToolTip = 'Specifies the value of the Marchent Code field.', Comment = '%';
                }
                field("Marchent Type"; Rec."Marchent Type")
                {
                    ToolTip = 'Specifies the value of the Marchent Type field.', Comment = '%';
                }
                field("Mode Of Payment"; Rec."Mode Of Payment")
                {
                    ToolTip = 'Specifies the value of the Mode Of Payment field.', Comment = '%';
                }
                field(NPL_MID; Rec.NPL_MID)
                {
                    ToolTip = 'Specifies the value of the NPL_MID field.', Comment = '%';
                }

                field("Payment Term"; Rec."Payment Term")
                {
                    ToolTip = 'Specifies the value of the Payment Term field.', Comment = '%';
                }
                field(PaymentName; PaymentName)
                {
                    ApplicationArea = all;
                }
                field("Phone Number"; Rec."Phone Number")
                {
                    ToolTip = 'Specifies the value of the Phone Number field.', Comment = '%';
                }
                field(RIL_MID; Rec.RIL_MID)
                {
                    ToolTip = 'Specifies the value of the RIL_MID field.', Comment = '%';
                }
                field(Registrationtype; Rec.Registrationtype)
                {
                    ToolTip = 'Specifies the value of the Registrationtype field.', Comment = '%';
                }

                field(Statename; Statename)//alka
                {
                    ApplicationArea = all;
                }
                field("TDS Rate"; Rec."TDS Rate")
                {
                    ToolTip = 'Specifies the value of the TDS Rate field.', Comment = '%';
                }
                field("TDS Section"; Rec."TDS Section")
                {
                    ToolTip = 'Specifies the value of the TDS Section field.', Comment = '%';
                }
                field("Updated By"; Rec."Updated By")
                {
                    ToolTip = 'Specifies the value of the Updated By field.', Comment = '%';
                }
                field(UpdatedByName; UpdatedByName)
                {
                    ApplicationArea = all;
                }
                field("Updated On"; Rec."Updated On")
                {
                    ToolTip = 'Specifies the value of the Updated On field.', Comment = '%';
                }
                field(VENDORBRCD; Rec.VENDORBRCD)
                {
                    ToolTip = 'Specifies the value of the VENDORBRCD field.', Comment = '%';
                }
                field(VIL_MID; Rec.VIL_MID)
                {
                    ToolTip = 'Specifies the value of the VIL_MID field.', Comment = '%';
                }

                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the value of the Vendor Name field.', Comment = '%';
                }
                field("Vendor Type Id"; Rec."Vendor Type Id")
                {
                    ToolTip = 'Specifies the value of the Vendor Type Id field.', Comment = '%';
                }
                field(Vendortypename; Vendortypename)//alka
                {
                    ApplicationArea = all;
                }
                field(VendorDiscount; Rec.VendorDiscount)
                {
                    ToolTip = 'Specifies the value of the VendorDiscount field.', Comment = '%';
                }
                field(rcm_fcm; Rec.rcm_fcm)
                {
                    ToolTip = 'Specifies the value of the rcm_fcm field.', Comment = '%';
                }
                field(regMSMED; Rec.regMSMED)
                {
                    ToolTip = 'Specifies the value of the regMSMED field.', Comment = '%';
                }
                field(Processed; Rec.Processed)
                {
                    ApplicationArea = all;
                }
                field(Error; Rec.Error)
                {
                    ApplicationArea = all;
                }
                field("Error Message"; Rec."Error Message")
                {
                    ApplicationArea = all;
                }
                field("Vendor Created"; Rec."Vendor Created") { ApplicationArea = all; }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = all;
                }
                field(Emist_vendCode; Rec.Emist_vendCode)
                {
                    ApplicationArea = all;
                }
                field("PAN Status"; Rec."PAN Status")
                {
                    ApplicationArea = all;
                }
                field(City; Rec.City)
                {
                    ApplicationArea = all;
                }
                field(CityName; CityName)//alka
                {
                    ApplicationArea = all;
                }
                field(Department; Rec.Department) { ApplicationArea = all; }
                field(VendorPostingGroup; Rec.VendorPostingGroup) { ApplicationArea = all; }
                field(msme_wef; Rec.msme_wef) { ApplicationArea = all; }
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
                    Integration.ProcessVendor();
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
                    Stg_VIL_Mst_VendorMaster: Record Stg_VIL_Mst_VendorMaster;
                begin
                    CurrPage.SetSelectionFilter(Stg_VIL_Mst_VendorMaster);
                    if Stg_VIL_Mst_VendorMaster.FindSet() then begin
                        repeat
                            if Stg_VIL_Mst_VendorMaster."Vendor Created" then
                                Error('Reprocessing is not possible once the Vendor has been Created.');
                            if not Stg_VIL_Mst_VendorMaster.Error then
                                Error('Please process the entries first.');
                            Stg_VIL_Mst_VendorMaster.Error := false;
                            Stg_VIL_Mst_VendorMaster."Error Message" := '';
                            Stg_VIL_Mst_VendorMaster.Modify();
                        until Stg_VIL_Mst_VendorMaster.Next() = 0;
                        Integration.ProcessVendor();
                    end;
                    CurrPage.Update();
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

        PaymentName := '';
        Rec_GenralMaster.Reset();
        if (Rec."Payment Term" <> '0') and (Rec."Payment Term" <> '') then
            Evaluate(PaymentId, Rec."Payment Term");
        Rec_GenralMaster.SetRange("Gen ID", PaymentId);
        if Rec_GenralMaster.FindFirst() then begin
            if (Rec."Payment Term" <> '0') and (Rec."Payment Term" <> '') then
                PaymentName := Rec_GenralMaster."Code Description";
        end;

        Statename := '';
        Rec_State.Reset();
        Rec_State.SetRange(Code, Rec."State Id");
        if Rec_State.FindFirst() then begin
            if (Rec."State Id" <> '0') AND (Rec."State Id" <> '') then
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
    end;

    var
        CountryName: Text[100];
        CountryRegion: Record "Country/Region";
        PaymentName: Text[100];
        Rec_GenralMaster: Record "General Master";
        Statename: Text[100];
        Rec_State: Record State;
        UpdatedByName: Text[100];
        Vendortypename: Text[100];
        Rec_userMaster: Record "User Master";
        CityName: Text[100];
        Rec_SubCity: Record "Sub City";
}


