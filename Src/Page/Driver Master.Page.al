page 50226 "Driver Master"
{
    ApplicationArea = All;
    Caption = 'Driver Master';
    PageType = List;
    SourceTable = "Driver Master";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Driver Id"; Rec."Driver Id")
                {
                    ToolTip = 'Specifies the value of the Driver Id field.', Comment = '%';
                }
                field("Driver Name"; Rec."Driver Name")
                {
                    ToolTip = 'Specifies the value of the Driver Name field.', Comment = '%';
                }
                field(ACTIVEFLAG; Rec.ACTIVEFLAG)
                {
                    ToolTip = 'Specifies the value of the ACTIVEFLAG field.', Comment = '%';
                }
                field(C_Address; Rec.C_Address)
                {
                    ToolTip = 'Specifies the value of the C_Address field.', Comment = '%';
                }
                field(C_City; Rec.C_City)
                {
                    ToolTip = 'Specifies the value of the C_City field.', Comment = '%';
                }
                field(CityName; CityName)//alka
                {
                    ApplicationArea = all;
                }
                field(C_Pincode; Rec.C_Pincode)
                {
                    ToolTip = 'Specifies the value of the C_Pincode field.', Comment = '%';
                }

                field("Driver Location"; Rec."Driver Location")
                {
                    ToolTip = 'Specifies the value of the Driver Location field.', Comment = '%';
                }
                field(DriverLocation; DriverLocation)//alka
                {
                    ApplicationArea = all;
                }
                // field(Driver_Photo; Rec.Driver_Photo)
                // {
                //     ToolTip = 'Specifies the value of the Driver_Photo field.', Comment = '%';
                // }
                field(Driver_Status; Rec.Driver_Status)
                {
                    ToolTip = 'Specifies the value of the Driver_Status field.', Comment = '%';
                }
                field(EntryBy; Rec.EntryBy)
                {
                    ToolTip = 'Specifies the value of the EntryBy field.', Comment = '%';
                }
                field(EntryByName; EntryByName)//alka
                {
                    ApplicationArea = all;
                }
                field(EntryDate; Rec.EntryDate)
                {
                    ToolTip = 'Specifies the value of the EntryDate field.', Comment = '%';
                }
                field(Happay_Name; Rec.Happay_Name)
                {
                    ToolTip = 'Specifies the value of the Happay_Name field.', Comment = '%';
                }
                field(Happay_UserId; Rec.Happay_UserId)
                {
                    ToolTip = 'Specifies the value of the Happay_UserId field.', Comment = '%';
                }
                field(Happay_WalletId; Rec.Happay_WalletId)
                {
                    ToolTip = 'Specifies the value of the Happay_WalletId field.', Comment = '%';
                }
                field(License_No; Rec.License_No)
                {
                    ToolTip = 'Specifies the value of the License_No field.', Comment = '%';
                }
                field(Manual_Driver_Code; Rec.Manual_Driver_Code)
                {
                    ToolTip = 'Specifies the value of the Manual_Driver_Code field.', Comment = '%';
                }
                field("Mobile No"; Rec."Mobile No")
                {
                    ToolTip = 'Specifies the value of the Mobile No field.', Comment = '%';
                }
                field(P_Address; Rec.P_Address)
                {
                    ToolTip = 'Specifies the value of the P_Address field.', Comment = '%';
                }
                field(P_City; Rec.P_City)
                {
                    ToolTip = 'Specifies the value of the P_City field.', Comment = '%';
                }
                field(PcityName; PcityName)
                {
                    ApplicationArea = all;
                }
                field(P_Pincode; Rec.P_Pincode)
                {
                    ToolTip = 'Specifies the value of the P_Pincode field.', Comment = '%';
                }
                field("Payment Mode"; Rec."Payment Mode")
                {
                    ToolTip = 'Specifies the value of the Payment Mode field.', Comment = '%';
                }

                field(PaymentMode; PaymentMode)//alka
                {
                    ApplicationArea = all;
                }

                field(Telno; Rec.Telno)
                {
                    ToolTip = 'Specifies the value of the Telno field.', Comment = '%';
                }
                field("Updated By"; Rec."Updated By")
                {
                    ToolTip = 'Specifies the value of the Updated By field.', Comment = '%';
                }
                field(UpdatedBy; UpdatedBy)
                {
                    ApplicationArea = all;
                }
                field("Updated On"; Rec."Updated On")
                {
                    ToolTip = 'Specifies the value of the Updated On field.', Comment = '%';
                }
                field(ZROCardNumber; Rec.ZROCardNumber)
                {
                    ToolTip = 'Specifies the value of the ZROCardNumber field.', Comment = '%';
                }
                field(ZROPhoneNumber; Rec.ZROPhoneNumber)
                {
                    ToolTip = 'Specifies the value of the ZROPhoneNumber field.', Comment = '%';
                }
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
        Rec_SubCity.SetRange(SubCityID, Rec.C_City);
        if Rec_SubCity.FindFirst() then begin
            if (Rec.C_City <> '0') and (Rec.C_City <> '') then
                CityName := Rec_SubCity."City Name";
        end;

        PcityName := '';
        Rec_SubCity.Reset();
        Rec_SubCity.SetRange(SubCityID, Rec.P_City);
        if Rec_SubCity.FindFirst() then begin
            if (Rec.P_City <> '0') and (Rec.P_City <> '') then
                PcityName := Rec_SubCity."City Name";
        end;

        DriverLocation := '';
        Rec_Loc.Reset();
        if (Rec."Driver Location" <> '0') and (Rec."Driver Location" <> '') then
            Evaluate(locId, Rec."Driver Location");
        Rec_Loc.SetRange("Loc Id", locId);
        if Rec_Loc.FindFirst() then begin
            if (Rec."Driver Location" <> '0') and (Rec."Driver Location" <> '') then
                DriverLocation := Rec_Loc.Name;
        end;

        PaymentMode := '';
        Rec_GenralMaster.Reset();
        if (Rec."Payment Mode" <> '0') and (Rec."Payment Mode" <> '') then
            Evaluate(PaymentId, Rec."Payment Mode");
        Rec_GenralMaster.SetRange("Gen ID", PaymentId);
        if Rec_GenralMaster.FindFirst() then begin
            if (Rec."Payment Mode" <> '0') and (Rec."Payment Mode" <> '') then
                PaymentMode := Rec_GenralMaster."Code Description";
        end;

        UpdatedBy := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec."Updated By");
        if Rec_userMaster.FindFirst() then begin
            UpdatedBy := Rec_userMaster.Name;
        end;
        EntryByName := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec.EntryBy);
        if Rec_userMaster.FindFirst() then begin
            EntryByName := Rec_userMaster.Name;
        end;

    end;

    var
        CityName: Text[100];
        Rec_SubCity: Record "Sub City";
        DriverLocation: Text[100];
        Rec_Loc: Record Location;
        PaymentMode: Text[100];
        Rec_GenralMaster: Record "General Master";
        UpdatedBy: Text[100];
        EntryByName: Text[100];
        Rec_userMaster: Record "User Master";
        PcityName: Text[100];
}




