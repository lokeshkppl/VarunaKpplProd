codeunit 50080 EventSubscriber
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Page Management", 'OnBeforeGetConditionalCardPageID', '', false, false)]
    local procedure OnBeforeGetConditionalCardPageID(RecRef: RecordRef; var CardPageID: Integer; var IsHandled: Boolean);
    begin
        if RecRef.Number = DATABASE::"Purchase Requisition Header" then begin
            CardPageID := PAGE::"Purchase Requisition";
            IsHandled := true;
        end;
        if RecRef.Number = DATABASE::"G/L Budget Entry" then begin
            CardPageID := PAGE::"G/L Budget Entries";
            IsHandled := true;
        end;
    end;


    [EventSubscriber(ObjectType::Table, Database::"Purch. Inv. Line", OnAfterInitFromPurchLine, '', false, false)]
    local procedure "Purch. Inv. Line_OnAfterInitFromPurchLine"(PurchInvHeader: Record "Purch. Inv. Header"; PurchLine: Record "Purchase Line"; var PurchInvLine: Record "Purch. Inv. Line")
    var
        RecRemaningAmtGL: Record 50027;
        RecRemaningAmtGL2: Record 50027;
        PurReqLines: Record "Purchase Requisition Line";
        PurReqHeader: Record "Purchase Requisition Header";
        PurchaseHeader: Record "Purchase Header";
        GLAccount: Record "G/L Account";
        GLAccountNo: Code[20];
        FixedAsset: Record "Fixed Asset";
        FAPostingGrop: Record "FA Posting Group";
    begin
        RecRemaningAmtGL2.SetRange("Document No.", PurchLine."Document No.");
        RecRemaningAmtGL2.SetRange("Document Type", RecRemaningAmtGL2."Document Type"::Pre);
        RecRemaningAmtGL2.SetRange("Line No.", PurchLine."Line No.");
        if RecRemaningAmtGL2.FindSet() then
            RecRemaningAmtGL2.DeleteAll();

        if PurReqHeader.Get(PurchaseHeader."Requisition No.") then;

        if PurchaseHeader.get(PurchaseHeader."Document Type"::Order, PurchLine."Document No.") then begin
            if PurReqHeader.Get(PurchaseHeader."Requisition No.") then begin
                PurReqHeader.Status := PurReqHeader.Status::Closed;
                // AB 200226 
                // PurReqLines.SetRange("Document No.", PurReqHeader."No.");
                // if PurReqLines.FindSet() then
                //     PurReqLines.ModifyAll(Status, PurReqLines.Status::Closed);
                PurReqHeader.Modify();
            end;
        end;
        // if PurchInvLine.Reimbursable = PurchInvLine.Reimbursable::No then begin
        case PurchInvLine.Type of
            PurchInvLine.Type::"G/L Account":
                GLAccountNo := PurchInvLine."No.";
            PurchInvLine.Type::"Fixed Asset":
                begin
                    FixedAsset.Get(PurchInvLine."No.");
                    FAPostingGrop.Get(FixedAsset."FA Posting Group");
                    GLAccountNo := FAPostingGrop."Acquisition Cost Account";
                end;
        end;

        if GLAccount.Get(GLAccountNo) and not GLAccount."Exclude From Approval" then begin
            RecRemaningAmtGL.Init();
            RecRemaningAmtGL."Document Type" := RecRemaningAmtGL."Document Type"::Post;
            RecRemaningAmtGL."Document No." := PurchInvLine."Document No.";
            RecRemaningAmtGL."Line No." := PurchInvLine."Line No.";
            RecRemaningAmtGL."Gl No." := GLAccountNo;
            RecRemaningAmtGL.Description := PurchInvLine.Description;
            RecRemaningAmtGL.Quantity := PurchInvLine.Quantity;
            RecRemaningAmtGL.Amount := PurchInvLine.Amount;
            RecRemaningAmtGL."Posting Date" := PurchInvLine."Posting Date";
            RecRemaningAmtGL."Shortcut Dimension Code 1" := PurchInvLine."Shortcut Dimension 1 Code";
            RecRemaningAmtGL."Shortcut Dimension Code 2" := PurchInvLine."Shortcut Dimension 2 Code";
            RecRemaningAmtGL."Shortcut Dimension Code 3" := PurchInvLine."Shortcut Dimension 3 Code";
            RecRemaningAmtGL."Budget Type" := Format(PurReqHeader."Budget Type");
            RecRemaningAmtGL.Insert();
        end;
        // end;
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Quote to Order", OnAfterInsertPurchOrderLine, '', false, false)]
    local procedure "Purch.-Quote to Order_OnAfterInsertPurchOrderLine"(var PurchaseQuoteLine: Record "Purchase Line"; var PurchaseOrderLine: Record "Purchase Line")
    var
        RecRemaningAmtGL: Record 50027;
        pPurReqLines: Record "Purchase Requisition Line";
        PurReqHeader: Record "Purchase Requisition Header";
        PurchaseHeader: Record "Purchase Header";
        RecRemaningAmtGL2: Record 50027;
        GLAccount: Record "G/L Account";
    begin
        if PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, PurchaseOrderLine."Document No.") then;

        RecRemaningAmtGL2.SetRange("Document No.", PurchaseHeader."Requisition No.");
        RecRemaningAmtGL2.SetRange("Document Type", RecRemaningAmtGL2."Document Type"::Requistion);
        if RecRemaningAmtGL2.FindSet() then
            RecRemaningAmtGL2.DeleteAll();
        if PurReqHeader.Get(PurchaseHeader."Requisition No.") then;

        pPurReqLines.SetRange("Document No.", PurchaseHeader."Requisition No.");
        pPurReqLines.SetRange("No.", PurchaseOrderLine."No.");
        pPurReqLines.SetRange(Type, pPurReqLines.Type::"G/L Account");
        if pPurReqLines.FindFirst() then begin
            pPurReqLines."Order No." := PurchaseHeader."No.";
            pPurReqLines.Modify();
        end;
        // if PurchaseOrderLine.Reimbursable = PurchaseOrderLine.Reimbursable::No then begin
        if GLAccount.Get(PurchaseOrderLine."No.") and not GLAccount."Exclude From Approval" then begin
            RecRemaningAmtGL.Init();
            RecRemaningAmtGL."Document Type" := RecRemaningAmtGL."Document Type"::Pre;
            RecRemaningAmtGL."Document No." := PurchaseOrderLine."Document No.";
            RecRemaningAmtGL."Line No." := PurchaseOrderLine."Line No.";
            RecRemaningAmtGL."Gl No." := PurchaseOrderLine."No.";
            RecRemaningAmtGL.Description := PurchaseOrderLine.Description;
            RecRemaningAmtGL.Quantity := PurchaseOrderLine.Quantity;
            RecRemaningAmtGL.Amount := PurchaseOrderLine.Amount;
            RecRemaningAmtGL."Posting Date" := PurchaseOrderLine."Posting Date";
            RecRemaningAmtGL."Shortcut Dimension Code 1" := PurchaseOrderLine."Shortcut Dimension 1 Code";
            RecRemaningAmtGL."Shortcut Dimension Code 2" := PurchaseOrderLine."Shortcut Dimension 2 Code";
            RecRemaningAmtGL."Shortcut Dimension Code 3" := PurchaseOrderLine."Shortcut Dimension 3 Code";
            RecRemaningAmtGL."Budget Type" := Format(PurReqHeader."Budget Type");
            RecRemaningAmtGL.Insert();
        end;
        // end;

    end;

    //KPPL-S-2301346
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post (Yes/No)", OnBeforeConfirmPost, '', false, false)]
    // local procedure "Purch.-Post (Yes/No)_OnBeforeConfirmPost"(var PurchaseHeader: Record "Purchase Header"; var HideDialog: Boolean; var IsHandled: Boolean; var DefaultOption: Integer)
    // var
    //     DocumentAttachment: Record "Document Attachment";
    // begin
    //     DocumentAttachment.SetRange("Document Type", DocumentAttachment."Document Type"::Order);
    //     DocumentAttachment.SetRange("Table ID", 38);
    //     DocumentAttachment.SetRange("No.", PurchaseHeader."No.");
    //     if not DocumentAttachment.FindFirst() then
    //         Error('Attachment does not exist');
    // end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnBeforeContactIsNotRelatedToVendorError, '', false, false)]
    local procedure "Purchase Header_OnBeforeContactIsNotRelatedToVendorError"(var Sender: Record "Purchase Header"; Contact: Record Contact; ContactNo: Code[20]; var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeCheckBuyFromVendorNo, '', false, false)]
    local procedure "Purchase Line_OnBeforeCheckBuyFromVendorNo"(PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeCheckPrepmtAmounts, '', false, false)]
    local procedure "Purchase Line_OnBeforeCheckPrepmtAmounts"(var PurchaseLine: Record "Purchase Line"; PurchHeader: Record "Purchase Header"; CurrentFieldNo: Integer; var IsHandled: Boolean; xPurchaseLine: Record "Purchase Line")
    begin
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterCheckBuyFromVendor, '', false, false)]
    local procedure "Purchase Header_OnAfterCheckBuyFromVendor"(var PurchaseHeader: Record "Purchase Header"; xPurchaseHeader: Record "Purchase Header"; Vendor: Record Vendor)
    var
        DocumentAttachment: Record "Document Attachment";
    begin
        // DocumentAttachment.SetRange("Document Type", DocumentAttachment."Document Type"::Quote);
        // DocumentAttachment.SetRange("Table ID", 23);
        // DocumentAttachment.SetRange("No.", PurchaseHeader."Buy-from Vendor No.");
        // if not DocumentAttachment.FindFirst() then
        //     Error('Attachment does not exist');
    end;


    [EventSubscriber(ObjectType::Table, Database::"G/L Entry", OnAfterCopyGLEntryFromGenJnlLine, '', false, false)]
    local procedure "G/L Entry_OnAfterCopyGLEntryFromGenJnlLine"(var GLEntry: Record "G/L Entry"; var GenJournalLine: Record "Gen. Journal Line")
    begin
        GLEntry."vendor Bank Account No" := GenJournalLine."vendor Bank Account No";
        GLEntry."Vendor Ifsc Code" := GenJournalLine."Vendor Ifsc Code";
        GLEntry."Emp Code" := GenJournalLine."Emp Code";
        GLEntry."SECURITY-OTHERS" := GenJournalLine."SECURITY-OTHERS";
        GLEntry."SECURITY-RENT" := GenJournalLine."SECURITY-RENT";
        GLEntry."SECURITY-TELEPHONE" := GenJournalLine."SECURITY-TELEPHONE";
        GLEntry."SECURITY-CUSTOMER" := GenJournalLine."SECURITY-CUSTOMER";
        GLEntry."SECURITY-COURT" := GenJournalLine."SECURITY-COURT";
        GLEntry.PREPAID := GenJournalLine.PREPAID;
        GLEntry.WIP := GenJournalLine.WIP;
        GLEntry."FIN-YEAR" := GenJournalLine."FIN-YEAR";
        GLEntry.FD := GenJournalLine."FD";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Bank Account Ledger Entry", OnAfterCopyFromGenJnlLine, '', false, false)]
    local procedure "Bank Account Ledger Entry_OnAfterCopyFromGenJnlLine"(var BankAccountLedgerEntry: Record "Bank Account Ledger Entry"; GenJournalLine: Record "Gen. Journal Line")
    begin
        BankAccountLedgerEntry."vendor Bank Account No" := GenJournalLine."vendor Bank Account No";
        BankAccountLedgerEntry."Vendor Ifsc Code" := GenJournalLine."Vendor Ifsc Code";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnBeforeUpdatePurchLineAmounts, '', false, false)]
    local procedure "Purchase Header_OnBeforeUpdatePurchLineAmounts"(var PurchaseHeader: Record "Purchase Header"; var xPurchaseHeader: Record "Purchase Header"; CurrentFieldNo: Integer; var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ArchiveManagement, OnGetNextOccurrenceNo, '', false, false)]
    local procedure ArchiveManagement_OnGetNextOccurrenceNo(TableId: Integer; DocType: Option; DocNo: Code[20]; var OccurenceNo: Integer)
    begin


    end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Use Case Event Handling", OnBeforePurchaseUseCaseHandleEvent, '', false, false)]
    // local procedure "Use Case Event Handling_OnBeforePurchaseUseCaseHandleEvent"(var PurchLine: Record "Purchase Line"; var xPurchLine: Record "Purchase Line"; var IsHandled: Boolean)
    // begin
    //     IsHandled := true;
    // end;

    // [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnInitHeaderDefaultsOnBeforeSetVATBusPostingGroup, '', false, false)]
    // local procedure "Purchase Line_OnInitHeaderDefaultsOnBeforeSetVATBusPostingGroup"(var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    // begin
    //     IsHandled := true;
    // end;


    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterCopyBuyFromVendorAddressFieldsFromVendor, '', false, false)]
    local procedure "Purchase Header_OnAfterCopyBuyFromVendorAddressFieldsFromVendor"(var PurchaseHeader: Record "Purchase Header"; BuyFromVendor: Record Vendor)
    var
        PurchaseLine: Record "Purchase Line";
    begin
        PurchaseHeader."GST Order Address State" := '';
        PurchaseHeader."Order Address GST Reg. No." := '';
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        if PurchaseLine.FindSet() then
            repeat
                PurchaseLine."Order Address Code" := PurchaseHeader."Order Address Code";
                PurchaseLine."Buy-From GST Registration No" := PurchaseHeader."Vendor GST Reg. No.";
                PurchaseLine.Modify()
            until PurchaseLine.Next() = 0;
    end;

    // [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnBeforeValidateBuyFromVendorNo, '', false, false)]
    // local procedure "Purchase Header_OnBeforeValidateBuyFromVendorNo"(var PurchaseHeader: Record "Purchase Header"; xPurchaseHeader: Record "Purchase Header"; CallingFieldNo: Integer; var SkipBuyFromContact: Boolean; var IsHandled: Boolean)
    // begin
    //     IsHandled := true;
    // end;
    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnBeforeValidateShortcutDimCode', '', false, false)]
    local procedure ValidateShortcutDimCode(PurchaseHeader: Record "Purchase Header"; var ShortcutDimCode: Code[20])
    var
        DimValueRec: Record "Dimension Value";
        global1: Code[20];
        Global2: Code[20];
    begin
        // Check if the provided Shortcut Dimension Code exists


        // DimValueRec.Reset();
        // DimValueRec.SetRange("Global Dimension No.", 1); // Assuming Global Dimension 1
        // DimValueRec.SetRange("Code", ShortcutDimCode);

        // if not DimValueRec.FindFirst() then
        //     Error('The Shortcut Dimension Code "%1" is not valid.', ShortcutDimCode);


    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnAfterPurchInvLineInsert', '', false, false)]
    local procedure OnAfterPurchInvLineInsert(
     var PurchInvLine: Record "Purch. Inv. Line";
     PurchInvHeader: Record "Purch. Inv. Header";
     PurchLine: Record "Purchase Line";
     ItemLedgShptEntryNo: Integer;
     WhseShip: Boolean;
     WhseReceive: Boolean;
     CommitIsSupressed: Boolean;
     PurchHeader: Record "Purchase Header";
     PurchRcptHeader: Record "Purch. Rcpt. Header";
     TempWhseRcptHeader: Record "Warehouse Receipt Header";
     var ItemJnlPostLine: Codeunit "Item Jnl.-Post Line")
    var
        TransHeader: Record "IBT Trans Header";
        TransLine: Record "IBT Trans Line";
        GSTLedgerEntry: Record "Detailed GST Ledger Entry";
        DetailedGSTLedgerEntry: Record "Detailed GST Ledger Entry";
        HeaderID: Code[20];
        CGSTVal, SGSTVal, IGSTVal : Decimal;
        CGSTPer, SGSTPer, IGSTPer : Decimal;
        varLineNo: Integer;
    begin
        // Ensure IBT processing applies
        // if not PurchInvHeader.IBT then
        //     exit;

        // // 🔹 1. Insert Trans Header if not exists
        // if not TransHeader.Get(PurchInvHeader."No.") then begin
        //     TransHeader.Init();
        //     TransHeader.Validate("Dcument No.", PurchInvHeader."Pre-Assigned No.");
        //     TransHeader.Validate("Posted Invoice No.", PurchInvHeader."No.");
        //     TransHeader.Validate("Posting Date", PurchInvHeader."Posting Date");
        //     TransHeader.Validate("Transfer From", PurchInvHeader."Location Code");
        //     TransHeader.Validate("Transfer To", PurchInvHeader."Loc Rec");
        //     TransHeader.Validate("Project Code", PurchInvHeader."Shortcut Dimension 1 Code");
        //     TransHeader.Insert();
        // end;
        // HeaderID := TransHeader."Dcument No."; // Store Header ID for Lines

        // // 🔹 2. Fetch GST Values
        // Clear(CGSTVal);
        // Clear(IGSTVal);
        // Clear(SGSTVal);

        // GSTLedgerEntry.Reset();
        // GSTLedgerEntry.SetRange("Document No.", PurchInvHeader."No.");
        // GSTLedgerEntry.SetRange("Entry Type", GSTLedgerEntry."Entry Type"::"Initial Entry");
        // if GSTLedgerEntry.FindSet() then
        //     repeat
        //         case GSTLedgerEntry."GST Component Code" of
        //             'CGST':
        //                 CGSTVal += Abs(GSTLedgerEntry."GST Amount");
        //             'SGST', 'UTGST':
        //                 SGSTVal += Abs(GSTLedgerEntry."GST Amount");
        //             'IGST':
        //                 IGSTVal += Abs(GSTLedgerEntry."GST Amount");
        //         end;
        //     until GSTLedgerEntry.Next() = 0;

        // Clear(IGSTPer);
        // Clear(CGSTPer);
        // Clear(SGSTPer);

        // DetailedGSTLedgerEntry.Reset();
        // DetailedGSTLedgerEntry.SetRange("Document No.", PurchInvHeader."No.");
        // DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."Entry Type"::"Initial Entry");
        // if DetailedGSTLedgerEntry.FindSet() then
        //     repeat
        //         case DetailedGSTLedgerEntry."GST Component Code" of
        //             'CGST':
        //                 CGSTPer := DetailedGSTLedgerEntry."GST %";

        //             'SGST', 'UTGST':
        //                 SGSTPer := DetailedGSTLedgerEntry."GST %";
        //             'IGST':
        //                 IGSTPer := DetailedGSTLedgerEntry."GST %";
        //         end;
        //     until DetailedGSTLedgerEntry.Next() = 0;

        // // 🔹 3. Insert IBT Trans Line
        // TransLine.Reset();
        // TransLine.SetRange("Dcument No.", HeaderID);
        // if TransLine.FindLast() then
        //     varLineNo := TransLine."Line No." + 10000
        // else
        //     varLineNo := 10000;

        // TransLine.Init();
        // TransLine.Validate("Dcument No.", HeaderID);
        // TransLine.Validate("Line No.", varLineNo);
        // TransLine.Validate("GL Account No.", PurchInvLine."No.");
        // TransLine.Validate("GL Account Name", PurchInvLine.Description);
        // TransLine.Validate(Qunatity, PurchInvLine.Quantity);
        // TransLine.Validate("Unit Cost", PurchInvLine."Direct Unit Cost");
        // TransLine.Validate(Amount, PurchInvLine.Amount);
        // TransLine.Validate("HSN Code", PurchInvLine."HSN/SAC Code");
        // TransLine.Validate("IGST %", IGSTPer);
        // TransLine.Validate("CGST %", CGSTPer);
        // TransLine.Validate("SGST %", SGSTPer);
        // TransLine.Validate("IGST Amount", IGSTVal);
        // TransLine.Validate("CGST Amount", CGSTVal);
        // TransLine.Validate("SGST Amount", SGSTVal);
        // TransLine.Insert();

        // Debugging Message
        //  Message('Inserted Line: %1, Amount: %2', PurchInvLine."No.", PurchInvLine.Amount);
    end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePostInvPostBuffer', '', false, false)]
    // local procedure TransferCustomField(
    //  var GenJnlLine: Record "Gen. Journal Line";
    //  var InvoicePostBuffer: Record "Invoice Post. Buffer";
    //  var PurchHeader: Record "Purchase Header";
    //  var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line";
    //  PreviewMode: Boolean;
    //  CommitIsSupressed: Boolean;
    //  var GenJnlLineDocNo: Code[20])
    // var
    //     PurchLine: Record "Purchase Line";
    // begin
    //     // Get the related Purchase Line(s)
    //     if PurchLine.Get(PurchHeader."Document Type", PurchHeader."No.") then begin
    //         GenJnlLine."My Custom Field" := PurchLine."My Custom Field";
    //     end;
    // end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnAfterInsertGLEntry', '', false, false)]
    local procedure OnAfterInsertGLEntry(GLEntry: Record "G/L Entry"; GenJnlLine: Record "Gen. Journal Line"; TempGLEntryBuf: Record "G/L Entry" temporary; CalcAddCurrResiduals: Boolean)
    var
        TransHeader: Record "IBT Trans Header";
        TransLine: Record "IBT Trans Line";
        GSTLedgerEntry: Record "Detailed GST Ledger Entry";
        DetailedGSTLedgerEntry: Record "Detailed GST Ledger Entry";
        HeaderID: Code[20];
        CGSTVal, SGSTVal, IGSTVal : Decimal;
        CGSTPer, SGSTPer, IGSTPer : Decimal;
        varLineNo: Integer;
    begin
        // GLEntry.IsGen := GenJnlLine.IsGen;
        // if not GLEntry.IsGen then
        //     exit;
        // if (GLEntry."Source Code" = 'PURCHASES') then begin
        //     // 🔹 1. Insert Trans Header if not exists
        //     if not TransHeader.Get(GLEntry."Document No.") then begin
        //         TransHeader.Init();
        //         TransHeader.Validate("Dcument No.", GLEntry."External Document No.");
        //         //TransHeader.Validate("Posted Invoice No.", GLEntry."Document No.");
        //         TransHeader.Validate("Posting Date", GLEntry."Posting Date");
        //         TransHeader.Validate("Transfer From", GLEntry."Loc To");
        //         TransHeader.Validate("Transfer To", GLEntry."Loc From");
        //         TransHeader.Validate("Project Code", GLEntry."Global Dimension 1 Code");
        //         TransHeader.Insert();
        //     end;
        //     HeaderID := TransHeader."Dcument No."; // Store Header ID for Lines

        //     // 🔹 2. Fetch GST Values
        //     Clear(CGSTVal);
        //     Clear(IGSTVal);
        //     Clear(SGSTVal);

        //     GSTLedgerEntry.Reset();
        //     GSTLedgerEntry.SetRange("Document No.", GLEntry."Document No.");
        //     GSTLedgerEntry.SetRange("Entry Type", GSTLedgerEntry."Entry Type"::"Initial Entry");
        //     if GSTLedgerEntry.FindSet() then
        //         repeat
        //             case GSTLedgerEntry."GST Component Code" of
        //                 'CGST':
        //                     CGSTVal += Abs(GSTLedgerEntry."GST Amount");
        //                 'SGST', 'UTGST':
        //                     SGSTVal += Abs(GSTLedgerEntry."GST Amount");
        //                 'IGST':
        //                     IGSTVal += Abs(GSTLedgerEntry."GST Amount");
        //             end;
        //         until GSTLedgerEntry.Next() = 0;

        //     Clear(IGSTPer);
        //     Clear(CGSTPer);
        //     Clear(SGSTPer);

        //     DetailedGSTLedgerEntry.Reset();
        //     DetailedGSTLedgerEntry.SetRange("Document No.", GLEntry."Document No.");
        //     DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."Entry Type"::"Initial Entry");
        //     if DetailedGSTLedgerEntry.FindSet() then
        //         repeat
        //             case DetailedGSTLedgerEntry."GST Component Code" of
        //                 'CGST':
        //                     CGSTPer := DetailedGSTLedgerEntry."GST %";

        //                 'SGST', 'UTGST':
        //                     SGSTPer := DetailedGSTLedgerEntry."GST %";
        //                 'IGST':
        //                     IGSTPer := DetailedGSTLedgerEntry."GST %";
        //             end;
        //         until DetailedGSTLedgerEntry.Next() = 0;

        //     // 🔹 3. Insert IBT Trans Line
        //     TransLine.Reset();
        //     TransLine.SetRange("Dcument No.", HeaderID);
        //     if TransLine.FindLast() then
        //         varLineNo := TransLine."Line No." + 10000
        //     else
        //         varLineNo := 10000;

        //     TransLine.Init();
        //     TransLine.Validate("Dcument No.", HeaderID);
        //     TransLine.Validate("Line No.", varLineNo);
        //     TransLine.Validate("GL Account No.", GLEntry."G/L Account No.");
        //     TransLine.Validate("GL Account Name", GLEntry.Description);
        //     // TransLine.Validate(Qunatity, GLEntry.Quantity);
        //     //TransLine.Validate("Unit Cost", GLEntry."Direct Unit Cost");
        //     TransLine.Validate(Amount, GLEntry.Amount);
        //     // TransLine.Validate("HSN Code", GLEntry."HSN/SAC Code");
        //     TransLine.Validate("IGST %", IGSTPer);
        //     TransLine.Validate("CGST %", CGSTPer);
        //     TransLine.Validate("SGST %", SGSTPer);
        //     TransLine.Validate("IGST Amount", IGSTVal);
        //     TransLine.Validate("CGST Amount", CGSTVal);
        //     TransLine.Validate("SGST Amount", SGSTVal);
        //     TransLine.Insert();
        // end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePostVendorEntry', '', false, false)]
    local procedure OnBeforePostVendorEntry(var GenJnlLine: Record "Gen. Journal Line"; var PurchHeader: Record "Purchase Header"; var TotalPurchLine: Record "Purchase Line"; var TotalPurchLineLCY: Record "Purchase Line"; PreviewMode: Boolean; CommitIsSupressed: Boolean; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; var IsHandled: Boolean)
    begin
        // GenJnlLine."Location Code" := PurchHeader."Location Code";
        // GenJnlLine."Loc Rec" := PurchHeader."Loc Rec";

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnFillInvoicePostBufferOnAfterInitAmounts', '', false, false)]
    local procedure OnFillInvoicePostBufferOnAfterInitAmounts(PurchHeader: Record "Purchase Header"; var PurchLine: Record "Purchase Line"; var PurchLineACY: Record "Purchase Line"; var TempInvoicePostBuffer: Record "Invoice Post. Buffer" temporary; var InvoicePostBuffer: Record "Invoice Post. Buffer" temporary; var TotalAmount: Decimal; var TotalAmountACY: Decimal);
    begin
        InvoicePostBuffer.IsGen := PurchLine.IsGen;
        InvoicePostBuffer.Location := PurchLine."Location Code";
        InvoicePostBuffer."Loc Rec" := PurchLine."Loc Rec";
        InvoicePostBuffer."Doc Type" := PurchLine."Doc Type";
        InvoicePostBuffer."Vehicle No." := PurchLine."Vehicle No.";
        InvoicePostBuffer."Driver Code" := PurchLine."Driver Code";//alka
        InvoicePostBuffer."Manual Driver Code" := PurchLine."Manual Driver Code";//alka
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPurchRcptLineInsert, '', false, false)]
    local procedure "Purch.-Post_OnAfterPurchRcptLineInsert"(PurchaseLine: Record "Purchase Line"; var PurchRcptLine: Record "Purch. Rcpt. Line"; ItemLedgShptEntryNo: Integer; WhseShip: Boolean; WhseReceive: Boolean; CommitIsSupressed: Boolean; PurchInvHeader: Record "Purch. Inv. Header"; var TempTrackingSpecification: Record "Tracking Specification" temporary; PurchRcptHeader: Record "Purch. Rcpt. Header"; TempWhseRcptHeader: Record "Warehouse Receipt Header"; xPurchLine: Record "Purchase Line"; var TempPurchLineGlobal: Record "Purchase Line" temporary)
    var
        FADepretitatinBook1: Record 5612;
    begin
        if PurchRcptLine.Type = PurchRcptLine.Type::"Fixed Asset" then begin
            FADepretitatinBook1.SetRange("FA No.", PurchRcptLine."No.");
            if FADepretitatinBook1.FindFirst() then begin
                FADepretitatinBook1."Depreciation Starting Date" := PurchRcptLine."Posting Date";
                FADepretitatinBook1.Modify();
            end;
        end;
    end;



    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforeTestPurchLineOthers, '', false, false)]
    local procedure "Purch.-Post_OnBeforeTestPurchLineOthers"(PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;


    [EventSubscriber(ObjectType::Table, Database::"Invoice Post. Buffer", 'OnAfterCopyToGenJnlLine', '', false, false)]
    local procedure OnAfterCopyToGenJnlLine(var GenJnlLine: Record "Gen. Journal Line"; InvoicePostBuffer: Record "Invoice Post. Buffer" temporary);
    begin
        GenJnlLine.IsGen := InvoicePostBuffer.IsGen;
        GenJnlLine."Location Code" := InvoicePostBuffer.Location;
        GenJnlLine."Loc Rec" := InvoicePostBuffer."Loc Rec";
        GenJnlLine."Doc Type" := InvoicePostBuffer."Doc Type";
        // GenJnlLine."Vehicle No." := InvoicePostBuffer."Vehicle No.";
        // GenJnlLine."Manual Driver Code" := InvoicePostBuffer."Manual Driver Code";
        GenJnlLine."FA Sub Class 1" := InvoicePostBuffer."FA Sub Class 1";
        GenJnlLine."FA Sub Class 2" := InvoicePostBuffer."FA Sub Class 2";
        GenJnlLine."Asset Old No." := InvoicePostBuffer."Asset Old No.";
        GenJnlLine."Asset Old Description" := InvoicePostBuffer."Asset Old Description";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Make FA Ledger Entry", OnAfterCopyFromGenJnlLine, '', false, false)]
    local procedure "Make FA Ledger Entry_OnAfterCopyFromGenJnlLine"(var FALedgerEntry: Record "FA Ledger Entry"; GenJournalLine: Record "Gen. Journal Line")
    begin
        FALedgerEntry."FA Sub Class 1" := GenJournalLine."FA Sub Class 1";
        FALedgerEntry."FA Sub Class 2" := GenJournalLine."FA Sub Class 2";
        FALedgerEntry."Asset Old No." := GenJournalLine."Asset Old No.";
        FALedgerEntry."Asset Old Description" := GenJournalLine."Asset Old Description";
    end;



    [EventSubscriber(ObjectType::Table, Database::"G/L Entry", 'OnAfterCopyGLEntryFromGenJnlLine', '', false, false)]
    local procedure OnAfterCopyGLEntryFromGenJnlLine(var GLEntry: Record "G/L Entry"; var GenJournalLine: Record "Gen. Journal Line")
    begin
        GLEntry.IsGen := GenJournalLine.IsGen;
        GLEntry."Loc From" := GenJournalLine."Location Code";
        GLEntry."Loc To" := GenJournalLine."Loc Rec";
        GLEntry."Doc Type" := GenJournalLine."Doc Type";
    end;

    // [EventSubscriber(ObjectType::Table, Database::"Invoice Posting Buffer", 'OnAfterPreparePurchase', '', false, false)]
    // local procedure OnAfterPreparePurchase(var PurchaseLine: Record "Purchase Line"; var InvoicePostingBuffer: Record "Invoice Posting Buffer")
    // begin
    //     InvoicePostingBuffer.IsGen := PurchaseLine.IsGen;
    // end;
    // //OnAfterCopyToGenJnlLine
    // [EventSubscriber(ObjectType::Table, Database::"Invoice Posting Buffer", 'OnAfterCopyToGenJnlLine', '', false, false)]
    // local procedure OnAfterCopyToGenJnlLine1(var GenJnlLine: Record "Gen. Journal Line"; InvoicePostingBuffer: Record "Invoice Posting Buffer" temporary)
    // begin
    //     GenJnlLine.IsGen := InvoicePostingBuffer.IsGen;
    // end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnAfterPostGLAcc', '', false, false)]
    local procedure OnAfterPostGLAcc(var GenJnlLine: Record "Gen. Journal Line"; var TempGLEntryBuf: Record "G/L Entry" temporary; var NextEntryNo: Integer; var NextTransactionNo: Integer; Balancing: Boolean; var GLEntry: Record "G/L Entry"; VATPostingSetup: Record "VAT Posting Setup")
    var
        //GLEntry: Record "G/L Entry";
        TransHeader: Record "IBT Trans Header";
        TransLine: Record "IBT Trans Line";
        GSTLedgerEntry: Record "Detailed GST Ledger Entry";
        DetailedGSTLedgerEntry: Record "Detailed GST Ledger Entry";
        HeaderID: Code[20];
        CGSTVal, SGSTVal, IGSTVal : Decimal;
        CGSTPer, SGSTPer, IGSTPer : Decimal;
        varLineNo: Integer;
    begin
        if not GenJnlLine.IsGen then
            exit;

        // 🔹 1. Check if Trans Header already exists
        TransHeader.Reset();
        TransHeader.SetRange("Dcument No.", GLEntry."Document No.");
        if not TransHeader.FindFirst() then begin
            TransHeader.Init();

            TransHeader."Dcument No." := GLEntry."Document No.";
            TransHeader."Posting Date" := GLEntry."Posting Date";
            TransHeader."Transfer From" := GLEntry."Loc To";
            TransHeader."Transfer To" := GLEntry."Loc From";
            TransHeader."Project Code" := GLEntry."Global Dimension 1 Code";
            TransHeader."Doc Type" := GLEntry."Doc Type";
            TransHeader.Insert();
        end;
        HeaderID := TransHeader."Dcument No."; // Store Header ID for Lines

        // 🔹 2. Fetch GST Values
        Clear(CGSTVal);
        Clear(IGSTVal);
        Clear(SGSTVal);

        GSTLedgerEntry.Reset();
        GSTLedgerEntry.SetRange("Document No.", GLEntry."Document No.");
        GSTLedgerEntry.SetRange("Entry Type", GSTLedgerEntry."Entry Type"::"Initial Entry");
        if GSTLedgerEntry.FindSet() then
            repeat
                case GSTLedgerEntry."GST Component Code" of
                    'CGST':
                        CGSTVal += Abs(GSTLedgerEntry."GST Amount");
                    'SGST', 'UTGST':
                        SGSTVal += Abs(GSTLedgerEntry."GST Amount");
                    'IGST':
                        IGSTVal += Abs(GSTLedgerEntry."GST Amount");
                end;
            until GSTLedgerEntry.Next() = 0;

        Clear(IGSTPer);
        Clear(CGSTPer);
        Clear(SGSTPer);

        DetailedGSTLedgerEntry.Reset();
        DetailedGSTLedgerEntry.SetRange("Document No.", GLEntry."Document No.");
        DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."Entry Type"::"Initial Entry");
        if DetailedGSTLedgerEntry.FindSet() then
            repeat
                case DetailedGSTLedgerEntry."GST Component Code" of
                    'CGST':
                        CGSTPer := DetailedGSTLedgerEntry."GST %";
                    'SGST', 'UTGST':
                        SGSTPer := DetailedGSTLedgerEntry."GST %";
                    'IGST':
                        IGSTPer := DetailedGSTLedgerEntry."GST %";
                end;
            until DetailedGSTLedgerEntry.Next() = 0;

        // 🔹 3. Insert IBT Trans Line
        TransLine.Reset();
        TransLine.SetRange("Dcument No.", HeaderID);
        if TransLine.FindLast() then
            varLineNo := TransLine."Line No." + 10000
        else
            varLineNo := 10000;
        if GLEntry.Amount > 0 then begin
            TransLine.Init();
            TransLine."Dcument No." := HeaderID;
            TransLine."Line No." := varLineNo;
            TransLine."GL Account No." := GLEntry."G/L Account No.";
            TransLine."GL Account Name" := GLEntry.Description;
            TransLine.Amount := GLEntry.Amount;
            TransLine."IGST %" := IGSTPer;
            TransLine."CGST %" := CGSTPer;
            TransLine."SGST %" := SGSTPer;
            TransLine."IGST Amount" := IGSTVal;
            TransLine."CGST Amount" := CGSTVal;
            TransLine."SGST Amount" := SGSTVal;
            TransLine.Insert();
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Contact Business Relation", OnInsertOnBeforeFindByRelation, '', false, false)]
    local procedure "Contact Business Relation_OnInsertOnBeforeFindByRelation"(ContactBusinessRelation: Record "Contact Business Relation"; var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;



    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnBeforeInsertGLEntry', '', false, false)]
    local procedure OnBeforeInsertGLEntry(
        GenJnlLine: Record "Gen. Journal Line";
        var GLEntry: Record "G/L Entry";
        var IsHandled: Boolean)
    begin
        // Pass the field
        //GLEntry."Vehicle No." := GenJnlLine."Vehicle No.";
        GLEntry.ibt := GenJnlLine.IBT;
        GLEntry."Driver Code" := GenJnlLine."Driver Code";//alka
        GLEntry."Manual Driver Code" := GenJnlLine."Manual Driver Code";//alka
    end;

    // AB 25025
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post (Yes/No)", OnBeforeOnRun, '', false, false)]
    // local procedure "Purch.-Post (Yes/No)_OnBeforeOnRun"(var PurchaseHeader: Record "Purchase Header")
    // begin
    //     if PurchaseHeader."Document Type" in [PurchaseHeader."Document Type"::Order] then begin
    //         PurchaseHeader.TestField("Bill Received By");
    //         PurchaseHeader.TestField("Bill Receiving Date");
    //     end;
    //     if PurchaseHeader."Document Type" in [PurchaseHeader."Document Type"::Order, PurchaseHeader."Document Type"::Invoice] then
    //         PurchaseHeader.TestField("Invoice Posting Date");
    // end;

    // AB 090326
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post (Yes/No)", OnAfterConfirmPost, '', false, false)]
    local procedure "Purch.-Post (Yes/No)_OnAfterConfirmPost"(var PurchaseHeader: Record "Purchase Header")
    begin
        if (PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::Order) and (PurchaseHeader.Receive) then begin
            PurchaseHeader.TestField("Invoice Posting Date");
            PurchaseHeader.TestField("Vendor Invoice No.");
        end;
    end;

    //alka
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnBeforeVendLedgEntryInsert, '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnBeforeVendLedgEntryInsert"(var VendorLedgerEntry: Record "Vendor Ledger Entry"; var GenJournalLine: Record "Gen. Journal Line"; GLRegister: Record "G/L Register")
    begin
        VendorLedgerEntry."Driver Code" := GenJournalLine."Driver Code";
        VendorLedgerEntry."Manual Driver Code" := GenJournalLine."Manual Driver Code";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnAfterInsertDtldVendLedgEntry, '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnAfterInsertDtldVendLedgEntry"(var DtldVendLedgEntry: Record "Detailed Vendor Ledg. Entry"; GenJournalLine: Record "Gen. Journal Line"; DtldCVLedgEntryBuffer: Record "Detailed CV Ledg. Entry Buffer"; Offset: Integer)
    begin
        DtldVendLedgEntry."Driver Code" := GenJournalLine."Driver Code";
        DtldVendLedgEntry."Manual Driver Code" := GenJournalLine."Manual Driver Code";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnAfterInitBankAccLedgEntry, '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnAfterInitBankAccLedgEntry"(var BankAccountLedgerEntry: Record "Bank Account Ledger Entry"; GenJournalLine: Record "Gen. Journal Line")
    begin
        BankAccountLedgerEntry."Driver Code" := GenJournalLine."Driver Code";//done
        BankAccountLedgerEntry."Manual Driver Code" := GenJournalLine."Manual Driver Code";

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnPostBankAccOnBeforeBankAccLedgEntryInsert, '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnPostBankAccOnBeforeBankAccLedgEntryInsert"(var BankAccountLedgerEntry: Record "Bank Account Ledger Entry"; var GenJournalLine: Record "Gen. Journal Line"; BankAccount: Record "Bank Account"; var TempGLEntryBuf: Record "G/L Entry" temporary; var NextTransactionNo: Integer; GLRegister: Record "G/L Register")
    begin
        BankAccountLedgerEntry."Driver Code" := GenJournalLine."Driver Code";//done
        BankAccountLedgerEntry."Manual Driver Code" := GenJournalLine."Manual Driver Code";
    end;

    // AB 200326
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPostPurchaseDoc, '', false, false)]
    local procedure "Purch.-Post_OnAfterPostPurchaseDoc"(var PurchaseHeader: Record "Purchase Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; PurchRcpHdrNo: Code[20]; RetShptHdrNo: Code[20]; PurchInvHdrNo: Code[20]; PurchCrMemoHdrNo: Code[20]; CommitIsSupressed: Boolean)
    var
        Emist: Codeunit 50050;
    begin
        if PurchaseHeader."Doc Type" = '587' then begin
            Emist.APiDataTransfer587Case(PurchaseHeader."No.");
        end;
    end;

    var
        LengthStateErr: Label 'The Length of the State Code (GST Reg. No.) must be 2.';
        SkipStateValidation: Boolean;
        GSTStateCodeErr: Label '%1 %2 is already in use', Comment = '%1 = StateCode ; %2 = GstRegNo';
}