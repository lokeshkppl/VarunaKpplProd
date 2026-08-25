table 50032 "Trans Data Staging"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Data ID"; Integer) { }
        field(2; "Doc Type ID"; Integer) { }
        field(3; "Doc ID"; Integer) { }
        field(4; "Doc Number"; Text[50]) { }
        field(5; "Doc Date"; Date) { }
        field(6; "Ref Doc Type ID"; Integer) { }
        field(7; "Ref Doc ID"; Integer) { }
        field(8; "Ref Doc No"; Text[50]) { }
        field(9; "Supplier ID"; Text[50]) { }
        field(10; "Supplier Name"; Text[100]) { }
        field(11; "Supplier PAN No"; Text[20]) { }
        field(12; "Supplier Address"; Text[250]) { }
        field(13; "Supplier Bill No"; Text[50]) { }
        field(14; "Supplier Bill Date"; Date) { }
        field(15; "Branch Code"; Text[20]) { }
        field(16; "Store Code"; Text[20]) { }
        field(17; "Store Code Receiver"; Text[20]) { }
        field(18; "Amount"; Decimal) { }
        field(19; "Mode Of Payment"; Text[50]) { }
        field(20; "Staff Imprest Account Code"; Text[50]) { }
        field(21; "Staff Imprest Account Name"; Text[100]) { }
        field(22; "Vehicle No"; Text[50]) { }
        field(23; "Expense Code"; Text[50]) { }
        field(24; "Buyer Code"; Text[50]) { }
        field(25; "Driver Code"; Text[50]) { }
        field(26; "Short Code"; Text[20]) { }
        field(27; "Job Sheet Type"; Text[50]) { }
        field(28; "Entry By"; Text[50]) { }
        field(29; "Debit Code"; Text[50]) { }
        field(30; "Credit Code"; Text[50]) { }
        field(31; "Scrap Value"; Decimal) { }
        field(32; "Is Valid Data"; Boolean) { }
        field(33; "Is Old Data"; Boolean) { }
        field(34; "Received Date"; Date) { }
        field(35; "GST No"; Text[20]) { }
        field(36; "Original Invoice No"; Text[50]) { }
        field(37; "Ref Electronic No"; Text[50]) { }
        field(38; "TDS Group Code"; Text[20]) { }
        field(39; "TDS For"; Text[50]) { }
        field(40; "TDS Rate"; Decimal) { }
        field(41; "TDS Amount"; Decimal) { }
        field(42; "Freight Charge"; Decimal) { }
        field(43; "Other"; Decimal) { }
        field(44; "Account No"; Text[50]) { }
        field(45; "Email"; Text[100]) { }
        field(46; "Beneficiary Bank Name"; Text[100]) { }
        field(47; "IFSC Code"; Text[20]) { }
        field(48; "Vendor Cancel Check File"; Text[250]) { }
        field(49; "TCS Amount"; Decimal) { }
        field(50; "Refurbish Stock Receivable"; Decimal) { }
        field(51; "THC No"; Text[50]) { }
    }

    keys
    {
        key(PK; "Data ID") { Clustered = true; }
    }
}