table 50042 "Vil_TripsheetOilExpDet"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "DataId"; Code[50]) { }
        field(2; "Place"; Text[100]) { }
        field(3; "KMReading"; Decimal) { }
        field(4; "BillNo"; Code[20]) { }
        field(5; "BillDate"; Date) { }
        field(6; "DieselLtr"; Decimal) { }
        field(7; "Amount"; Decimal) { }
        field(8; "THCNo"; Code[50]) { }
        field(9; "Brand"; Text[50]) { }
        field(10; "DieselRate"; Decimal) { }
        field(11; "PetrolPName"; Text[100]) { }
        field(12; "FuelType"; Text[30]) { }
        field(13; "CurrentBranchId"; Code[20]) { }
        field(14; "TripSheetTHC"; Code[50]) { }
        field(15; "FK_BioRequestId"; Code[50]) { }
        field(16; "AdvanceType"; Text[30]) { }
        field(17; "Remark"; Text[250]) { }
        field(18; "THCMappedBy"; Code[20]) { }
        field(19; "EntryDate"; Date) { }
        field(20; "UpdatedBy"; Code[20]) { }
        field(21; "UpdatedOn"; Date) { }
        field(22; "DriverManualCode"; Code[20]) { }
    }

    keys
    {
        key(PK; "DataId")
        {
            Clustered = true;
        }
    }
}