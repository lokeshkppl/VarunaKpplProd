table 50040 "VIL_Trip_Open_Dtl"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "TripId"; Code[50]) { }
        field(2; "VSlipNo"; Code[20]) { }
        field(3; "VSlipDate"; Date) { }
        field(4; "VehicleId"; Code[20]) { }
        field(5; "PreparedBy"; Code[20]) { }
        field(6; "CheckedBy"; Code[20]) { }
        field(7; "ApprovedBy"; Code[20]) { }
        field(8; "AuditedBy"; Code[20]) { }
        field(9; "TripSheetStartLoc"; Text[100]) { }
        field(10; "TripSheetEndLoc"; Text[100]) { }
        field(11; "CloseEntryDate"; Date) { }
        field(12; "TotalSpareExp"; Decimal) { }
        field(13; "FromCityId"; Code[20]) { }
        field(14; "ToCity"; Text[50]) { }
        field(15; "OperCloseDate"; Date) { }
        field(16; "DriverSettleDate"; Date) { }
        field(17; "DivisionId"; Code[20]) { }
        field(18; "Remark"; Text[250]) { }
        field(19; "OperCloseEntryDt"; Date) { }
        field(20; "FinancialCloseEntryDt"; Date) { }
        field(21; "OperCloseBy"; Code[20]) { }
        field(22; "FinanceCloseBy"; Code[20]) { }
        field(23; "CloseEntryBy"; Code[20]) { }
        field(24; "CreatedBy"; Code[20]) { }
        field(25; "CreatedOn"; Date) { }
    }

    keys
    {
        key(PK; "TripId")
        {
            Clustered = true;
        }
    }
}