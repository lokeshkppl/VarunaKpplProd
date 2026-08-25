page 50007 Stg_VIL_Mst_VehicleMaster
{
    ApplicationArea = All;
    Caption = 'Stg_VIL_Mst_VehicleMaster';
    PageType = List;
    SourceTable = Stg_VIL_Mst_VehicleMaster;
    UsageCategory = Lists;

    DeleteAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Vehicle_Id"; Rec.Vehicle_Id)
                {
                    ToolTip = 'Specifies the value of the Vehicle TypeId field.', Comment = '%';
                }

                field(Vehicle_TypeId; Rec.Vehicle_TypeId)
                {
                    ApplicationArea = all;
                    Caption = 'Vehicle_Type';
                }
                // field(VehTypeName; VehTypeName)//alka
                // {
                //     ApplicationArea = all;
                //     Visible = false;
                // }
                field(Vendor_Own; Rec.Vendor_Own)
                {
                    ToolTip = 'Specifies the value of the Vendor_Own field.', Comment = '%';
                }
                field(ACTIVEFLAG; Rec.ACTIVEFLAG)
                {
                    ToolTip = 'Specifies the value of the ACTIVEFLAG field.', Comment = '%';
                }
                field(ConrtlbranchId; Rec.ConrtlbranchId)
                {
                    ToolTip = 'Specifies the value of the ConrtlbranchId field.', Comment = '%';
                }

                field(ConrtlbranchName; ConrtlbranchName)//alka
                {
                    ApplicationArea = all;
                }
                field(VEHNO; Rec.VEHNO)
                {
                    ToolTip = 'Specifies the value of the VEHNO field.', Comment = '%';
                }
                field(Veh_HUB; Rec.Veh_HUB)
                {
                    ToolTip = 'Specifies the value of the Veh_HUB field.', Comment = '%';
                }
                field(Veh_HUBName; Veh_HUBName)//alka
                {
                    ApplicationArea = all;
                }
                field(Veh_Manuf_Year; Rec.Veh_Manuf_Year)
                {
                    ToolTip = 'Specifies the value of the Veh_Manuf_Year field.', Comment = '%';
                }
                field("Vehicle Model"; Rec."Vehicle Model")
                {
                    ToolTip = 'Specifies the value of the Vehicle Model field.', Comment = '%';
                }
                field("Vehicle Size"; Rec."Vehicle Size")
                {
                    ToolTip = 'Specifies the value of the Vehicle Size field.', Comment = '%';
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
                field(Error; Rec.Error)
                {
                    ApplicationArea = all;
                }
                field("Error Message"; Rec."Error Message")
                {
                    ApplicationArea = all;
                }
                field("Dim Created"; Rec."Dim Created")
                {
                    ApplicationArea = all;
                }
                field("Dim No."; Rec."Dim No.")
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
                    Integration.ProcessVehicleTransaction();
                    //Integration.CreateVehicleMaster();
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
                    Stg_VIL_Mst_VehicleMaster: Record Stg_VIL_Mst_VehicleMaster;
                begin
                    CurrPage.SetSelectionFilter(Stg_VIL_Mst_VehicleMaster);
                    if Stg_VIL_Mst_VehicleMaster.FindSet() then begin
                        repeat
                            if Stg_VIL_Mst_VehicleMaster."Dim Created" then
                                Error('Reprocessing is not possible once the Dimension has been Created.');
                            if not Stg_VIL_Mst_VehicleMaster.Error then
                                Error('Please process the entries first.');
                            Stg_VIL_Mst_VehicleMaster.Error := false;
                            Stg_VIL_Mst_VehicleMaster."Error Message" := '';
                            Stg_VIL_Mst_VehicleMaster.Modify();
                        until Stg_VIL_Mst_VehicleMaster.Next() = 0;
                        Integration.ProcessVehicleTransaction();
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
        VehId: Integer;
    begin

        ConrtlbranchName := '';
        Rec_Loc.Reset();
        if (Rec.ConrtlbranchId <> '0') and (Rec.ConrtlbranchId <> '') then
            Evaluate(locId, Rec.ConrtlbranchId);
        Rec_Loc.SetRange("Loc Id", locId);
        if Rec_Loc.FindFirst() then begin
            if (Rec.ConrtlbranchId <> '0') and (Rec.ConrtlbranchId <> '') then
                ConrtlbranchName := Rec_Loc.Name;
        end;

        Veh_HUBName := '';
        Rec_Loc.Reset();
        if (Rec.Veh_HUB <> '0') and (Rec.Veh_HUB <> '') then
            Evaluate(VehId, Rec.Veh_HUB);
        Rec_Loc.SetRange("Loc Id", VehId);
        if Rec_Loc.FindFirst() then begin
            if (Rec.Veh_HUB <> '0') and (Rec.Veh_HUB <> '') then
                Veh_HUBName := Rec_Loc.Name;
        end;
        VehTypeName := '';
        Rec_GenralMaster.Reset();
        Rec_GenralMaster.SetRange("Gen ID", Rec.Vehicle_Id);
        if Rec_GenralMaster.FindFirst() then begin
            if Rec.Vehicle_Id <> 0 then
                VehTypeName := Rec_GenralMaster."Code Description";
        end;

        UpdatedBy := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec."Updated By");
        if Rec_userMaster.FindFirst() then begin
            UpdatedBy := Rec_userMaster.Name;
        end;

    end;

    var
        Veh_HUBName: Text[100];
        ConrtlbranchName: Text[100];
        Rec_Loc: Record Location;
        VehTypeName: Text[100];
        Rec_GenralMaster: Record "General Master";
        UpdatedBy: Text[100];
        Rec_userMaster: Record "User Master";
}







