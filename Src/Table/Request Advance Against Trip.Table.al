table 50037 "Request Advance Against Trip"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Srno"; Integer) { }
        field(2; "TripId"; Code[50]) { }
        field(3; "AdvanceToDriversDate"; Date) { }
        field(4; "BranchId"; Code[20]) { }
        field(5; "ZoneId"; Code[20]) { }
        field(6; "VehicleId"; Code[20]) { }
        field(7; "LrNo"; Code[50]) { }
        field(8; "FromCityId"; Code[20]) { }
        field(9; "ToCityId"; Code[20]) { }
        field(10; "KmDistance"; Decimal) { }
        field(11; "DieselLtr"; Decimal) { }
        field(12; "DieselRate"; Decimal) { }
        field(13; "Rate"; Decimal) { }
        field(14; "IsBalance"; Boolean) { }
        field(15; "TollTaxAmount"; Decimal) { }
        field(16; "TotalAdvanceContract"; Decimal) { }
        field(17; "CashContract"; Decimal) { }
        field(18; "Advance"; Decimal) { }
        field(19; "ChallanExp"; Decimal) { }
        field(20; "BorderExp"; Decimal) { }
        field(21; "FoodExp"; Decimal) { }
        field(22; "LoadingExp"; Decimal) { }
        field(23; "UnloadingExp"; Decimal) { }
        field(24; "OverloadingChallan"; Decimal) { }
        field(25; "ParkingExp"; Decimal) { }
        field(26; "KantaExp"; Decimal) { }
        field(27; "Police"; Decimal) { }
        field(28; "BihuChanda"; Decimal) { }
        field(29; "TollTax"; Decimal) { }
        field(30; "GuideCharges"; Decimal) { }
        field(31; "Danda"; Decimal) { }
        field(32; "RunExtraKm"; Decimal) { }
        field(33; "DelhiGreenTax"; Decimal) { }
        field(34; "OtherExp"; Decimal) { }
        field(35; "EnrouteLegalExp"; Decimal) { }
        field(36; "Extra"; Decimal) { }
        field(37; "Total"; Decimal) { }
        field(38; "DieselByFuelSlip"; Decimal) { }
        field(39; "DieselSlipNo"; Code[50]) { }
        field(40; "VendorId"; Code[50]) { }
        field(41; "TopayRecoverableOnDelivery"; Decimal) { }
        field(42; "TripAdvanceAdjustment"; Decimal) { }
        field(43; "CardPayment"; Decimal) { }
        field(44; "Remarks"; Text[250]) { }
        field(45; "ApprovedByBranch"; Code[20]) { }
        field(46; "ApprovedOnBranch"; Date) { }
        field(47; "CardApprovedBy"; Code[20]) { }
        field(48; "CardApprovedOn"; Date) { }
        field(49; "RequestBy"; Code[20]) { }
        field(50; "BatchId"; Code[20]) { }
        field(51; "TransferDate"; Date) { }
        field(52; "DriverMobile"; Text[20]) { }
        field(53; "CurrentBranch"; Code[20]) { }
        field(54; "Cancelled"; Boolean) { }
        field(55; "TollBalance"; Decimal) { }
        field(56; "AdvanceFor"; Text[50]) { }
        field(57; "PRQNo"; Code[20]) { }
        field(58; "RateType"; Text[30]) { }
        field(59; "Munsiyana"; Decimal) { }
        field(60; "IsAdjustCashContract"; Boolean) { }
        field(61; "AdjustCashContract"; Decimal) { }
        field(62; "PaidAmount"; Decimal) { }
        field(63; "PayType"; Text[30]) { }
        field(64; "ExtraDiesel"; Decimal) { }
        field(65; "IsAdjustedExtraDiesel"; Boolean) { }
        field(66; "AdjustExtraDiesel"; Decimal) { }
        field(67; "ExtraDieselLtr"; Decimal) { }
        field(68; "ExtraKM"; Decimal) { }
        field(69; "RouteExtraDieselAdjustmentRemarks"; Text[250]) { }
        field(70; "FuelCompany"; Text[100]) { }
        field(71; "DieselAverage"; Decimal) { }
        field(72; "HappyStatus"; Text[30]) { }
        field(73; "TransactionId"; Code[50]) { }
        field(74; "DieselDiffAdjustment"; Decimal) { }
        field(75; "CashDiffAdjustment"; Decimal) { }
        field(76; "TotalAmount"; Decimal) { }
        field(77; "TotalAmountWithGST"; Decimal) { }
        field(78; "DEF_IGST"; Decimal) { }
        field(79; "DEF_CGST"; Decimal) { }
        field(80; "DEF_SGST"; Decimal) { }
        field(81; "SupplierName"; Text[100]) { }
        field(82; "GSTIN"; Text[15]) { }
        field(83; "SupplierInvoiceNumber"; Code[50]) { }
        field(84; "SupplierInvoiceDate"; Date) { }
        field(85; "SupplierState"; Text[50]) { }
        field(86; "AdditionalDieselAmt"; Decimal) { }
        field(87; "DieselTransfer"; Decimal) { }
        field(88; "EntryBy"; Code[20]) { }
        field(89; "EntryDate"; Date) { }
        field(90; "UpdatedBy"; Code[20]) { }
        field(91; "UpdatedOn"; Date) { }
        field(92; "DriverName"; Text[100]) { }
        field(93; "WalletType"; Text[30]) { }
    }

    keys
    {
        key(PK; "TripId")
        {
            Clustered = true;
        }
    }
}