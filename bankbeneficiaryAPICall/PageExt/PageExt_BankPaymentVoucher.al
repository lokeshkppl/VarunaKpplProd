pageextension 70010 BankPaymentVoucherPageExt extends "Bank Payment Voucher"
{
    layout
    {
        // Add changes to page layout here

        addbefore("Posting Date")
        {
            field(Select; Rec.Select)
            {
                ApplicationArea = all;
                Editable = SelectEditable;
            }
        }
        addafter(Amount)
        {
            field("UTR No."; Rec."UTR No.")
            {
                Caption = 'UTR No.';
                ApplicationArea = all;
            }
        }
        modify("Document Type")
        {
            trigger OnAfterValidate()
            begin
                if Rec."Document Type" = Rec."Document Type"::Payment then
                    FieldEditable := false else
                    FieldEditable := true;
            end;
        }
        modify("Document No.")
        {
            Editable = FieldEditable;
        }

        modify("Amount (LCY)")
        { Visible = false; }

        modify("Debit Amount")
        { Visible = false; }

        modify(Amount)
        {
            // trigger OnBeforeValidate()
            // var
            //     myInt: Integer;
            // begin
            //     if Rec.ap
            // end;
            trigger OnAfterValidate()
            var
                VendorLedgerEntry: Record "Vendor Ledger Entry";
                TotalAmount: Decimal;
                TotalAppliedAmount: Decimal;
            begin

                // VendorLedgerEntry.Reset();
                // VendorLedgerEntry.SetRange("Vendor No.", Rec."Account No.");
                // VendorLedgerEntry.SetRange(Open, true);
                // VendorLedgerEntry.SetFilter("Applies-to ID", Rec."Applies-to ID");
                // if VendorLedgerEntry.FindFirst() then
                //     if VendorLedgerEntry."Applies-to ID" <> '' then begin
                //         //if rec.app
                //         TotalAppliedAmount := CalculateTotalAppliedAmount();
                //         if Rec.Amount > Abs(TotalAppliedAmount) then
                //             Error('The total entered amount cannot be greater than the Applied amount.');
                //     end;

            end;
        }


    }


    actions
    {
        modify(Post)
        {
            trigger OnBeforeAction()
            var
                myInt: Integer;
                GenJourLine: Record 81;
                GLEntry: Record 17;
            begin
                repeat
                    if Rec."Document Type" = Rec."Document Type"::Payment then
                        Rec.TestField("UTR No.");
                    if Rec."Bal. Account Type" = Rec."Bal. Account Type"::"Bank Account" then
                        Rec.TestField("UTR No.");

                    GLEntry.Reset();
                    GLEntry.SetCurrentKey("Document No.");
                    GLEntry.SetRange("Document No.", Rec."Document No.");
                    if GLEntry.FindFirst() then
                        Error('Document no %1 already posted', Rec."Document No.");
                until Rec.Next() = 0;


            end;
        }
        modify(Preview)
        {
            trigger OnBeforeAction()
            var
                myInt: Integer;
                GenJourLine: Record 81;
                GLEntry: Record 17;
            begin
                repeat
                    if Rec."Document Type" = Rec."Document Type"::Payment then
                        Rec.TestField("UTR No.");
                    GLEntry.Reset();
                    GLEntry.SetCurrentKey("Document No.");
                    GLEntry.SetRange("Document No.", Rec."Document No.");
                    if GLEntry.FindFirst() then
                        Error('Document no %1 already posted', Rec."Document No.");
                until Rec.Next() = 0;
            end;
        }
        modify(PostAndPrint)
        {
            trigger OnBeforeAction()
            var
                myInt: Integer;
                GenJourLine: Record 81;
                GLEntry: Record 17;
            begin
                repeat
                    if Rec."Document Type" = Rec."Document Type"::Payment then
                        Rec.TestField("UTR No.");
                    GLEntry.Reset();
                    GLEntry.SetCurrentKey("Document No.");
                    GLEntry.SetRange("Document No.", Rec."Document No.");
                    if GLEntry.FindFirst() then
                        Error('Document no %1 already posted', Rec."Document No.");
                until Rec.Next() = 0;
            end;
        }


        addafter("Bank Charges")
        {
            action("Batch Payment Request Bank")
            {
                Caption = 'Batch Payment Request Bank';
                Visible = true;
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = New;
                Enabled = ActinVisible;
                trigger OnAction()
                var
                    BankPaymnet: Record "Gen. Journal Line";
                    IsShow: Boolean;
                begin
                    BankPaymnet.Reset();
                    BankPaymnet.SetRange(Select, true);
                    BankPaymnet.SetRange(Requested, false);
                    if BankPaymnet.FindSet() then
                        repeat
                            BankPaymnet.TestField("Shortcut Dimension 1 Code");
                            BankPaymnet.TestField("Shortcut Dimension 2 Code");
                            BankPaymnet.Requested := true;
                            BankPaymnet.Modify();
                            IsShow := true;
                        until BankPaymnet.Next() = 0;
                    if IsShow then
                        Message('Payment Requested');
                end;
            }
            action("Push Payment")
            {
                Caption = 'Push Payment';
                Visible = true;
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = New;
                Enabled = ActinVisible;
                trigger OnAction()
                var
                    Recpayvoucher: Record "Gen. Journal Line";
                    NewUiid: Text;
                    benecode: Code[20];
                    maxSno: Integer;
                    finalMaxsno: Integer;
                    Rec_Vend: Record Vendor;
                    ApprovalEntry: Record "Approval Entry";
                begin
                    if Rec."Journal Template Name" = 'VENDBANK' then begin
                        ApprovalEntry.Reset();
                        ApprovalEntry.SetRange("Table ID", 81);
                        ApprovalEntry.SetRange("Record ID to Approve", Rec.RecordId);
                        ApprovalEntry.SetRange("Document Type", ApprovalEntry."Document Type"::Payment);
                        ApprovalEntry.SetRange("Document No.", Rec."Document No.");
                        if not ApprovalEntry.FindFirst() then
                            Error('Please send the document for approval first.');
                    end;

                    ApprovalEntry.Reset();
                    ApprovalEntry.SetRange("Table ID", 81);
                    ApprovalEntry.SetRange("Record ID to Approve", Rec.RecordId);
                    ApprovalEntry.SetRange("Document Type", ApprovalEntry."Document Type"::Payment);
                    ApprovalEntry.SetRange("Document No.", Rec."Document No.");
                    ApprovalEntry.SetFilter(Status, '%1|%2|%3|%4',
                        ApprovalEntry.Status::Open,
                        ApprovalEntry.Status::Created, ApprovalEntry.Status::Canceled, ApprovalEntry.Status::Rejected);
                    if ApprovalEntry.FindFirst() then
                        Error('Document should be Approved.');

                    if Rec."Account Type" = Rec."Account Type"::Vendor then begin
                        // if Rec."Payment Released" then // AB 050426
                        //     Error('Payment already released');
                        Rec_Vend.Reset();
                        Rec_Vend.SetRange("No.", Rec."Account No.");
                        if Rec_Vend.FindFirst() then
                            if Rec_Vend."Ben Vendor Status" = true then begin
                                if APIResponseTable.FindLast() then
                                    maxSno := APIResponseTable."S No."
                                else
                                    maxSno := 0;
                                APIResponseTable."S No." := MaxSNo + 1;
                                finalMaxsno := maxSno + 1;
                                NewUiid := Rec."Document No.";
                                if not APIResponseTable.Get(finalMaxsno) then begin
                                    APIResponseTable.RequestUUID := NewUiid;
                                    APIResponseTable.VendorNo := Rec."Account No.";
                                    APIResponseTable."Document No." := Rec."Document No.";
                                    APIResponseTable.Insert();
                                    Commit();
                                    FundtransferAPI.BuildTransferPaymentRequest(NewUiid, Rec."Document No.", Rec);
                                end;
                            end else
                                Message('Please Register beneficiary for this Vendor');
                    end else
                        Message('Fund tranfer can be Done for only Vendor Payments');
                end;

            }
            action("GET UTR No.")
            {
                Visible = true;
                Promoted = true;
                PromotedCategory = New;
                ApplicationArea = all;
                Enabled = ActinVisible;
                trigger OnAction()
                var
                    Recpayvoucher: Record "Gen. Journal Line";
                    NewUiid: Text;
                begin
                    if Rec."Account Type" = Rec."Account Type"::Vendor then begin
                        APIResponseTable.SetRange(VendorNo, Rec."Account No.");
                        APIResponseTable.SetRange("Document No.", Rec."Document No.");
                        if APIResponseTable.FindLast() then begin
                            if APIResponseTable.Status = 'Success' then begin
                                NewUiid := Rec."Document No.";
                                getstatusCodeunit.CreateJsonBodyforStatus(Rec."Document No.", NewUiid)
                            end;
                        end;
                    end;

                end;
            }
        }
    }


    local procedure CalculateTotalAppliedAmount(): Decimal
    var
        VendorLedgerEntry: Record "Vendor Ledger Entry";
        TotalAmount: Decimal;
    begin
        VendorLedgerEntry.Reset();
        VendorLedgerEntry.SetRange("Vendor No.", Rec."Account No.");
        VendorLedgerEntry.SetRange(Open, true);
        VendorLedgerEntry.SetFilter("Applies-to ID", Rec."Applies-to ID");
        if VendorLedgerEntry.FindFirst() then
            if VendorLedgerEntry."Applies-to ID" <> '' then begin
                TotalAmount := 0;
                repeat
                    TotalAmount += Abs(VendorLedgerEntry."Amount to Apply");
                until VendorLedgerEntry.Next() = 0;
                exit(TotalAmount);
            end;
        // exit(TotalAmount);

    end;


    var
        APIResponseTable: record "API Repsonse Record";
        FundtransferAPI: Codeunit "Fund Transfer API codeunit";
        BeneEnquiryCodeunit: Codeunit BeneEnquiryCodeunit;
        getstatusCodeunit: Codeunit "Get Status API Codeunit";
        bankledger: Record "Bank Account Ledger Entry";
        genlinerec: record "Gen. Journal Line";
        UserSetup: Record "User Setup";
        ActinVisible: Boolean;
        FieldEditable: Boolean;
        SelectEditable: Boolean;

    trigger OnOpenPage()
    var
        BankPaymnet: Record "Gen. Journal Line";
    begin
        if UserSetup.Get(UserId) and UserSetup."Payment Permission" then
            ActinVisible := true else
            ActinVisible := false;
        Rec.SetRange(Requested, false);

    end;

    trigger OnAfterGetCurrRecord()
    begin
        if Rec."Document Type" = Rec."Document Type"::Payment then
            FieldEditable := false else
            FieldEditable := true;

        if UserSetup.Get(UserId) and UserSetup."Payment Permission" then
            SelectEditable := true else
            SelectEditable := false;
    end;

    trigger OnClosePage()
    begin
        if UserSetup.Get(UserId) and UserSetup."Payment Permission" then
            ActinVisible := true else
            ActinVisible := false;
    end;
}