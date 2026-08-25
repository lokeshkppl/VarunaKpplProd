codeunit 70200 "Base Events N"
{
    [EventSubscriber(ObjectType::Table, Database::"Bank Acc. Reconciliation", OnBeforeMatchSingle, '', false, false)]

    local procedure OnBeforeMatchSingle(var BankAccReconciliation: Record "Bank Acc. Reconciliation"; DateRange: Integer; var IsHandled: Boolean)
    var
        MatchBankRecoLine: Codeunit 70017;
    begin
        IsHandled := true;
        MatchBankRecoLine.BankAccReconciliationAutoMatch(BankAccReconciliation, DateRange);
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Bank Acc. Reconciliation Post", OnCloseBankAccLedgEntryOnBeforeBankAccLedgEntryModify, '', false, false)]
    local procedure "Bank Acc. Reconciliation Post_OnCloseBankAccLedgEntryOnBeforeBankAccLedgEntryModify"(var BankAccountLedgerEntry: Record "Bank Account Ledger Entry"; BankAccReconciliationLine: Record "Bank Acc. Reconciliation Line")
    var
        CustomerledEntry: Record "Cust. Ledger Entry";
        VendorledEntry: Record "Vendor Ledger Entry";
    begin
        BankAccountLedgerEntry."Bank Clearing Date" := BankAccReconciliationLine."Bank Clearing Date";
        // BankAccountLedgerEntry."StgCheque NO." := BankAccReconciliationLine."UTR No."; // AB 010726
        BankAccountLedgerEntry."Cheque No." := BankAccReconciliationLine."Check No.";
        // BankAccountLedgerEntry."StgCheque NO." := BankAccReconciliationLine."StgCheque NO."; //KPPL-S-2511023
        CustomerledEntry.SetRange("Document No.", BankAccountLedgerEntry."Document No.");
        if CustomerledEntry.FindFirst() then begin
            CustomerledEntry."Bank Clearing Date" := BankAccountLedgerEntry."Bank Clearing Date";
            CustomerledEntry."StgCheque NO." := BankAccountLedgerEntry."StgCheque NO."; //KPPL-S-2511023
            CustomerledEntry.Modify(false);
        end;

        VendorledEntry.SetRange("Document No.", BankAccountLedgerEntry."Document No.");
        if VendorledEntry.FindFirst() then begin
            VendorledEntry."Bank Clearing Date" := BankAccountLedgerEntry."Bank Clearing Date";
            VendorledEntry."StgCheque NO." := BankAccountLedgerEntry."StgCheque NO."; // KPPL-S-2511023
            VendorledEntry.Modify(false);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Ledger Entry Matching Buffer", OnBeforeInsertFromBankAccountLedgerEntry, '', false, false)]
    local procedure "Ledger Entry Matching Buffer_OnBeforeInsertFromBankAccountLedgerEntry"(var LedgerEntryMatchingBuffer: Record "Ledger Entry Matching Buffer"; BankAccountLedgerEntry: Record "Bank Account Ledger Entry")

    begin
        LedgerEntryMatchingBuffer."UTR No" := BankAccountLedgerEntry."UTR No.";
        LedgerEntryMatchingBuffer."StgCheque NO." := BankAccountLedgerEntry."StgCheque NO.";
        // if LedgerEntryMatchingBuffer."UTR No" <> '' then
        //     Message('%1 raja', LedgerEntryMatchingBuffer."UTR No");
    end;
}