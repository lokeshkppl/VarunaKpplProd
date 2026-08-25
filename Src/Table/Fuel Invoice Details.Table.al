table 50043 "Fuel Invoice Details"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "LineNo"; Integer) { }
        field(2; "Place"; Text[100]) { }
        field(3; "KMReading"; Decimal) { }
        field(4; "VendorInvoiceNo"; Code[50]) { }
        field(5; "VendorInvoiceDate"; Date) { }
        field(6; "DieselLtr"; Decimal) { }
        field(7; "InvoiceAmount"; Decimal) { }
        field(8; "THCNo"; Code[50]) { }
        field(9; "Brand"; Text[50]) { }
        field(10; "DieselRate"; Decimal) { }
        field(11; "VendorCode"; Code[20]) { }
        field(12; "FuelType"; Text[30]) { }
        field(13; "Branch"; Code[20]) { }
        field(14; "TripID"; Code[50]) { }
        field(15; "RequestID"; Code[50]) { }
        field(16; "AdvanceType"; Text[30]) { }
        field(17; "Remark"; Text[250]) { }
        field(18; "UserID"; Code[20]) { }
        field(19; "EntryDate"; Date) { }
        field(20; "UpdatedBy"; Code[20]) { }
        field(21; "UpdatedOn"; Date) { }
        field(22; "DriverManualCode"; Code[20]) { }
    }

    keys
    {
        key(PK; "LineNo", "TripID")
        {
            Clustered = true;
        }
    }
}