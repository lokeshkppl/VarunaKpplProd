page 50013 Sgt_VIL_Mst_MarketVehicleOwner
{
    ApplicationArea = All;
    Caption = 'Sgt_VIL_Mst_MarketVehicleOwner';
    PageType = List;
    SourceTable = Sgt_VIL_Mst_MarketVehicleOwner;
    UsageCategory = Lists;
  
    DeleteAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("OWNER CODE"; Rec."OWNER CODE")
                {
                    ToolTip = 'Specifies the value of the OWNER CODE field.', Comment = '%';
                }
                field(OwnerId; Rec.OwnerId)
                {
                    ToolTip = 'Specifies the value of the OwnerId field.', Comment = '%';
                }
                field("Account No"; Rec."Account No")
                {
                    ToolTip = 'Specifies the value of the Account No field.', Comment = '%';
                }
                field(Address; Rec.Address)
                {
                    ToolTip = 'Specifies the value of the Address field.', Comment = '%';
                }
                field("Bank Name"; Rec."Bank Name")
                {
                    ToolTip = 'Specifies the value of the Bank Name field.', Comment = '%';
                }
                field(City; Rec.City)
                {
                    ToolTip = 'Specifies the value of the City field.', Comment = '%';
                }
                field(CityName; CityName)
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
                field("From Date"; Rec."From Date")
                {
                    ToolTip = 'Specifies the value of the From Date field.', Comment = '%';
                }
                field("Holder Name"; Rec."Holder Name")
                {
                    ToolTip = 'Specifies the value of the Holder Name field.', Comment = '%';
                }
                field("Ifsc Code"; Rec."Ifsc Code")
                {
                    ToolTip = 'Specifies the value of the Ifsc Code field.', Comment = '%';
                }
                field(IsPanLinkedAdhaar; Rec.IsPanLinkedAdhaar)
                {
                    ToolTip = 'Specifies the value of the IsPanLinkedAdhaar field.', Comment = '%';
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
                }

                field("PAN No"; Rec."PAN No")
                {
                    ToolTip = 'Specifies the value of the PAN No field.', Comment = '%';
                }
                field(PIN; Rec.PIN)
                {
                    ToolTip = 'Specifies the value of the PIN field.', Comment = '%';
                }
                field("Phone No"; Rec."Phone No")
                {
                    ToolTip = 'Specifies the value of the Phone No field.', Comment = '%';
                }
                field(Pkownerdtlid; Rec.Pkownerdtlid)
                {
                    ToolTip = 'Specifies the value of the Pkownerdtlid field.', Comment = '%';
                }
                field(State; Rec.State)
                {
                    ToolTip = 'Specifies the value of the State field.', Comment = '%';
                }
                field(Statename; Statename)
                {
                    ApplicationArea = all;
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                }

                field("To Date"; Rec."To Date")
                {
                    ToolTip = 'Specifies the value of the To Date field.', Comment = '%';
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
                field(_15GSubmitted; Rec._15GSubmitted)
                {
                    ToolTip = 'Specifies the value of the _15GSubmitted field.', Comment = '%';
                }
                field(fk_ownerid; Rec.fk_ownerid)
                {
                    ToolTip = 'Specifies the value of the fk_ownerid field.', Comment = '%';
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
                field("Vendor No"; Rec."Vendor No.")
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
                    Integration.ProcessMarketVehicleOwner();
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
                    Sgt_VIL_Mst_MarketVehicleOwner: Record "Sgt_VIL_Mst_MarketVehicleOwner";
                begin
                    CurrPage.SetSelectionFilter(Sgt_VIL_Mst_MarketVehicleOwner);
                    if Sgt_VIL_Mst_MarketVehicleOwner.FindSet() then begin
                        repeat
                            if Sgt_VIL_Mst_MarketVehicleOwner."Vendor Created" then
                                Error('Reprocessing is not possible once the Vendor has been Created.');
                            if not Sgt_VIL_Mst_MarketVehicleOwner.Error then
                                Error('Please process the entries first.');
                            Sgt_VIL_Mst_MarketVehicleOwner.Error := false;
                            Sgt_VIL_Mst_MarketVehicleOwner."Error Message" := '';
                            Sgt_VIL_Mst_MarketVehicleOwner.Modify();
                        until Sgt_VIL_Mst_MarketVehicleOwner.Next() = 0;
                        Integration.ProcessMarketVehicleOwner();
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
        CityName := '';
        Rec_SubCity.Reset();
        Rec_SubCity.SetRange(SubCityID, Rec.City);
        if Rec_SubCity.FindFirst() then begin
            if (Rec.City <> '0') and (Rec.City <> '') then
                CityName := Rec_SubCity."City Name";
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

        Statename := '';
        Rec_State.Reset();
        Rec_State.SetRange(Code, Rec.State);
        if Rec_State.FindFirst() then begin
            if (Rec.State <> '0') AND (Rec.State <> '') then
                Statename := Rec_State.Description;
        end;
    end;

    var
        CityName: Text[100];
        Rec_SubCity: Record "Sub City";
        UpdatedBy: Text[100];
        CreatedByName: Text[100];
        Rec_userMaster: Record "User Master";
        Statename: Text[100];
        Rec_State: Record State;
}





