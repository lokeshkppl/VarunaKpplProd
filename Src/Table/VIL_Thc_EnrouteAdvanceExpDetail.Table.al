table 50038 "VIL_Thc_EnrouteAdvExpDetail"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "THCNo"; Code[50]) { }
        field(2; "TrpId"; Code[50]) { }
        field(3; "THCDate"; Date) { }
        field(4; "LoadStatus"; Text[30]) { }
        field(5; "VehicleId"; Code[20]) { }
        field(6; "FromCityId"; Code[20]) { }
        field(7; "ToCityId"; Code[20]) { }
        field(8; "Km"; Decimal) { }
        field(9; "DieselExp"; Decimal) { }
        field(10; "TotalAdvanceContract"; Decimal) { }
        field(11; "CashContract"; Decimal) { }
        field(12; "ChallanExp"; Decimal) { }
        field(13; "FoodExp"; Decimal) { }
        field(14; "LoadingExp"; Decimal) { }
        field(15; "UnloadingExp"; Decimal) { }
        field(16; "MaintenanceExp"; Decimal) { }
        field(17; "ParkingExp"; Decimal) { }
        field(18; "Danda"; Decimal) { }
        field(19; "GreenTax"; Decimal) { }
        field(20; "Extra"; Decimal) { }
        field(21; "OtherExp"; Decimal) { }
        field(22; "TollTax"; Decimal) { }
        field(23; "TollTaxAgainstSlip"; Decimal) { }
        field(24; "Total"; Decimal) { }
        field(25; "Munsiyana"; Decimal) { }
        field(26; "ToPayRecoverableOnDelivery"; Decimal) { }
        field(27; "TripAdvanceAdjustment"; Decimal) { }
        field(28; "RequestSRNo"; Code[20]) { }
        field(29; "IsAccountingCancel"; Boolean) { }
        field(30; "THCAccountingFlag"; Boolean) { }
        field(31; "DieselExpRequestVsSettlementDiff"; Decimal) { }
        field(32; "CashRequestVsSettlementDiff"; Decimal) { }
        field(33; "IsDieselDiffAccountingDone"; Boolean) { }
        field(34; "IsCashDiffAccountingDone"; Boolean) { }
        field(35; "CashPayment"; Decimal) { }
        field(36; "CardPayment"; Decimal) { }
        field(37; "EnrouteLegalExp"; Decimal) { }
        field(38; "CreatedBy"; Code[20]) { }
        field(39; "EntryDate"; Date) { }
        field(40; "DriverCode"; Code[20]) { }
    }

    keys
    {
        key(PK; "THCNo")
        {
            Clustered = true;
        }
    }
}