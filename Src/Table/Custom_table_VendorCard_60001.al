table 60003 NDCvendorrecord
{
    DataClassification = ToBeClassified;
    Caption = 'NDC Vendor Table';

    fields
    {
        field(60001; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            // NotBlank = true;
        }
        field(60002; "NDC as on Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = true;
            trigger OnValidate()
            var
                TotalAmount: Decimal;
            begin
                if ("NDC as on Date" <= 0D) then
                    Error('Please select a valid future date.');

                // Recalculate NDC Amount based on As On Date
                TotalAmount := CalculateVendorLedgerTotal(Rec."Vendor No.", Rec."NDC as on Date");
                Rec."NDC Amount" := TotalAmount;
                Rec."Vendor Balance as on NDC Date" := TotalAmount;
            end;

        }
        field(60003; "NDC Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = true;

        }
        field(60004; "Vendor Balance as on NDC Date"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(60005; "Blob"; Blob)
        {
            DataClassification = ToBeClassified;
        }
        field(60006; "Reason"; Text[250]) { }
    }


    keys
    {
        key("Vendor No."; "Vendor No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        vend: Record Vendor;

    trigger OnInsert()
    var
        ExistingRecord: Record NDCvendorrecord;
    begin
        TestField("Vendor No.");

        // Check if the record already exists for this Vendor
        if ExistingRecord.Get("Vendor No.") then
            Error('A record for this Vendor No. already exists.');

    end;

    trigger OnModify()
    begin


    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

    procedure CalculateVendorLedgerTotal(VendorNo: Code[20]; AsOfDate: Date): Decimal
    var
        VendorLedgerEntry: Record "Vendor Ledger Entry";
        TotalDueAmount: Decimal;
    begin
        TotalDueAmount := 0;

        // Ensure VendorNo is not empty
        if VendorNo = '' then
            exit(0);

        VendorLedgerEntry.SetRange("Vendor No.", VendorNo);
        VendorLedgerEntry.SetRange(Open, true); // Only consider unpaid entries
        VendorLedgerEntry.SetFilter("Due Date", '<=%1', AsOfDate); // Only consider entries due as of the selected date

        // Sum up the "Remaining Amount"
        if VendorLedgerEntry.FindSet() then
            repeat
                VendorLedgerEntry.CalcFields("Remaining Amount");
                TotalDueAmount += VendorLedgerEntry."Remaining Amount";
            until VendorLedgerEntry.Next() = 0;

        exit(TotalDueAmount);
    end;


}