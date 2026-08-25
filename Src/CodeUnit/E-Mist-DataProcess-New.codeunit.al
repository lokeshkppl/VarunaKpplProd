codeunit 50050 "E-Mist Data process New"
{
    var
        IGSTAmt: Decimal;
        CGSTAmt: Decimal;
        SGSTAmt: Decimal;
        IGSTPre: Decimal;
        CGSTPre: Decimal;
        SGSTPre: Decimal;
        DataProcess: Codeunit 50000;
        MonthCode: Text;
        GLEntry: Record "G/L Entry";
        PurchaseInvHeader: Record "Purch. Inv. Header";

    procedure ProcessPurchaseInvoice(StagingHeader: Record "Staging_E-mist_Trans_Header")
    var
        StagingDetail: Record "Staging_E-mist_Trans_Detail";
        PurchHeader: Record "Purchase Header";
        PurchLine: Record "Purchase Line";
        VendorRec: Record Vendor;
        EmistSetup: Record "E-Mist Setup";
        HSNList: List of [Code[20]];
        OrderAddress: Record "Order Address";
        Rec_Hsn: Record "HSN/SAC";
        HSNCode: Code[20];
        TotalGSTBaseAmount, TotalCGSTAmount, TotalSGSTAmount : Decimal;
        ErrorMessage: Text;
        CurrentDate, PostingDateThreshold : Date;
        GlAccount: Code[20];
        ValidationFailed: Boolean;
        VendNo: Code[20];
        PurchasePost: Codeunit "Purch.-Post";
        PurchaseInvoiceHeader: Record "Purch. Inv. Header";
    begin
        CurrentDate := WorkDate();
        PostingDateThreshold := CalcDate('-60D', CurrentDate);
        Clear(MonName);
        Clear(Year);
        ValidationFailed := false;
        PurchaseInvHeader.SetCurrentKey("Pre-Assigned No.");
        PurchaseInvHeader.SetRange("Pre-Assigned No.", StagingHeader."Document No.");
        if PurchaseInvHeader.FindFirst() then begin
            LogError(StagingHeader, 'Posted Entry already exist');
            ValidationFailed := true;
        end;


        if StagingHeader."Posting Date" < PostingDateThreshold then begin
            LogError(StagingHeader, 'Posting Date is older than 60 days.');
            ValidationFailed := true;
        end;

        // ✅ 2. Validate Vendor
        VendorRec.Reset();
        VendorRec.SetRange("Marchent Code", StagingHeader."Vendor No.");
        if not VendorRec.FindFirst() then begin
            LogError(StagingHeader, 'Vendor does not exist. Skipping record.');
            ValidationFailed := true;
        end;
        VendNo := VendorRec."No.";

        // ✅ 3. Validate Vendor Invoice No.
        if StagingHeader."Vendor Invoice No." = '' then begin
            LogError(StagingHeader, 'Vendor Invoice No. is required.');
            ValidationFailed := true;
        end;

        // ✅ 4. Validate Payment Method
        if StagingHeader."Payment Method" <> 'C' then begin
            LogError(StagingHeader, 'Only Payment Method "C" is allowed.');
            ValidationFailed := true;
        end;

        if ValidationFailed then
            SkipCurrentRecord(StagingHeader)
        else begin
            // ✅ No errors found, create the purchase invoice
            PurchHeader.Init();
            PurchHeader.Validate("Document Type", PurchHeader."Document Type"::Invoice);
            PurchHeader.Validate("No.", StagingHeader."Document No.");
            PurchHeader.Validate("Buy-from Vendor No.", VendNo);
            PurchHeader.Validate("Posting Date", StagingHeader."Posting Date");
            GetMonthName(Date2DMY(PurchHeader."Posting Date", 2));
            Year := Date2DMY(PurchHeader."Posting Date", 3);
            // PurchHeader.Validate("Vendor Posting Group", StagingHeader.);
            PurchHeader.Validate("Document Date", StagingHeader."Posting Date");
            PurchHeader.Validate("Vendor Invoice No.", StagingHeader."Vendor Invoice No.");
            PurchHeader.Validate("Invoice Posting Date", StagingHeader."Vend Inv Date");
            PurchHeader.Validate("Location Code", StagingHeader."Branch Code");
            PurchHeader.Validate("Vendor GST Reg. No.", VendorRec."GST Registration No.");
            PurchHeader.Validate("Integrated Mst", true);
            PurchHeader.Invoice := true;
            PurchHeader."Doc Type" := StagingHeader."Doc Type";// AB_KPPL 180825
            if not PurchHeader.Insert() then begin
                LogError(StagingHeader, GetLastErrorText());
                SkipCurrentRecord(StagingHeader);
            end;
            OrderAddress.SetRange("Vendor No.", PurchHeader."Buy-from Vendor No.");
            OrderAddress.SetRange(Code, StagingHeader.vendorAddressId);
            if OrderAddress.FindFirst() then
                PurchHeader.Validate("Order Address Code", OrderAddress.Code);
            PurchHeader.Validate("Shortcut Dimension 1 Code", StagingHeader."Branch Code");
            PurchHeader.Validate("Shortcut Dimension 2 Code", (MonName + '-' + Format(Year)));
            PurchHeader.Validate("Vehicle No.", StagingHeader."Vehicle No.");
            PurchHeader.Modify();
            // ✅ 5. Validate HSN/SAC
            StagingDetail.Reset();
            StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");
            if StagingDetail.FindSet() then
                repeat
                    if (StagingDetail.HSNNo = '') and (StagingDetail.SACNo = '') then begin
                        StagingHeader.Error := true;
                        StagingHeader."Error Message" := 'HSN or SAC is required.';
                        StagingHeader.Modify();

                        SkipCurrentRecord(StagingHeader);
                        break;  // Exit detail loop if error found
                    end;
                until StagingDetail.Next() = 0;

            // ✅ Group by HSN for GST Calculation
            Clear(HSNList);
            StagingDetail.Reset();
            StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");
            if StagingDetail.FindSet() then
                repeat
                    if not HSNList.Contains(StagingDetail.HSNNo) then
                        HSNList.Add(StagingDetail.HSNNo);
                until StagingDetail.Next() = 0;

            foreach HSNCode in HSNList do begin
                TotalGSTBaseAmount := 0;
                TotalCGSTAmount := 0;
                TotalSGSTAmount := 0;

                StagingDetail.Reset();
                StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");
                StagingDetail.SetRange(HSNNo, HSNCode);

                if StagingDetail.FindSet() then
                    repeat
                        TotalGSTBaseAmount += StagingDetail.GSTBaseAmount;
                        TotalCGSTAmount += StagingDetail.CGSTAmount;
                        TotalSGSTAmount += StagingDetail.SGSTAmount;
                    until StagingDetail.Next() = 0;
                EmistSetup.Reset();
                EmistSetup.SetRange(DocType, StagingDetail.DocumentType);
                if not EmistSetup.FindFirst() then
                    Error('No G/L Account found for Document Type: %1', StagingDetail.DocumentType)
                else
                    GlAccount := EmistSetup."G/L Accounts";

                PurchLine.Reset();
                PurchLine.SetRange("Document Type", PurchHeader."Document Type");
                PurchLine.SetRange("Document No.", PurchHeader."No.");
                if PurchLine.FindLast() then
                    PurchLine."Line No." := PurchLine."Line No." + 10000
                else
                    PurchLine."Line No." := 10000; // Start from 10000 if no lines exist
                PurchLine.Init();
                PurchLine.Validate("Document Type", PurchHeader."Document Type");
                PurchLine.Validate("Document No.", PurchHeader."No.");
                PurchLine.Validate("Line No.", PurchLine."Line No.");
                PurchLine.Validate(Type, PurchLine.Type::"G/L Account");
                PurchLine.Validate("No.", GlAccount);
                PurchLine.Validate(Quantity, 1);
                PurchLine.Validate("Direct Unit Cost", TotalGSTBaseAmount);
                PurchLine.Validate("Amount", TotalGSTBaseAmount);

                Rec_Hsn.Reset();
                Rec_Hsn.SetRange(Code, HSNCode);
                Rec_Hsn.SetRange(ISSAC, true);
                if Rec_Hsn.FindFirst() then begin
                    PurchLine.Validate("GST Group Code", Rec_Hsn."GST Group Code");
                    PurchLine.Validate("HSN/SAC Code", HSNCode);
                    PurchLine.Validate("GST Credit", PurchLine."GST Credit"::Availment);
                end;
                PurchLine.Insert(true);

            end;
            // PurchasePost.Run(PurchHeader);
            // if StagingHeader."Doc Type" = '587' then
            //     APiDataTransfer587Case(StagingHeader."Document No.");
            // PurchaseInvoiceHeader.SetRange("Pre-Assigned No.", StagingHeader."Document No.");
            // if PurchaseInvoiceHeader.FindFirst() then;
            // ✅ Mark Document as Created
            StagingHeader."Doc Created" := true;
            StagingHeader."Doc No." := PurchHeader."No.";
            StagingHeader.Modify();

        end;

        // until StagingHeader.Next() = 0;
    end;



    procedure APiDataTransfer587Case(DocumentNo: Code[20])
    var

        PurchInvHeader: Record "Purch. Inv. Header";
        PurchInvLine: Record "Purch. Inv. Line";
        JObject: JsonObject;
        JArray: JsonArray;
        User: Record User;
        DimensionSetEntry: Record "Dimension Set Entry";
        DivisionCode: Text;
        DRIVERCode: Text;
        GlobalNulll: JsonToken;
    begin
        Clear(JObject);
        GlobalNulll.AsValue().SetValueToNull();
        PurchInvHeader.SetRange("Pre-Assigned No.", DocumentNo);
        if PurchInvHeader.FindFirst() then begin
            PurchInvHeader.CalcFields(Amount);
            JObject.Add('billno', PurchInvHeader."No.");
            JObject.Add('betype', 'tyre bill');
            JObject.Add('branchId', PurchInvHeader."Location Code");
            JObject.Add('billdt', PurchInvHeader."Posting Date");
            JObject.Add('vendorId', PurchInvHeader."Buy-from Vendor No.");
            JObject.Add('vendorbilldt', PurchInvHeader."Invoice Posting Date");
            JObject.Add('vendorbillno', PurchInvHeader."Vendor Invoice No.");
            JObject.Add('pcamt', PurchInvHeader.Amount);
            JObject.Add('advamt', 0);
            JObject.Add('othamt', 0);
            JObject.Add('duedt', PurchInvHeader."Due Date");
            JObject.Add('remark', '');
            JObject.Add('otherded', 0);
            JObject.Add('tdsrate', 0);
            JObject.Add('tds', 0);
            JObject.Add('otherchrg', 0);
            GetGSTAmounts(PurchInvHeader."No.");
            JObject.Add('sgst', SGSTAmt);
            JObject.Add('cgst', CGSTAmt);
            JObject.Add('igst', IGSTAmt);
            JObject.Add('discount', 0);
            JObject.Add('finalized', 'Y');
            JObject.Add('finalizedDate', PurchInvHeader.SystemCreatedAt);
            if User.Get(PurchInvHeader.SystemCreatedBy) then
                JObject.Add('finalizedBy', User."Full Name");

            DimensionSetEntry.SetAutoCalcFields("Dimension Value Name");
            DimensionSetEntry.Reset();
            DimensionSetEntry.SETRANGE("Dimension Set ID", PurchInvHeader."Dimension Set ID");
            DimensionSetEntry.SETRANGE("Dimension Code", 'DIVISION');
            IF DimensionSetEntry.FINDFIRST THEN
                DivisionCode := DimensionSetEntry."Dimension Value Name";

            JObject.Add('divisionId', DivisionCode);
            JObject.Add('lasteditdate', PurchInvHeader.SystemCreatedAt);
            JObject.Add('gstUniqueRefNo', PurchInvHeader."Location GST Reg. No.");
            JObject.Add('vendorGSTNo', PurchInvHeader."Vendor GST Reg. No.");
            JObject.Add('freightNCartage', 0);
            JObject.Add('tcsamount', 0);
            JObject.Add('billCancel', PurchInvHeader.Cancelled);
            JObject.Add('cancelReason', '');
            JObject.Add('cancelBy', '');
            if not PurchInvHeader.Cancelled then
                JObject.Add('canceldt', GlobalNulll);

            JObject.Add('createdBy', 'System');
            JObject.Add('createdOn', CurrentDateTime);

            DimensionSetEntry.Reset();
            DimensionSetEntry.SETRANGE("Dimension Set ID", PurchInvHeader."Dimension Set ID");
            DimensionSetEntry.SETRANGE("Dimension Code", 'DRIVER');
            IF DimensionSetEntry.FINDFIRST THEN
                DRIVERCode := DimensionSetEntry."Dimension Value Name";

            JObject.Add('driverID', DRIVERCode);
            JObject.Add('paymentMode', 'Cash');
            JObject.Add('netamt', PurchInvHeader.Amount + SGSTAmt + IGSTAmt + CGSTAmt);
            JArray.Add(JObject);
            CallAPI(JArray, true);

            PurchInvLine.SetRange("Document No.", PurchInvHeader."No.");
            if PurchInvLine.FindFirst() then
                repeat
                    Clear(JObject);
                    Clear(JArray);
                    JObject.Add('billno', PurchInvLine."Document No.");
                    JObject.Add('billsf', 'String');
                    JObject.Add('docno', PurchInvHeader."Pre-Assigned No.");
                    JObject.Add('pcamt', PurchInvLine."Line Amount");
                    JObject.Add('othamt', 0);
                    JObject.Add('othded', 0);
                    // JObject.Add('othded', 0);
                    GetGSTLineAmount(PurchInvLine."Document No.", PurchInvLine."No.", PurchInvLine."Line No.");
                    JObject.Add('sgstRate', SGSTPre);
                    JObject.Add('sgstAmount', SGSTAmt);
                    JObject.Add('cgstRate', CGSTPre);
                    JObject.Add('cgstAmount', CGSTAmt);
                    JObject.Add('igstRate', IGSTPre);
                    JObject.Add('igstAmount', IGSTAmt);
                    JObject.Add('totalAmount', PurchInvLine."Line Amount" + IGSTAmt + CGSTAmt + SGSTAmt);
                    JObject.Add('hsn_sacCode', PurchInvLine."HSN/SAC Code");
                    JObject.Add('goodsServices', PurchInvLine."GST Group Code");
                    JObject.Add('inputTaxCredit', 'Y');
                    JObject.Add('reverseChargable', PurchInvLine."GST Reverse Charge");
                    JArray.Add(JObject);
                    CallAPI(JArray, false);
                until PurchInvLine.Next() = 0;
        end;
    end;


    local procedure GetGSTLineAmount(DocumentNo: Code[20]; No: Code[20]; LineNo: Integer)
    var
        DetailedGSTLedgerEntry: Record "Detailed GST Ledger Entry";
    begin
        Clear(IGSTAmt);
        Clear(CGSTAmt);
        Clear(SGSTAmt);
        DetailedGSTLedgerEntry.Reset;
        DetailedGSTLedgerEntry.SetRange("Document No.", DocumentNo);
        DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."Entry Type"::"Initial Entry");
        DetailedGSTLedgerEntry.SetRange("Transaction Type", DetailedGSTLedgerEntry."Transaction Type"::Purchase);
        DetailedGSTLedgerEntry.Setfilter("No.", '<>%1', '');
        if DetailedGSTLedgerEntry.FindFirst() then
            repeat
                case DetailedGSTLedgerEntry."GST Component Code" of
                    'IGST':
                        begin
                            IGSTAmt += DetailedGSTLedgerEntry."GST Amount";
                            IGSTPre := DetailedGSTLedgerEntry."GST %";
                        end;
                    'CGST':
                        begin
                            CGSTAmt += DetailedGSTLedgerEntry."GST Amount";
                            CGSTPre := DetailedGSTLedgerEntry."GST %";
                        end;
                    'SGST':
                        begin
                            SGSTAmt += DetailedGSTLedgerEntry."GST Amount";
                            SGSTPre := DetailedGSTLedgerEntry."GST %";
                        end;
                end;
            until DetailedGSTLedgerEntry.Next() = 0;
    end;

    local procedure CallAPI(JArray: JsonArray; Header: Boolean)
    var
        Client: HttpClient;
        Request: HttpRequestMessage;
        Response: HttpResponseMessage;
        Content: HttpContent;
        Headers: HttpHeaders;
        JsonText: Text;
        TokenText: Text;
        ResponseText: Text;
    begin
        TokenText := 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIxMjM0NSIsIm5hbWUiOiJDU2hhcnBVc2VyIiwiaHR0cDovL3NjaGVtYXMubWljcm9zb2Z0LmNvbS93cy8yMDA4LzA2L2lkZW50aXR5L2NsYWltcy9yb2xlIjoiYWRtaW4iLCJpYXQiOjE3NzIwMjQ3NjQsImV4cCI6MTg2NjcxOTE2NCwiaXNzIjoiaHR0cHM6Ly9sb2NhbGhvc3Q6NDQzMjgiLCJhdWQiOiJCdXNpbmVzc0NlbnRyYWwifQ.ztyoB4InQHMl3t7JJXfSTGgJrEP9wgKg5CbWa8D1GEg';
        JArray.WriteTo(JsonText);
        Message(JsonText);
        Content.WriteFrom(JsonText);
        Content.GetHeaders(Headers);

        Headers.Clear();

        Headers.Remove('Content-Type');
        Headers.Add('Content-Type', 'application/json');
        Headers.Add('token', TokenText);
        Request.Content := Content;
        Request.Method := 'Post';
        if Header then
            Request.SetRequestUri('http://uat.vilbc365vapi.varuna.net/api/ReverseIntegration/InsertVendorBillHeaders') else
            Request.SetRequestUri('http://uat.vilbc365vapi.varuna.net/api/ReverseIntegration/InsertVendorBillDetails');
        Request.GetHeaders(Headers);

        Client.Send(Request, Response);

        Response.Content.ReadAs(ResponseText);
        Message(ResponseText);

    end;

    local procedure GetGSTAmounts(DocumentNo: Code[20])
    var
        DetailedGSTLedgerEntry: Record "Detailed GST Ledger Entry";
    begin
        Clear(IGSTAmt);
        Clear(CGSTAmt);
        Clear(SGSTAmt);
        DetailedGSTLedgerEntry.Reset;
        DetailedGSTLedgerEntry.SetRange("Document No.", DocumentNo);
        DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."Entry Type"::"Initial Entry");
        DetailedGSTLedgerEntry.SetRange("Transaction Type", DetailedGSTLedgerEntry."Transaction Type"::Purchase);
        DetailedGSTLedgerEntry.Setfilter("No.", '<>%1', '');
        if DetailedGSTLedgerEntry.FindFirst() then
            repeat
                case DetailedGSTLedgerEntry."GST Component Code" of
                    'IGST':
                        IGSTAmt += DetailedGSTLedgerEntry."GST Amount";
                    'CGST':
                        CGSTAmt += DetailedGSTLedgerEntry."GST Amount";
                    'SGST':
                        SGSTAmt += DetailedGSTLedgerEntry."GST Amount";
                end;
            until DetailedGSTLedgerEntry.Next() = 0;
    end;

    //Credit memo
    procedure ProcessPurchaseCreditMemo(StagingHeader: Record "Staging_E-mist_Trans_Header")
    var
        StagingDetail: Record "Staging_E-mist_Trans_Detail";
        PurchHeader: Record "Purchase Header";
        PurchLine: Record "Purchase Line";
        VendorRec: Record Vendor;
        EmistSetup: Record "E-Mist Setup";
        HSNList: List of [Code[20]];
        Rec_Hsn: Record "HSN/SAC";
        HSNCode: Code[20];
        TotalGSTBaseAmount, TotalCGSTAmount, TotalSGSTAmount : Decimal;
        ErrorMessage: Text;
        CurrentDate, PostingDateThreshold : Date;
        GlAccount: Code[20];
        ValidationFailed: Boolean;
        VendNo: Code[20];
    begin
        CurrentDate := WorkDate();
        PostingDateThreshold := CalcDate('-60D', CurrentDate);
        Clear(MonName);
        Clear(Year);
        ValidationFailed := false;  // Reset validation flag for each record

        PurchaseInvHeader.SetCurrentKey("Pre-Assigned No.");
        PurchaseInvHeader.SetRange("Pre-Assigned No.", StagingHeader."Document No.");
        if PurchaseInvHeader.FindFirst() then begin
            LogError(StagingHeader, 'Posted Entry already exist');
            ValidationFailed := true;
        end;
        // ✅ 1. Validate Posting Date
        if StagingHeader."Posting Date" < PostingDateThreshold then begin
            LogError(StagingHeader, 'Posting Date is older than 60 days.');
            ValidationFailed := true;
        end;

        // ✅ 2. Validate Vendor
        VendorRec.Reset();
        VendorRec.SetRange("Marchent Code", StagingHeader."Vendor No.");
        if not VendorRec.FindFirst() then begin
            LogError(StagingHeader, 'Vendor does not exist. Skipping record.');
            ValidationFailed := true;
        end;
        VendNo := VendorRec."No.";

        // ✅ 3. Validate Vendor Invoice No.
        if StagingHeader."Original Invoice No." = '' then begin // AB 210725 Change Vendor invoice no to Original
            LogError(StagingHeader, 'Original Invoice No. is required.');
            ValidationFailed := true;
        end;

        // ✅ 4. Validate Payment Method
        if StagingHeader."Payment Method" <> 'C' then begin
            LogError(StagingHeader, 'Only Payment Method "C" is allowed.');
            ValidationFailed := true;
        end;

        if ValidationFailed then
            SkipCurrentRecord(StagingHeader)
        else begin
            // ✅ No errors found, create the purchase invoice
            PurchHeader.Init();
            PurchHeader.Validate("Document Type", PurchHeader."Document Type"::"Credit Memo");
            PurchHeader.Validate("No.", StagingHeader."Document No.");
            PurchHeader.Validate("Buy-from Vendor No.", VendNo);
            PurchHeader.Validate("Posting Date", StagingHeader."Posting Date");
            GetMonthName(Date2DMY(PurchHeader."Posting Date", 2));
            Year := Date2DMY(PurchHeader."Posting Date", 3);
            PurchHeader.Validate("Vendor Posting Group", 'DOMESTIC');
            PurchHeader.Validate("Document Date", StagingHeader."Posting Date");
            PurchHeader.Validate("Vendor Cr. Memo No.", StagingHeader."Original Invoice No.");
            PurchHeader.Validate("Location Code", StagingHeader."Branch Code");
            PurchHeader.Validate("Vendor GST Reg. No.", VendorRec."GST Registration No.");
            PurchHeader.Validate("Integrated Mst", true);
            PurchHeader."Doc Type" := StagingHeader."Doc Type";
            if not PurchHeader.Insert() then begin
                LogError(StagingHeader, GetLastErrorText());
                SkipCurrentRecord(StagingHeader);
            end;
            PurchHeader.Validate("Shortcut Dimension 1 Code", StagingHeader."Branch Code");
            PurchHeader.Validate("Shortcut Dimension 2 Code", (MonName + '-' + Format(Year)));
            PurchHeader.Validate("Vehicle No.", StagingHeader."Vehicle No.");
            PurchHeader.Modify();
            // ✅ 5. Validate HSN/SAC
            StagingDetail.Reset();
            StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");
            if StagingDetail.FindSet() then
                repeat
                    if (StagingDetail.HSNNo = '') and (StagingDetail.SACNo = '') then begin
                        StagingHeader.Error := true;
                        StagingHeader."Error Message" := 'HSN or SAC is required.';
                        StagingHeader.Modify();

                        SkipCurrentRecord(StagingHeader);
                        break;  // Exit detail loop if error found
                    end;
                until StagingDetail.Next() = 0;

            // ✅ Group by HSN for GST Calculation
            Clear(HSNList);
            StagingDetail.Reset();
            StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");
            if StagingDetail.FindSet() then
                repeat
                    if not HSNList.Contains(StagingDetail.HSNNo) then
                        HSNList.Add(StagingDetail.HSNNo);
                until StagingDetail.Next() = 0;

            foreach HSNCode in HSNList do begin
                TotalGSTBaseAmount := 0;
                TotalCGSTAmount := 0;
                TotalSGSTAmount := 0;

                StagingDetail.Reset();
                StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");
                StagingDetail.SetRange(HSNNo, HSNCode);

                if StagingDetail.FindSet() then
                    repeat
                        TotalGSTBaseAmount += StagingDetail.GSTBaseAmount;
                        TotalCGSTAmount += StagingDetail.CGSTAmount;
                        TotalSGSTAmount += StagingDetail.SGSTAmount;
                    until StagingDetail.Next() = 0;
                EmistSetup.Reset();
                EmistSetup.SetRange(DocType, StagingDetail.DocumentType);
                if not EmistSetup.FindFirst() then
                    Error('No G/L Account found for Document Type: %1', StagingDetail.DocumentType)
                else
                    GlAccount := EmistSetup."G/L Accounts";

                PurchLine.Reset();
                PurchLine.SetRange("Document Type", PurchHeader."Document Type");
                PurchLine.SetRange("Document No.", PurchHeader."No.");
                if PurchLine.FindLast() then
                    PurchLine."Line No." := PurchLine."Line No." + 10000
                else
                    PurchLine."Line No." := 10000; // Start from 10000 if no lines exist
                PurchLine.Init();
                PurchLine.Validate("Document Type", PurchHeader."Document Type");
                PurchLine.Validate("Document No.", PurchHeader."No.");
                PurchLine.Validate("Line No.", PurchLine."Line No.");
                PurchLine.Validate(Type, PurchLine.Type::"G/L Account");
                PurchLine.Validate("No.", GlAccount);
                PurchLine.Validate(Quantity, 1);
                PurchLine.Validate("Direct Unit Cost", TotalGSTBaseAmount);
                PurchLine.Validate("Amount", TotalGSTBaseAmount);

                Rec_Hsn.Reset();
                Rec_Hsn.SetRange(Code, HSNCode);
                Rec_Hsn.SetRange(ISSAC, true);
                if Rec_Hsn.FindFirst() then begin
                    PurchLine.Validate("GST Group Code", Rec_Hsn."GST Group Code");
                    PurchLine.Validate("HSN/SAC Code", HSNCode);
                    PurchLine.Validate("GST Credit", PurchLine."GST Credit"::Availment);
                end;
                PurchLine.Insert(true);

            end;

            // ✅ Mark Document as Created
            StagingHeader."Doc Created" := true;
            StagingHeader."Doc No." := PurchHeader."No.";
            StagingHeader.Modify();
            if (PurchHeader."Location GST Reg. No." <> '') and (PurchHeader."Vendor GST Reg. No." <> '') and (HSNCode <> '') then
                UpdateAlternateReferenceInvoiveNo(PurchHeader, StagingHeader."Document No.");
        end;
    end;

    procedure ProcessPurchaseCreditMemo620B(StagingHeader: Record "Staging_E-mist_Trans_Header")
    var
        StagingDetail: Record "Staging_E-mist_Trans_Detail";
        PurchHeader: Record "Purchase Header";
        PurchLine: Record "Purchase Line";
        VendorRec: Record Vendor;
        EmistSetup: Record "E-Mist Setup";
        HSNList: List of [Code[20]];
        Rec_Hsn: Record "HSN/SAC";
        HSNCode: Code[20];
        TotalGSTBaseAmount, TotalCGSTAmount, TotalSGSTAmount : Decimal;
        ErrorMessage: Text;
        CurrentDate, PostingDateThreshold : Date;
        GlAccount: Code[20];
        ValidationFailed: Boolean;
        VendNo: Code[20];
    begin
        CurrentDate := WorkDate();
        PostingDateThreshold := CalcDate('-60D', CurrentDate);
        Clear(MonName);
        Clear(Year);
        ValidationFailed := false;  // Reset validation flag for each record

        PurchaseInvHeader.SetCurrentKey("Pre-Assigned No.");
        PurchaseInvHeader.SetRange("Pre-Assigned No.", StagingHeader."Document No.");
        if PurchaseInvHeader.FindFirst() then begin
            LogError(StagingHeader, 'Posted Entry already exist');
            ValidationFailed := true;
        end;

        // ✅ 1. Validate Posting Date
        if StagingHeader."Posting Date" < PostingDateThreshold then begin
            LogError(StagingHeader, 'Posting Date is older than 60 days.');
            ValidationFailed := true;
        end;

        // ✅ 2. Validate Vendor
        VendorRec.Reset();
        VendorRec.SetRange("Marchent Code", StagingHeader."Vendor No.");
        if not VendorRec.FindFirst() then begin
            LogError(StagingHeader, 'Vendor does not exist. Skipping record.');
            ValidationFailed := true;
        end;
        VendNo := VendorRec."No.";

        // ✅ 3. Validate Vendor Invoice No.
        if StagingHeader."Vendor Invoice No." = '' then begin
            LogError(StagingHeader, 'Vendor Invoice No. is required.');
            ValidationFailed := true;
        end;

        // ✅ 4. Validate Payment Method
        if StagingHeader."Payment Method" <> 'C' then begin
            LogError(StagingHeader, 'Only Payment Method "C" is allowed.');
            ValidationFailed := true;
        end;

        if ValidationFailed then
            SkipCurrentRecord(StagingHeader)
        else begin
            // ✅ No errors found, create the purchase invoice
            PurchHeader.Init();
            PurchHeader.Validate("Document Type", PurchHeader."Document Type"::"Credit Memo");
            PurchHeader.Validate("No.", StagingHeader."Document No.");
            PurchHeader.Validate("Buy-from Vendor No.", VendNo);
            PurchHeader.Validate("Posting Date", StagingHeader."Posting Date");
            GetMonthName(Date2DMY(PurchHeader."Posting Date", 2));
            Year := Date2DMY(PurchHeader."Posting Date", 3);
            PurchHeader.Validate("Vendor Posting Group", 'DOMESTIC');
            PurchHeader.Validate("Document Date", StagingHeader."Posting Date");
            PurchHeader.Validate("Vendor Cr. Memo No.", StagingHeader."Vendor Invoice No.");
            PurchHeader.Validate("Location Code", StagingHeader."Branch Code");
            PurchHeader.Validate("Vendor GST Reg. No.", VendorRec."GST Registration No.");
            PurchHeader."Doc Type" := StagingHeader."Doc Type";// AB_KPPL 180825
            PurchHeader.Validate("Integrated Mst", true);
            if not PurchHeader.Insert() then begin
                LogError(StagingHeader, GetLastErrorText());
                SkipCurrentRecord(StagingHeader);
            end;
            PurchHeader.Validate("Shortcut Dimension 1 Code", StagingHeader."Branch Code");
            PurchHeader.Validate("Shortcut Dimension 2 Code", (MonName + '-' + Format(Year)));
            PurchHeader.Validate("Vehicle No.", StagingHeader."Vehicle No.");
            PurchHeader.Modify();
            // ✅ 5. Validate HSN/SAC
            StagingDetail.Reset();
            StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");
            if StagingDetail.FindSet() then
                repeat
                    if (StagingDetail.HSNNo = '') and (StagingDetail.SACNo = '') then begin
                        StagingHeader.Error := true;
                        StagingHeader."Error Message" := 'HSN or SAC is required.';
                        StagingHeader.Modify();

                        SkipCurrentRecord(StagingHeader);
                        break;  // Exit detail loop if error found
                    end;
                until StagingDetail.Next() = 0;

            // ✅ Group by HSN for GST Calculation
            Clear(HSNList);
            StagingDetail.Reset();
            StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");
            if StagingDetail.FindSet() then
                repeat
                    if not HSNList.Contains(StagingDetail.HSNNo) then
                        HSNList.Add(StagingDetail.HSNNo);
                until StagingDetail.Next() = 0;

            foreach HSNCode in HSNList do begin
                TotalGSTBaseAmount := 0;
                TotalCGSTAmount := 0;
                TotalSGSTAmount := 0;

                StagingDetail.Reset();
                StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");
                StagingDetail.SetRange(HSNNo, HSNCode);

                if StagingDetail.FindSet() then
                    repeat
                        TotalGSTBaseAmount += StagingDetail.GSTBaseAmount;
                        TotalCGSTAmount += StagingDetail.CGSTAmount;
                        TotalSGSTAmount += StagingDetail.SGSTAmount;
                    until StagingDetail.Next() = 0;
                EmistSetup.Reset();
                EmistSetup.SetRange(DocType, StagingDetail.DocumentType);
                if not EmistSetup.FindFirst() then
                    Error('No G/L Account found for Document Type: %1', StagingDetail.DocumentType)
                else
                    GlAccount := EmistSetup."G/L Accounts";

                PurchLine.Reset();
                PurchLine.SetRange("Document Type", PurchHeader."Document Type");
                PurchLine.SetRange("Document No.", PurchHeader."No.");
                if PurchLine.FindLast() then
                    PurchLine."Line No." := PurchLine."Line No." + 10000
                else
                    PurchLine."Line No." := 10000; // Start from 10000 if no lines exist
                PurchLine.Init();
                PurchLine.Validate("Document Type", PurchHeader."Document Type");
                PurchLine.Validate("Document No.", PurchHeader."No.");
                PurchLine.Validate("Line No.", PurchLine."Line No.");
                PurchLine.Validate(Type, PurchLine.Type::"G/L Account");
                PurchLine.Validate("No.", GlAccount);
                PurchLine.Validate(Quantity, 1);
                PurchLine.Validate("Direct Unit Cost", StagingHeader.Amount);// AB 150725
                PurchLine.Validate("Amount", StagingHeader.Amount); // AB 150725

                Rec_Hsn.Reset();
                Rec_Hsn.SetRange(Code, HSNCode);
                Rec_Hsn.SetRange(ISSAC, true);
                if Rec_Hsn.FindFirst() then begin
                    PurchLine.Validate("GST Group Code", Rec_Hsn."GST Group Code");
                    PurchLine.Validate("HSN/SAC Code", HSNCode);
                    PurchLine.Validate("GST Credit", PurchLine."GST Credit"::Availment);
                end;
                PurchLine.Insert(true);

            end;

            // ✅ Mark Document as Created
            StagingHeader."Doc Created" := true;
            StagingHeader."Doc No." := PurchHeader."No.";
            StagingHeader.Modify();

        end;
        // until StagingHeader.Next() = 0;
        COMMIT;
    end;
    // ✅ Function to Log Errors in Staging Table
    //
    procedure ProcessPurchaseInvoiceLocation(StagingHeader: Record "Staging_E-mist_Trans_Header")
    var
        StagingDetail: Record "Staging_E-mist_Trans_Detail";
        PurchHeader: Record "Purchase Header";
        PurchLine: Record "Purchase Line";
        VendorRec: Record Vendor;
        EmistSetup: Record "E-Mist Setup";
        HSNList: List of [Code[20]];
        Rec_Hsn: Record "HSN/SAC";
        HSNCode: Code[20];
        TotalGSTBaseAmount, TotalCGSTAmount, TotalSGSTAmount : Decimal;
        ErrorMessage: Text;
        CurrentDate, PostingDateThreshold : Date;
        GlAccount: Code[20];
        ValidationFailed: Boolean;
        VendNo: Code[20];
        Stg_Vildrivermaster: Record Stg_VIL_Mst_DriverMaster;
        DriverId: Code[20];
        ManualDriverid: Code[20];
    begin
        CurrentDate := WorkDate();
        PostingDateThreshold := CalcDate('-60D', CurrentDate);
        Clear(MonName);
        Clear(Year);
        ValidationFailed := false;  // Reset validation flag for each record

        PurchaseInvHeader.SetCurrentKey("Pre-Assigned No.");
        PurchaseInvHeader.SetRange("Pre-Assigned No.", StagingHeader."Document No.");
        if PurchaseInvHeader.FindFirst() then begin
            LogError(StagingHeader, 'Posted Entry already exist');
            ValidationFailed := true;
        end;
        // ✅ 1. Validate Posting Date
        if StagingHeader."Posting Date" < PostingDateThreshold then begin
            LogError(StagingHeader, 'Posting Date is older than 60 days.');
            ValidationFailed := true;
        end;

        // ✅ 2. Validate Vendor
        VendorRec.Reset();
        VendorRec.SetRange("Marchent Code", StagingHeader."Vendor No.");
        if not VendorRec.FindFirst() then begin
            LogError(StagingHeader, 'Vendor does not exist. Skipping record.');
            ValidationFailed := true;
        end;
        VendNo := VendorRec."No.";

        // ✅ 3. Validate Vendor Invoice No.
        if StagingHeader."Vendor Invoice No." = '' then begin
            LogError(StagingHeader, 'Vendor Invoice No. is required.');
            ValidationFailed := true;
        end;

        // ✅ 4. Validate Payment Method
        if StagingHeader."Payment Method" <> 'C' then begin
            LogError(StagingHeader, 'Only Payment Method "C" is allowed.');
            ValidationFailed := true;
        end;
        // ✅ 3. Validate Vendor Invoice No.
        if StagingHeader."Location Code" = '' then begin
            LogError(StagingHeader, 'Location Code is required.');
            ValidationFailed := true;
        end;
        // ✅ 3. Validate Vendor Invoice No.
        if StagingHeader."Location Code (Recepient)" <> '' then begin
            LogError(StagingHeader, 'Location Code(Recepient) Must be Blank.');
            ValidationFailed := true;
        end;
        if ValidationFailed then
            SkipCurrentRecord(StagingHeader)
        else begin
            // ✅ No errors found, create the purchase invoice
            ManualDriverid := '';
            Stg_Vildrivermaster.Reset();
            Stg_Vildrivermaster.SetRange("Driver Id", DriverId);
            if Stg_Vildrivermaster.FindFirst() then
                ManualDriverid := Stg_Vildrivermaster.Manual_Driver_Code;
            PurchHeader.Init();
            PurchHeader.Validate("Document Type", PurchHeader."Document Type"::Invoice);
            PurchHeader.Validate("No.", StagingHeader."Document No.");
            PurchHeader.Validate("Buy-from Vendor No.", VendNo);
            PurchHeader.Validate("Posting Date", StagingHeader."Posting Date");
            GetMonthName(Date2DMY(PurchHeader."Posting Date", 2));
            Year := Date2DMY(PurchHeader."Posting Date", 3);
            PurchHeader.Validate("Vendor Posting Group", 'DOMESTIC');
            PurchHeader.Validate("Document Date", StagingHeader."Posting Date");
            PurchHeader.Validate("Vendor Invoice No.", StagingHeader."Vendor Invoice No.");
            PurchHeader.Validate("Location Code", StagingHeader."Branch Code");
            PurchHeader.Validate("Vendor GST Reg. No.", VendorRec."GST Registration No.");
            PurchHeader.Validate("Integrated Mst", true);
            PurchHeader."Doc Type" := StagingHeader."Doc Type";// AB_KPPL 180825
            if not PurchHeader.Insert() then begin
                LogError(StagingHeader, GetLastErrorText());
                SkipCurrentRecord(StagingHeader);
            end;
            PurchHeader.Validate("Shortcut Dimension 1 Code", StagingHeader."Branch Code");
            PurchHeader.Validate("Shortcut Dimension 2 Code", (MonName + '-' + Format(Year)));
            PurchHeader.Validate("Vehicle No.", StagingHeader."Vehicle No.");
            PurchHeader.Modify();
            StagingDetail.Reset();
            StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");
            StagingDetail.SetRange(DocumentType, StagingHeader."Doc Type");
            if StagingDetail.FindSet() then
                repeat
                    if (StagingDetail.HSNNo = '') and (StagingDetail.SACNo = '') then begin
                        LogError(StagingHeader, 'HSN Must NOT be Blank.');
                        ValidationFailed := true;
                    end;
                    if (StagingDetail.HSNNo = StagingDetail.SACNo) then begin
                        LogError(StagingHeader, 'HSN Must NOT be Same');
                        ValidationFailed := true;
                        exit;
                    end;
                until StagingDetail.Next() = 0;

            Clear(HSNList);
            StagingDetail.Reset();
            StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");
            if StagingDetail.FindSet() then
                repeat
                    if not HSNList.Contains(StagingDetail.HSNNo) then
                        HSNList.Add(StagingDetail.HSNNo);
                until StagingDetail.Next() = 0;

            foreach HSNCode in HSNList do begin
                TotalGSTBaseAmount := 0;
                TotalCGSTAmount := 0;
                TotalSGSTAmount := 0;

                StagingDetail.Reset();
                StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");
                StagingDetail.SetRange(HSNNo, HSNCode);

                if StagingDetail.FindSet() then
                    repeat
                        TotalGSTBaseAmount += StagingDetail.GSTBaseAmount;
                        TotalCGSTAmount += StagingDetail.CGSTAmount;
                        TotalSGSTAmount += StagingDetail.SGSTAmount;
                    until StagingDetail.Next() = 0;
                EmistSetup.Reset();
                EmistSetup.SetRange(DocType, StagingDetail.DocumentType);
                if not EmistSetup.FindFirst() then
                    Error('No G/L Account found for Document Type: %1', StagingDetail.DocumentType)
                else
                    GlAccount := EmistSetup."G/L Accounts";

                PurchLine.Reset();
                PurchLine.SetRange("Document Type", PurchHeader."Document Type");
                PurchLine.SetRange("Document No.", PurchHeader."No.");
                if PurchLine.FindLast() then
                    PurchLine."Line No." := PurchLine."Line No." + 10000
                else
                    PurchLine."Line No." := 10000; // Start from 10000 if no lines exist
                PurchLine.Init();
                PurchLine.Validate("Document Type", PurchHeader."Document Type");
                PurchLine.Validate("Document No.", PurchHeader."No.");
                PurchLine.Validate("Line No.", PurchLine."Line No.");
                PurchLine.Validate(Type, PurchLine.Type::"G/L Account");
                PurchLine.Validate("No.", GlAccount);
                PurchLine.Validate(Quantity, 1);
                PurchLine.Validate("Direct Unit Cost", TotalGSTBaseAmount);
                PurchLine.Validate("Amount", TotalGSTBaseAmount);

                Rec_Hsn.Reset();
                Rec_Hsn.SetRange(Code, HSNCode);
                Rec_Hsn.SetRange(ISSAC, true);
                if Rec_Hsn.FindFirst() then begin
                    PurchLine.Validate("GST Group Code", Rec_Hsn."GST Group Code");
                    PurchLine.Validate("HSN/SAC Code", HSNCode);
                    if HSNCode = '' then
                        PurchLine.Validate("HSN/SAC Code", StagingDetail.SACNo);
                    PurchLine.Validate("GST Credit", PurchLine."GST Credit"::Availment);
                end;
                PurchLine.Insert(true);
            end;
            StagingHeader."Doc Created" := true;
            StagingHeader."Doc No." := PurchHeader."No.";
            StagingHeader.Modify();

        end;

    end;

    procedure ProcessPurchaseInvoiceIBT(StagingHeader: Record "Staging_E-mist_Trans_Header")
    var
        StagingDetail: Record "Staging_E-mist_Trans_Detail";
        PurchHeader: Record "Purchase Header";
        PurchLine: Record "Purchase Line";
        VendorRec: Record Vendor;
        EmistSetup: Record "E-Mist Setup";
        HSNList: List of [Code[20]];
        Rec_Hsn: Record "HSN/SAC";
        HSNCode: Code[20];
        TotalGSTBaseAmount, TotalCGSTAmount, TotalSGSTAmount : Decimal;
        ErrorMessage: Text;
        CurrentDate, PostingDateThreshold : Date;
        GlAccount: Code[20];
        ValidationFailed: Boolean;
        VendNo: Code[20];
    begin
        CurrentDate := WorkDate();
        PostingDateThreshold := CalcDate('-60D', CurrentDate);



        if StagingHeader."Location Code (Recepient)" <> StagingHeader."Location Code" then begin
            ValidationFailed := false;

            PurchaseInvHeader.SetCurrentKey("Pre-Assigned No.");
            PurchaseInvHeader.SetRange("Pre-Assigned No.", StagingHeader."Document No.");
            if PurchaseInvHeader.FindFirst() then begin
                LogError(StagingHeader, 'Posted Entry already exist');
                ValidationFailed := true;
            end;

            if StagingHeader."Posting Date" < PostingDateThreshold then begin
                LogError(StagingHeader, 'Posting Date is older than 60 days.');
                ValidationFailed := true;
            end;

            VendorRec.Reset();
            VendorRec.SetRange("Marchent Code", StagingHeader."Vendor No.");
            if not VendorRec.FindFirst() then begin
                LogError(StagingHeader, 'Vendor does not exist. Skipping record.');
                ValidationFailed := true;
            end;
            VendNo := VendorRec."No.";


            if StagingHeader."Vendor Invoice No." = '' then begin
                LogError(StagingHeader, 'Vendor Invoice No. is required.');
                ValidationFailed := true;
            end;
            Clear(MonName);
            Clear(Year);

            if StagingHeader."Payment Method" <> 'C' then begin
                LogError(StagingHeader, 'Only Payment Method "C" is allowed.');
                ValidationFailed := true;
            end;

            if StagingHeader."Location Code" = '' then begin
                LogError(StagingHeader, 'Location Code is required.');
                ValidationFailed := true;
            end;

            if StagingHeader."Location Code (Recepient)" = '' then begin
                LogError(StagingHeader, 'Location Code(Recepient) is required.');
                ValidationFailed := true;
            end;

            if StagingHeader."Location Code (Recepient)" = StagingHeader."Location Code" then begin
                LogError(StagingHeader, 'Location Code(Recepient) Should not same as Location code');
                ValidationFailed := true;
            end;
            if ValidationFailed then
                SkipCurrentRecord(StagingHeader)
            else begin

                PurchHeader.Init();
                PurchHeader.Validate("Document Type", PurchHeader."Document Type"::Invoice);
                PurchHeader.Validate("No.", StagingHeader."Document No.");
                PurchHeader.Validate("Buy-from Vendor No.", VendNo);
                PurchHeader.Validate("Posting Date", StagingHeader."Posting Date");
                GetMonthName(Date2DMY(PurchHeader."Posting Date", 2));
                Year := Date2DMY(PurchHeader."Posting Date", 3);
                PurchHeader.Validate("Vendor Posting Group", 'DOMESTIC');
                PurchHeader.Validate("Document Date", StagingHeader."Posting Date");
                PurchHeader.Validate("Vendor Invoice No.", StagingHeader."Vendor Invoice No.");
                PurchHeader.Validate("Location Code", StagingHeader."Branch Code");
                PurchHeader.Validate("Vendor GST Reg. No.", VendorRec."GST Registration No.");
                PurchHeader.Validate(IBT, true);
                PurchHeader.Validate("Loc Rec", StagingHeader."Location Code (Recepient)");
                PurchHeader."Doc Type" := StagingHeader."Doc Type";// AB_KPPL 180825
                PurchHeader.Validate("Integrated Mst", true);
                if not PurchHeader.Insert() then begin
                    LogError(StagingHeader, GetLastErrorText());
                    SkipCurrentRecord(StagingHeader);
                end;
                PurchHeader.Validate("Shortcut Dimension 1 Code", StagingHeader."Branch Code");
                PurchHeader.Validate("Shortcut Dimension 2 Code", (MonName + '-' + Format(Year)));
                PurchHeader.Validate("Vehicle No.", StagingHeader."Vehicle No.");
                PurchHeader.Modify();
                // ✅ 5. Validate HSN/SAC
                StagingDetail.Reset();
                StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");
                StagingDetail.SetRange(DocumentType, StagingHeader."Doc Type");
                if StagingDetail.FindSet() then
                    repeat
                        if (StagingDetail.HSNNo = '') and (StagingDetail.SACNo = '') then begin
                            LogError(StagingHeader, 'HSN Must NOT be Blank.');
                            ValidationFailed := true;
                        end;
                        if (StagingDetail.HSNNo = StagingDetail.SACNo) then begin
                            LogError(StagingHeader, 'HSN Must NOT be Same');
                            ValidationFailed := true;
                        end;
                    until StagingDetail.Next() = 0;

                // ✅ Group by HSN for GST Calculation
                Clear(HSNList);
                StagingDetail.Reset();
                StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");
                if StagingDetail.FindSet() then
                    repeat
                        if not HSNList.Contains(StagingDetail.HSNNo) then
                            HSNList.Add(StagingDetail.HSNNo);
                    until StagingDetail.Next() = 0;

                foreach HSNCode in HSNList do begin
                    TotalGSTBaseAmount := 0;
                    TotalCGSTAmount := 0;
                    TotalSGSTAmount := 0;

                    StagingDetail.Reset();
                    StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");
                    StagingDetail.SetRange(HSNNo, HSNCode);

                    if StagingDetail.FindSet() then
                        repeat
                            TotalGSTBaseAmount += StagingDetail.GSTBaseAmount;
                            TotalCGSTAmount += StagingDetail.CGSTAmount;
                            TotalSGSTAmount += StagingDetail.SGSTAmount;
                        until StagingDetail.Next() = 0;

                    // 3. Get IGST % from Staging Detail
                    StagingDetail.Reset();
                    StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");
                    StagingDetail.SetRange(documentType, StagingHeader."Doc Type");
                    StagingDetail.SetRange(HSNNo, HSNCode);
                    if StagingDetail.FindFirst() then
                        IGSTPercent := StagingDetail.IGSTPercentage;

                    // 5. Find GST Group Code where IGST % matches in HSN Table
                    Rec_Hsn.Reset();
                    Rec_Hsn.SetRange(Code, HSNCode);
                    Rec_Hsn.SetRange("GST Group Code", Format(IGSTPercent));
                    if Rec_Hsn.FindFirst() then
                        GSTGroupCode := Rec_Hsn."GST Group Code";

                    EmistSetup.Reset();
                    EmistSetup.SetRange(DocType, StagingDetail.DocumentType);
                    EmistSetup.SetRange(ISIBTGL, true);
                    if not EmistSetup.FindFirst() then
                        Error('No G/L Account found for Document Type: %1', StagingDetail.DocumentType)
                    else
                        GlAccount := EmistSetup."G/L Accounts";

                    PurchLine.Reset();
                    PurchLine.SetRange("Document Type", PurchHeader."Document Type");
                    PurchLine.SetRange("Document No.", PurchHeader."No.");
                    if PurchLine.FindLast() then
                        PurchLine."Line No." := PurchLine."Line No." + 10000
                    else
                        PurchLine."Line No." := 10000; // Start from 10000 if no lines exist
                    PurchLine.Init();
                    PurchLine.Validate("Document Type", PurchHeader."Document Type");
                    PurchLine.Validate("Document No.", PurchHeader."No.");
                    PurchLine.Validate("Line No.", PurchLine."Line No.");
                    PurchLine.Validate(Type, PurchLine.Type::"G/L Account");
                    PurchLine.Validate("No.", GlAccount);
                    PurchLine.Validate(Quantity, 1);
                    PurchLine.Validate("Direct Unit Cost", TotalGSTBaseAmount);
                    PurchLine.Validate("Amount", TotalGSTBaseAmount);
                    PurchLine.IsGen := true;
                    PurchLine.SetRange("Document Type", PurchHeader."Document Type"::Invoice);
                    PurchLine.SetRange("Document No.", PurchHeader."No.");
                    if PurchLine.FindFirst() then begin
                        PurchLine."Loc Rec" := PurchHeader."Loc Rec";
                    end;
                    Rec_Hsn.Reset();
                    Rec_Hsn.SetRange(Code, HSNCode);
                    Rec_Hsn.SetRange(ISSAC, true);
                    if Rec_Hsn.FindFirst() then begin
                        PurchLine.Validate("GST Group Code", Rec_Hsn."GST Group Code");
                        if StagingDetail.IGSTPercentage <> 0 then begin
                            PurchLine.Validate("GST Group Code", GSTGroupCode);
                        end;
                        PurchLine.Validate("HSN/SAC Code", HSNCode);
                        if HSNCode = '' then
                            PurchLine.Validate("HSN/SAC Code", StagingDetail.SACNo);
                        PurchLine.Validate("GST Credit", PurchLine."GST Credit"::Availment);
                    end;
                    PurchLine.Insert(true);
                    PurchLine.Validate("Loc Rec", PurchHeader."Loc Rec");
                    PurchLine."Doc Type" := StagingDetail.DocumentType;
                    PurchLine.Modify();
                end;

                // ✅ Mark Document as Created
                StagingHeader."Doc Created" := true;
                StagingHeader."Doc No." := PurchHeader."No.";
                StagingHeader.Modify();
            end;
        end;

        COMMIT;
    end;



    procedure CreateGen643(StagingHeader: Record "Staging_E-mist_Trans_Header")
    var
        StagingDetail: Record "Staging_E-mist_Trans_Detail";
        GenJnlLine: Record "Gen. Journal Line";
        GenJnlBatch: Record "Gen. Journal Batch";
        GenJnlTemplate: Code[20];
        GenJnlBatchName: Code[20];
        LineNo: Integer;
        FixedIBTGLAccount: Code[20]; // Fixed G/L Account No. for IBT
        GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line";
        EmistSetup: Record "E-Mist Setup";
        GlAccount: Code[20];
        GlAccountDeb: Code[20];
        ValidationFailed: Boolean;
        CurrentDate, PostingDateThreshold : Date;
        VendorRec: Record Vendor;
        VendNo: Code[20];
        GLSetup: Record "General Ledger Setup";
        IsTrue: Boolean;
        Stg_Vildrivermaster: Record Stg_VIL_Mst_DriverMaster;
        DriverId: Code[20];
        ManualDriverid: Code[20];
    begin
        // Set Journal Template & Batch
        GLSetup.Get();
        CurrentDate := WorkDate;
        PostingDateThreshold := CalcDate('-60D', CurrentDate);
        Clear(GenJnlLine);


        ValidationFailed := false;

        GLEntry.SetCurrentKey("Document No.");
        GLEntry.Reset();
        GLEntry.SetRange("Document No.", StagingHeader."Document No.");
        if GLEntry.FindFirst() then begin
            LogError(StagingHeader, 'Posted Entry already exist');
            ValidationFailed := true;
        end;
        // ✅ 1. Validate Posting Date
        if StagingHeader."Posting Date" < PostingDateThreshold then begin
            LogError(StagingHeader, 'Posting Date is older than 60 days.');
            ValidationFailed := true;
        end;
        VendorRec.Reset();
        VendorRec.SetRange(Emist_vendCode, StagingHeader."Vendor No.");
        if not VendorRec.FindFirst() then begin
            LogError(StagingHeader, 'Vendor does not exist. Skipping record.');
            ValidationFailed := true;
        end;
        VendNo := VendorRec."No.";

        // ✅ 3. Validate Vendor Invoice No.
        if StagingHeader."Location Code" = '' then begin
            LogError(StagingHeader, 'Location Code is required.');
            ValidationFailed := true;
        end;
        // ✅ 3. Validate Vendor Invoice No.
        if StagingHeader."Location Code (Recepient)" <> '' then begin
            LogError(StagingHeader, 'Location Code(Recepient) is required.');
            ValidationFailed := true;
        end;

        if StagingHeader."Driver No." = '' then begin
            LogError(StagingHeader, 'Driver No. is required.');
            ValidationFailed := true;
        end;

        if StagingHeader."Vehicle No." = '' then begin
            LogError(StagingHeader, 'Vehicle No. is required.');
            ValidationFailed := true;
        end;

        if ValidationFailed then
            SkipCurrentRecord(StagingHeader)
        else begin
            GenJnlLine.Reset();
            GenJnlLine.SetRange("Journal Template Name", 'GENERAL');
            GenJnlLine.SetRange("Journal Batch Name", 'E-MIST');
            if GenJnlLine.FindLast() then
                LineNo := GenJnlLine."Line No." + 10000
            else
                LineNo := 10000;

            GenJnlTemplate := 'GENERAL';
            GenJnlBatchName := 'E-MIST';
            // 🔹 **Insert a Single General Journal Line**
            StagingDetail.Reset();
            StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");

            if StagingDetail.FindSet() then
                repeat
                    EmistSetup.Reset();
                    EmistSetup.SetRange(DocType, StagingDetail.DocumentType);
                    if not EmistSetup.FindFirst() then begin
                        LogError(StagingHeader, 'No G/L Account found');
                        ValidationFailed := true
                    end else
                        GlAccount := GLSetup."ORM G/L Account Cr.";
                    GlAccountDeb := EmistSetup."G/L Accounts Deb";
                    // 🔹 **Insert Journal Line Per Staging Line**
                    // Month
                    Clear(MDate);
                    Clear(IMon);
                    Clear(Year);
                    Clear(MonName);
                    MDate := StagingHeader."Posting Date";
                    IMon := Date2DMY(MDate, 2);
                    GetMonthName(IMon);
                    Year := Date2DMY(MDate, 3);
                    ManualDriverid := '';
                    Stg_Vildrivermaster.Reset();
                    Stg_Vildrivermaster.SetRange("Driver Id", StagingHeader."Driver No.");
                    if Stg_Vildrivermaster.FindFirst() then
                        ManualDriverid := Stg_Vildrivermaster.Manual_Driver_Code;

                    GenJnlLine.Init();
                    GenJnlLine."Journal Template Name" := GenJnlTemplate;
                    GenJnlLine."Journal Batch Name" := GenJnlBatchName;
                    GenJnlLine."Line No." := LineNo;
                    GenJnlLine.Validate("Posting Date", StagingHeader."Posting Date");
                    GenJnlLine.Validate("Document Type", GenJnlLine."Document Type"::Payment);
                    GenJnlLine.Validate("Document No.", StagingHeader."Document No.");
                    GenJnlLine.Validate("Account Type", GenJnlLine."Account Type"::"G/L Account");
                    GenJnlLine.Validate("Account No.", GlAccountDeb);
                    GenJnlLine.Validate(Amount, StagingHeader.Amount); // LStagingDetail.GSTBaseAmount // AB 150725
                    GenJnlLine.Validate("Bal. Account Type", GenJnlLine."Bal. Account Type"::"G/L Account");
                    GenJnlLine.Validate("Bal. Account No.", GlAccount);
                    GenJnlLine.Validate("Location Code", StagingHeader."Location Code");
                    GenJnlLine.Validate("Shortcut Dimension 1 Code", StagingHeader."Location Code");
                    GenJnlLine.Validate("Vehicle No.", StagingHeader."Vehicle No.");
                    GenJnlLine.Validate("Driver Code", StagingHeader."Driver No.");
                    GenJnlLine.Validate("THC No.", StagingHeader."THC No.");
                    GenJnlLine.Validate("Manual Driver Code", ManualDriverid);
                    GenJnlLine.Validate("Shortcut Dimension 2 Code", (MonName + '-' + Format(Year)));
                    GenJnlLine.Validate("Integrated Mst", true);
                    GenJnlLine.Insert(true);

                    GenJnlLine.Modify();
                    LineNo += 10000; // Increment Line No. for the next line
                    IsTrue := true;
                until StagingDetail.Next() = 0;
            if IsTrue then begin
                StagingHeader."Doc Created" := true;
                StagingHeader."Doc No." := GenJnlLine."Document No.";
                StagingHeader.Modify();
            end;

        end;

    end;


    local procedure LogError(var
                                     StagingRecord: Record "Staging_E-mist_Trans_Header";
                                     ErrorMessage: Text)
    begin
        StagingRecord.Error := true;
        StagingRecord."Error Message" := ErrorMessage;
        StagingRecord.Modify();
        // COMMIT;
    end;

    local procedure SkipCurrentRecord(var StagingRecord: Record "Staging_E-mist_Trans_Header")
    begin

        exit;
    end;

    procedure GetDimensionSetIDForLocation(LocCode: Code[20]): Integer;
    var
        TempDimSetEntry: Record "Dimension Set Entry" temporary;
        DimMgt: Codeunit DimensionManagement;
        DimSetID: Integer;
    begin
        TempDimSetEntry.Reset();
        TempDimSetEntry.DeleteAll();

        TempDimSetEntry.Init();
        TempDimSetEntry."Dimension Code" := 'PROJECT';
        TempDimSetEntry."Dimension Value ID" := GetDimensionValueID(LocCode);
        if TempDimSetEntry."Dimension Value ID" = 0 then
            ERROR('Failed to get Dimension Value ID for Location Code: %1', LocCode);

        TempDimSetEntry.Insert();

        DimSetID := DimMgt.GetDimensionSetID(TempDimSetEntry);

        if DimSetID = 0 then
            ERROR('Generated DimSetID for Location %1: %2 is invalid', LocCode, DimSetID);

        exit(DimSetID);
    end;

    procedure GetDimensionValueID(LocCode: Code[20]): Integer;
    var
        DimValue: Record "Dimension Value";
    begin
        if DimValue.Get('PROJECT', LocCode) then
            exit(DimValue."Dimension Value ID")
        else
            exit(0);
    end;

    procedure UpdateAlternateReferenceInvoiveNo(Rec: Record "Purchase Header"; InvoiceNo: code[20])
    var
        ReferenceInvoiceNo: Record "Reference Invoice No.";
    begin
        ReferenceInvoiceNo.SetRange("Document No.", Rec."No.");
        ReferenceInvoiceNo.SetRange("Source Type", ReferenceInvoiceNo."Source Type"::Vendor);
        case rec."Document Type" of
            rec."Document Type"::"Return Order":
                ReferenceInvoiceNo.SetRange("Document Type", ReferenceInvoiceNo."Document Type"::"Return Order");
            rec."Document Type"::"Credit Memo":
                ReferenceInvoiceNo.SetRange("Document Type", ReferenceInvoiceNo."Document Type"::"Credit Memo");
            rec."Document Type"::Order:
                ReferenceInvoiceNo.SetRange("Document Type", ReferenceInvoiceNo."Document Type"::Order);
            rec."Document Type"::Invoice:
                ReferenceInvoiceNo.SetRange("Document Type", ReferenceInvoiceNo."Document Type"::Invoice);

        end;
        ReferenceInvoiceNo.SetRange("Source No.", Rec."Buy-from Vendor No.");
        ReferenceInvoiceNo.DeleteAll();

        ReferenceInvoiceNo.SetRange("Document No.", Rec."No.");
        ReferenceInvoiceNo.SetRange("Source Type", ReferenceInvoiceNo."Source Type"::Vendor);
        case rec."Document Type" of
            rec."Document Type"::"Return Order":
                ReferenceInvoiceNo.SetRange("Document Type", ReferenceInvoiceNo."Document Type"::"Return Order");
            rec."Document Type"::"Credit Memo":
                ReferenceInvoiceNo.SetRange("Document Type", ReferenceInvoiceNo."Document Type"::"Credit Memo");
            rec."Document Type"::Order:
                ReferenceInvoiceNo.SetRange("Document Type", ReferenceInvoiceNo."Document Type"::Order);
            rec."Document Type"::Invoice:
                ReferenceInvoiceNo.SetRange("Document Type", ReferenceInvoiceNo."Document Type"::Invoice);

        end;
        ReferenceInvoiceNo.SetRange("Source No.", Rec."Buy-from Vendor No.");
        if not ReferenceInvoiceNo.FindFirst() then begin
            ReferenceInvoiceNo.Init();
            case rec."Document Type" of
                rec."Document Type"::"Return Order":
                    ReferenceInvoiceNo."Document Type" := ReferenceInvoiceNo."Document Type"::"Return Order";
                rec."Document Type"::"Credit Memo":
                    ReferenceInvoiceNo."Document Type" := ReferenceInvoiceNo."Document Type"::"Credit Memo";
                rec."Document Type"::Order:
                    ReferenceInvoiceNo."Document Type" := ReferenceInvoiceNo."Document Type"::Order;
                rec."Document Type"::Invoice:
                    ReferenceInvoiceNo."Document Type" := ReferenceInvoiceNo."Document Type"::Invoice;
            end;
            ReferenceInvoiceNo."Document No." := Rec."No.";
            ReferenceInvoiceNo."Source Type" := ReferenceInvoiceNo."Source Type"::Vendor;
            ReferenceInvoiceNo."Source No." := Rec."Buy-from Vendor No.";
            ReferenceInvoiceNo."Alternate Invoice No" := InvoiceNo;
            ReferenceInvoiceNo.Verified := true;
            ReferenceInvoiceNo.Insert();
        end;

    end;

    procedure GetMonthName(IMonth: Integer)
    begin
        case IMonth of
            1:
                MonName := 'JAN';
            2:
                MonName := 'FEB';
            3:
                MonName := 'MAR';
            4:
                MonName := 'APR';
            5:
                MonName := 'MAY';
            6:
                MonName := 'JUN';
            7:
                MonName := 'AUG';
            8:
                MonName := 'AUG';
            9:
                MonName := 'SEP';
            10:
                MonName := 'OCT';
            11:
                MonName := 'NOV';
            12:
                MonName := 'DEC'
        end;
    end;



    var

        I_purhead: Record "Purchase Header";
        I_Purline: Record "Purchase Line";
        success: Boolean;
        varLineNo: Integer;
        IGSTPercent: Integer;
        GSTGroupCode: Code[10];
        DimSetIDP: Integer;
        MDate: Date;
        IMon: Integer;
        Year: Integer;
        MonName: Code[20];
}