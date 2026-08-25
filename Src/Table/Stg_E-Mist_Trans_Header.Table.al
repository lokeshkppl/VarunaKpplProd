table 50033 "Staging_E-mist_Trans_Header"
{
    DataClassification = ToBeClassified;
    LookupPageId = "Staging_E-mist_Trans_Header";
    DrillDownPageId = "Staging_E-mist_Trans_Header";

    fields
    {
        field(1; "Entry No."; Integer) { }
        field(2; "Doc Type"; Code[20])
        {
            trigger OnValidate()
            begin
                if not ("Doc Type" in ['587', '619', '1001', '705', '643', '620', '588', '997', '620B', '620A']) then
                    Error('Document Type %1 is not allowed.', "Doc Type");

            end;
        }
        field(3; "Doc ID"; Integer) { }
        field(4; "Document No."; Text[20]) { }
        field(5; "Posting Date"; Date) { }
        field(6; "Apply to Doc Type"; Text[50]) { }
        field(7; "Ref Doc ID"; Integer) { }
        field(8; "Apply to Doc No."; Text[50]) { }
        field(9; "Vendor No."; Text[50]) { }
        field(10; "Vendor Name"; Text[100]) { }
        field(11; "Vend PAN No."; Text[20]) { }
        field(12; "Vend Address"; Text[250]) { }
        field(13; "Vendor Invoice No."; Text[35]) { }
        field(14; "Vend Inv Date"; Date) { }
        field(15; "Branch Code"; Text[20]) { }
        field(16; "Location Code"; Text[20]) { }
        field(17; "Location Code (Recepient)"; Text[20]) { } // Handle the duplicate if needed.
        field(18; "Amount"; Decimal) { }
        field(19; "Payment Method"; Text[50]) { }
        field(20; "Employee Code"; Text[50]) { }
        field(21; "Emp Name"; Text[100]) { }
        field(22; "Vehicle No."; Text[50]) { }
        field(23; "Expense G/L"; Text[50]) { }
        field(24; "Vendor No. (Repeated)"; Text[50]) { } // Handle the duplicate if needed.
        field(25; "Driver No."; Text[50]) { }
        field(26; "Not Required 1"; Text[50]) { ObsoleteState = Pending; } // Marked as not required.
        field(27; "Not Required 2"; Text[50]) { ObsoleteState = Pending; } // Marked as not required.
        field(28; "Users"; Text[50]) { }
        field(29; "Not Required 3"; Text[50]) { ObsoleteState = Pending; } // Marked as not required.
        field(30; "Not Required 4"; Text[50]) { ObsoleteState = Pending; } // Marked as not required.
        field(31; "Scrap Amount"; Decimal) { }
        field(32; "Not Required 5"; Text[50]) { ObsoleteState = Pending; } // Marked as not required.
        field(33; "Not Required 6"; Text[50]) { ObsoleteState = Pending; } // Marked as not required.
        field(34; "Receiving Date"; Date) { }
        field(35; "Vendor GSTN No."; Text[20]) { }
        field(36; "Original Invoice No."; Text[50]) { }
        field(37; "Ref Electronic No."; Text[50]) { }
        field(38; "TDS Section"; Text[20]) { }
        field(39; "TDS For"; Text[50]) { }
        field(40; "TDS %"; Decimal) { }
        field(41; "TDS Amount"; Decimal) { }
        field(42; "Freight Amount"; Decimal) { }
        field(43; "Other Amount"; Decimal) { }
        field(44; "Vendor/Emp Bank Account No."; Text[50]) { }
        field(45; "Vendor/Employee Email"; Text[100]) { }
        field(46; "Vendor/Employee Bank Name"; Text[100]) { }
        field(47; "Vendor/Employee IFSC Code"; Text[20]) { }
        field(48; "Vendor Cancel Check File"; Text[250]) { }
        field(49; "TCS Amount"; Decimal) { }
        field(50; "Refurbish Amount"; Decimal) { }
        field(51; "THC No."; Text[50]) { }
        field(52; Error; Boolean)
        {
        }
        field(53; "Error Message"; Text[1024])
        {
        }
        field(54; "Doc Created"; Boolean) { }
        field(55; "Doc No."; Code[20]) { }
        field(56; vendorAddressId; Code[10])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Document No.", "Doc Type") { Clustered = true; }
    }
}