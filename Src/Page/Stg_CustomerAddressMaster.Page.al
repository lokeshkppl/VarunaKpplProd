page 50011 Stg_CustomerAddressMaster
{
    ApplicationArea = All;
    Caption = 'Stg_CustomerAddressMaster';
    PageType = List;
    SourceTable = Stg_CustomerAddressMaster;
    UsageCategory = Lists;

    DeleteAllowed = true;
    InsertAllowed = true;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Cust Id"; Rec."Cust Id")
                {
                    ToolTip = 'Specifies the value of the Cust Id field.', Comment = '%';
                }
                field(CustName; CustName)//name
                {
                    ApplicationArea = all;
                }
                field("Address Id"; Rec."Address Id")
                {
                    ToolTip = 'Specifies the value of the Address Id field.', Comment = '%';
                }
                field(ActiveFlag; Rec.ActiveFlag)
                {
                    ToolTip = 'Specifies the value of the ActiveFlag field.', Comment = '%';
                }

                field(Address_line1; Rec.Address_line1)
                {
                    ToolTip = 'Specifies the value of the Address_line1 field.', Comment = '%';
                }
                field(Address_line2; Rec.Address_line2)
                {
                    ToolTip = 'Specifies the value of the Address_line2 field.', Comment = '%';
                }
                field(Address_line3; Rec.Address_line3)
                {
                    ToolTip = 'Specifies the value of the Address_line3 field.', Comment = '%';
                }
                field("City Id"; Rec."City Id")
                {
                    ToolTip = 'Specifies the value of the City Id field.', Comment = '%';
                }
                field(CityName; CityName)//alka
                {
                    ApplicationArea = all;
                }
                field("Country Id"; Rec."Country Id")
                {
                    ToolTip = 'Specifies the value of the Country Id field.', Comment = '%';
                }
                field(CountryName; CountryName)//alka
                {
                    ApplicationArea = all;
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

                field(Email; Rec.Email)
                {
                    ToolTip = 'Specifies the value of the Email field.', Comment = '%';
                }
                field("Gst Exempt"; Rec."Gst Exempt")
                {
                    ToolTip = 'Specifies the value of the Gst Exempt field.', Comment = '%';
                }
                field(Gstin; Rec.Gstin)
                {
                    ToolTip = 'Specifies the value of the Gstin field.', Comment = '%';
                }
                field(IsBillingAddress; Rec.IsBillingAddress)
                {
                    ToolTip = 'Specifies the value of the IsBillingAddress field.', Comment = '%';
                }
                field(Phone; Rec.Phone)
                {
                    ToolTip = 'Specifies the value of the Phone field.', Comment = '%';
                }
                field("Pin Code"; Rec."Pin Code")
                {
                    ToolTip = 'Specifies the value of the Pin Code field.', Comment = '%';
                }
                field("Registered On"; Rec."Registered On")
                {
                    ToolTip = 'Specifies the value of the Registered On field.', Comment = '%';
                }
                field("State Id"; Rec."State Id")
                {
                    ToolTip = 'Specifies the value of the State Id field.', Comment = '%';
                }
                field(Statename; Statename)//alka
                {
                    ApplicationArea = all;
                }
                field("Updated By"; Rec."Updated By")
                {
                    ToolTip = 'Specifies the value of the Updated By field.', Comment = '%';
                }
                field(UpdatedByName; UpdatedByName)//alka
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
                field("Address Created"; Rec."Address Created") { ApplicationArea = all; }
                field("Address No"; Rec."Address No.")
                {
                    ApplicationArea = all;
                }
                field("TAN No."; Rec."TAN No.")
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
                    Integration.ProcesstCustomerAddress();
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
                    Stg_CustomerAddressMaster: Record Stg_CustomerAddressMaster;
                begin
                    // CurrPage.SetSelectionFilter(Stg_CustomerAddressMaster);
                    if Stg_CustomerAddressMaster.FindSet() then begin
                        repeat
                            // if Stg_CustomerAddressMaster."Address Created" then
                            //     Error('Reprocessing is not possible once the Address has been Created.');
                            // if not Stg_CustomerAddressMaster.Error then
                            //     Error('Please process the entries first.');
                            Stg_CustomerAddressMaster.Error := false;
                            Stg_CustomerAddressMaster."Address Created" := false;
                            Stg_CustomerAddressMaster."Error Message" := '';
                            Stg_CustomerAddressMaster.Modify();
                        until Stg_CustomerAddressMaster.Next() = 0;
                        // Integration.ProcesstCustomerAddress();
                    end;
                    CurrPage.Update();
                end;
            }
        }
    }


    trigger OnAfterGetRecord()
    begin
        CustName := '';
        Rec_Customer.Reset();
        Rec_Customer.SetRange("Customer ID", Rec."Cust Id");
        if Rec_Customer.FindFirst() then begin
            if Rec."Cust Id" <> 0 then
                CustName := Rec_Customer.Name;
        end;

        CityName := '';
        Rec_SubCity.Reset();
        Rec_SubCity.SetRange(SubCityID, Rec."City Id");
        if Rec_SubCity.FindFirst() then begin
            if (Rec."City Id" <> '0') AND (Rec."City Id" <> '') then
                CityName := Rec_SubCity."City Name";
        end;

        CountryName := '';
        CountryRegion.Reset();
        CountryRegion.SetRange("Country Id", Rec."Country Id");
        if CountryRegion.FindFirst() then begin
            if Rec."Country Id" <> 0 then
                CountryName := CountryRegion.Name;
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

        CreatedByName := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec.CreatedBy);
        if Rec_userMaster.FindFirst() then begin
            CreatedByName := Rec_userMaster.Name;
        end;
    end;



    var
        Rec_Customer: Record Customer;
        CustName: Text[100];
        CityName: Text[100];
        Rec_SubCity: Record "Sub City";
        CountryName: Text[100];
        CountryRegion: Record "Country/Region";
        Statename: Text[100];
        Rec_State: Record State;
        UpdatedByName: Text[100];
        CreatedByName: Text[100];
        Rec_userMaster: Record "User Master";

    // trigger OnOpenPage()
    // var
    //     ShipToAdd: Record 222;
    // begin
    //     ShipToAdd.DeleteAll();
    // end;

}