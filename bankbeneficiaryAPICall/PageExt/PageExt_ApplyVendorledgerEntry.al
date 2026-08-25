pageextension 70011 AppliedVendorEntryPageExt extends "Apply Vendor Entries"
{
    layout
    {
        // Add changes to page layout here
        // modify("Amount to Apply")
        // {
        //     trigger OnAfterValidate()
        //     var
        //         TotalAppliedAmount: Decimal;
        //         PaymentAmount: Decimal;
        //     begin
        //         TotalAppliedAmount := CalculateTotalAppliedAmount();

        //         PaymentAmount := GetPaymentVoucherAmount();
        //         if PaymentAmount > TotalAppliedAmount then
        //             Error('The total applied amount cannot be greater than the entered payment voucher amount.');
        //     end;
        // }
    }

    actions
    {
        // Add changes to page actions here
    }
    local procedure CalculateTotalAppliedAmount(): Decimal
    var
        VendorLedgerEntry: Record "Vendor Ledger Entry";
        TotalAmount: Decimal;
    begin

        VendorLedgerEntry.SetRange("Vendor No.", Rec."Vendor No.");
        VendorLedgerEntry.SetRange(open, true);
        // VendorLedgerEntry.SetRange("Applies-to ID", '<>%1', '');
        if VendorLedgerEntry.FindSet() then
            if VendorLedgerEntry."Applies-to ID" <> '' then begin
                TotalAmount := 0;
                repeat
                    TotalAmount += abs(VendorLedgerEntry."Amount to Apply");
                until VendorLedgerEntry.Next() = 0;

                exit(TotalAmount);
            end;
    end;

    local procedure GetPaymentVoucherAmount(): Decimal
    var
        GenJournalLine: Record "Gen. Journal Line";
        PaymentAmount: Decimal;
    begin
        GenJournalLine.SetRange("Account No.", Rec."Vendor No.");
        // GenJournalLine.SetRange("Applies-to ID", Rec."Applies-to ID");
        if GenJournalLine.FindSet() then
            PaymentAmount := GenJournalLine.Amount;

        exit(PaymentAmount);
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        TotalAppliedAmount: Decimal;
        PaymentAmount: Decimal;
        VendorLedgerEntry: Record "Vendor Ledger Entry";
    begin
        VendorLedgerEntry.SetRange("Vendor No.", Rec."Vendor No.");
        VendorLedgerEntry.SetRange(open, true);
        // VendorLedgerEntry.SetRange("Applies-to ID", '<>%1', '');
        if VendorLedgerEntry.FindSet() then
            if VendorLedgerEntry."Applies-to ID" <> '' then begin
                TotalAppliedAmount := CalculateTotalAppliedAmount();

                PaymentAmount := GetPaymentVoucherAmount();
                if PaymentAmount > TotalAppliedAmount then begin
                    Error('The total applied amount cannot be greater than the entered payment voucher amount.');
                    exit(false);
                end;
                exit(true);
            end;
    end;

    var
        myInt: Integer;
}