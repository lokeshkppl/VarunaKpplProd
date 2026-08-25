codeunit 50031 "E-Mist Data process"
{
    procedure ProcessPurchaseInvoice()
    var
        Staging_Emist_Trans_Header1: Record "Staging_E-mist_Trans_Header";
        Staging_Emist_Trans_Detail1: Record "Staging_E-mist_Trans_Detail";
        I_purhead: Record "Purchase Header";
        I_Purline: Record "Purchase Line";
        HSNList: List of [Code[20]];
        HSNCode: Code[20];
        success: Boolean;
        TotalGSTBaseAmount: Decimal;
        TotalCGSTAmount: Decimal;
        TotalSGSTAmount: Decimal;
        Rec_Hsn: Record "HSN/SAC";
    begin
        Staging_Emist_Trans_Header1.Reset();
        Staging_Emist_Trans_Header1.SetRange(Error, false);
        Staging_Emist_Trans_Header1.SetRange("Doc Created", false);
        Staging_Emist_Trans_Header1.SetRange("Doc No.", '');
        Staging_Emist_Trans_Header1.SetFilter("Doc Type", '587|619|1001');
        Staging_Emist_Trans_Header1.SetFilter("Document No.", '<>%1', '');

        if Staging_Emist_Trans_Header1.FindSet() then
            repeat
                ClearLastError();
                I_purhead.Init();
                I_purhead.Validate("Document Type", I_purhead."Document Type"::Invoice);
                I_purhead.Validate("No.", Staging_Emist_Trans_Header1."Document No.");
                I_Purline.Reset();
                I_Purline.SetRange("Document Type", I_Purline."Document Type"::Invoice);
                I_Purline.SetRange("Document No.", I_purhead."No.");
                I_Purline.DeleteAll();
                if I_purhead.Insert() then;

                success := CreateDocument(I_purhead, Staging_Emist_Trans_Header1);
                if not success then begin
                    Staging_Emist_Trans_Header1.Error := true;
                    Staging_Emist_Trans_Header1."Error Message" := GetLastErrorText();
                    Staging_Emist_Trans_Header1."Doc Created" := false;
                    Staging_Emist_Trans_Header1.Modify();
                end;
                I_purhead.Modify();
                // Collect Unique HSN Codes
                Clear(HSNList);
                Staging_Emist_Trans_Detail1.Reset();
                Staging_Emist_Trans_Detail1.SetRange(DocumentNo, Staging_Emist_Trans_Header1."Document No.");
                Staging_Emist_Trans_Detail1.SetRange(DocumentType, Staging_Emist_Trans_Header1."Doc Type");

                if Staging_Emist_Trans_Detail1.FindSet() then
                    repeat
                        if not HSNList.Contains(Staging_Emist_Trans_Detail1.HSNNo) then
                            HSNList.Add(Staging_Emist_Trans_Detail1.HSNNo);
                    until Staging_Emist_Trans_Detail1.Next() = 0;

                // Process each unique HSN and create a single line per HSN
                foreach HSNCode in HSNList do begin
                    TotalGSTBaseAmount := 0;
                    TotalCGSTAmount := 0;
                    TotalSGSTAmount := 0;

                    Staging_Emist_Trans_Detail1.Reset();
                    Staging_Emist_Trans_Detail1.SetRange(DocumentNo, Staging_Emist_Trans_Header1."Document No.");
                    Staging_Emist_Trans_Detail1.SetRange(DocumentType, Staging_Emist_Trans_Header1."Doc Type");
                    Staging_Emist_Trans_Detail1.SetRange(HSNNo, HSNCode);
                    if Staging_Emist_Trans_Detail1.FindSet() then
                        repeat
                            TotalGSTBaseAmount += Staging_Emist_Trans_Detail1.GSTBaseAmount;
                            TotalCGSTAmount += Staging_Emist_Trans_Detail1.CGSTAmount;
                            TotalSGSTAmount += Staging_Emist_Trans_Detail1.SGSTAmount;
                        until Staging_Emist_Trans_Detail1.Next() = 0;

                    I_Purline.Init();
                    I_Purline."Document No." := I_purhead."No.";
                    success := CreateDocumentLine(I_Purline, Staging_Emist_Trans_Detail1);
                    I_Purline.Validate("Direct Unit Cost", TotalGSTBaseAmount);
                    I_Purline.Validate("Amount", TotalGSTBaseAmount);
                    Rec_Hsn.Reset();
                    Rec_Hsn.SetRange(Code, HSNCode);
                    Rec_Hsn.SetRange(ISSAC, true);
                    if Rec_Hsn.FindFirst() then begin
                        I_Purline.Validate("GST Group Code", Rec_Hsn."GST Group Code");
                        I_Purline.Validate("HSN/SAC Code", HSNCode);
                        I_Purline.Validate("GST Credit", I_Purline."GST Credit"::Availment);
                    end;
                    I_Purline.Insert(true);
                    if not success then begin
                        Staging_Emist_Trans_Header1.Error := true;
                        Staging_Emist_Trans_Header1."Error Message" := GetLastErrorText();
                        Staging_Emist_Trans_Header1."Doc Created" := false;
                        Staging_Emist_Trans_Header1.Modify();
                    end;
                    I_Purline.Modify();
                    UpdateGSTAmountInfo(I_Purline."Document No.");

                end;
                Staging_Emist_Trans_Header1.Error := false;
                Staging_Emist_Trans_Header1."Doc Created" := true;
                Staging_Emist_Trans_Header1."Doc No." := I_purhead."No.";
                Staging_Emist_Trans_Header1.Modify();
            until Staging_Emist_Trans_Header1.Next() = 0;
    end;


    [TryFunction]
    procedure CreateDocument(var PurchHeader: Record "Purchase Header"; DetailsHeader: Record "Staging_E-mist_Trans_Header")
    var
        Rec_vend: Record Vendor;
        VendNo: Code[20];
    begin
        Rec_vend.Reset();
        Rec_vend.SetRange(Emist_vendCode, DetailsHeader."Vendor No.");
        if not Rec_vend.FindFirst() then
            exit
        else begin
            VendNo := Rec_vend."No.";
            PurchHeader.Validate("Buy-from Vendor No.", VendNo);
            PurchHeader.Validate("Vendor GST Reg. No.", Rec_vend."GST Registration No.");
        end;

        PurchHeader.Validate("Posting Date", DetailsHeader."Posting Date");
        PurchHeader.Validate("Vendor Posting Group", 'DOMESTIC');
        PurchHeader.Validate("Document Date", DetailsHeader."Posting Date");
        PurchHeader.Validate("Vendor Invoice No.", DetailsHeader."Vendor Invoice No.");
        PurchHeader.Validate("Location Code", DetailsHeader."Branch Code");
        PurchHeader."Shortcut Dimension 1 Code" := DetailsHeader."Branch Code";
    end;

    [TryFunction]
    procedure CreateDocumentLine(var PurchLine: Record "Purchase Line"; DetailsLine: Record "Staging_E-mist_Trans_Detail")
    var
        EmistSetup: Record "E-Mist Setup";
        GlAccount: Code[20];
        Rec_Hsn: Record "HSN/SAC";
        Rec_PureHead: Record "Purchase Header";
        lPurchaseHeader: Record "Purchase Header";
        TaxTransactionValue: Record "Tax Transaction Value";
        TaxRecordID: RecordId;
        lPurchaseLine: Record "Purchase Line";
    begin
        Rec_PureHead.Reset();
        Rec_PureHead.SetRange("No.", DetailsLine.DocumentNo);
        if Rec_PureHead.FindFirst() then begin
            PurchLine.Validate("Document Type", PurchLine."Document Type"::Invoice);
            PurchLine.Validate("Document No.", DetailsLine.DocumentNo);
        end;

        EmistSetup.Reset();
        EmistSetup.SetRange(DocType, DetailsLine.DocumentType);
        if not EmistSetup.FindFirst() then
            Error('No G/L Account found for Document Type: %1', DetailsLine.DocumentType)
        else
            GlAccount := EmistSetup."G/L Accounts";

        varLineNo := varLineNo + 10000;
        PurchLine."Line No." := varLineNo;
        PurchLine.Validate(Type, PurchLine.Type::"G/L Account");
        PurchLine.Validate("No.", EmistSetup."G/L Accounts");
        PurchLine.Validate(Quantity, 1);
    end;
    //Create Credit Memo
    procedure ProcessPurchaseCreditmemo()
    var
        Staging_Emist_Trans_Header1: Record "Staging_E-mist_Trans_Header";
        Staging_Emist_Trans_Detail1: Record "Staging_E-mist_Trans_Detail";
        I_purhead: Record "Purchase Header";
        I_Purline: Record "Purchase Line";
        HSNList: List of [Code[20]];
        HSNCode: Code[20];
        success: Boolean;
        TotalGSTBaseAmount: Decimal;
        TotalCGSTAmount: Decimal;
        TotalSGSTAmount: Decimal;
        Rec_Hsn: Record "HSN/SAC";
    begin
        Staging_Emist_Trans_Header1.Reset();
        Staging_Emist_Trans_Header1.SetRange(Error, false);
        Staging_Emist_Trans_Header1.SetRange("Doc Created", false);
        Staging_Emist_Trans_Header1.SetRange("Doc No.", '');
        Staging_Emist_Trans_Header1.SetFilter("Doc Type", '705');
        Staging_Emist_Trans_Header1.SetFilter("Document No.", '<>%1', '');

        if Staging_Emist_Trans_Header1.FindSet() then
            repeat
                ClearLastError();
                I_purhead.Init();
                I_purhead.Validate("Document Type", I_purhead."Document Type"::"Credit Memo");
                I_purhead.Validate("No.", Staging_Emist_Trans_Header1."Document No.");
                I_Purline.Reset();
                I_Purline.SetRange("Document Type", I_Purline."Document Type"::"Credit Memo");
                I_Purline.SetRange("Document No.", I_purhead."No.");
                I_Purline.DeleteAll();
                if I_purhead.Insert() then;

                success := CreateDocumentHeadCredit(I_purhead, Staging_Emist_Trans_Header1);
                if not success then begin
                    Staging_Emist_Trans_Header1.Error := true;
                    Staging_Emist_Trans_Header1."Error Message" := GetLastErrorText();
                    Staging_Emist_Trans_Header1."Doc Created" := false;
                end;
                I_purhead.Modify();

                // Collect Unique HSN Codes
                Clear(HSNList);
                Staging_Emist_Trans_Detail1.Reset();
                Staging_Emist_Trans_Detail1.SetRange(DocumentNo, Staging_Emist_Trans_Header1."Document No.");
                Staging_Emist_Trans_Detail1.SetRange(DocumentType, Staging_Emist_Trans_Header1."Doc Type");

                if Staging_Emist_Trans_Detail1.FindSet() then
                    repeat
                        if not HSNList.Contains(Staging_Emist_Trans_Detail1.HSNNo) then
                            HSNList.Add(Staging_Emist_Trans_Detail1.HSNNo);
                    until Staging_Emist_Trans_Detail1.Next() = 0;

                // Process each unique HSN and create a single line per HSN
                foreach HSNCode in HSNList do begin
                    TotalGSTBaseAmount := 0;
                    TotalCGSTAmount := 0;
                    TotalSGSTAmount := 0;

                    Staging_Emist_Trans_Detail1.Reset();
                    Staging_Emist_Trans_Detail1.SetRange(DocumentNo, Staging_Emist_Trans_Header1."Document No.");
                    Staging_Emist_Trans_Detail1.SetRange(DocumentType, Staging_Emist_Trans_Header1."Doc Type");
                    Staging_Emist_Trans_Detail1.SetRange(HSNNo, HSNCode);
                    if Staging_Emist_Trans_Detail1.FindSet() then
                        repeat
                            TotalGSTBaseAmount += Staging_Emist_Trans_Detail1.GSTBaseAmount;
                            TotalCGSTAmount += Staging_Emist_Trans_Detail1.CGSTAmount;
                            TotalSGSTAmount += Staging_Emist_Trans_Detail1.SGSTAmount;
                        until Staging_Emist_Trans_Detail1.Next() = 0;

                    I_Purline.Init();
                    I_Purline."Document No." := I_purhead."No.";
                    success := CreateDocumentLineCredit(I_Purline, Staging_Emist_Trans_Detail1);
                    I_Purline.Validate("Direct Unit Cost", TotalGSTBaseAmount);
                    I_Purline.Validate("Amount", TotalGSTBaseAmount);
                    Rec_Hsn.Reset();
                    Rec_Hsn.SetRange(Code, HSNCode);
                    Rec_Hsn.SetRange(ISSAC, true);
                    if Rec_Hsn.FindFirst() then begin
                        I_Purline.Validate("GST Group Code", Rec_Hsn."GST Group Code");
                        I_Purline.Validate("HSN/SAC Code", HSNCode);
                        I_Purline.Validate("GST Credit", I_Purline."GST Credit"::Availment);
                    end;
                    I_Purline.Insert(true);
                    if not success then begin
                        Staging_Emist_Trans_Header1.Error := true;
                        Staging_Emist_Trans_Header1."Error Message" := GetLastErrorText();
                        Staging_Emist_Trans_Header1."Doc Created" := false;
                        I_Purline.Modify();
                        UpdateGSTAmountInfo(I_Purline."Document No.");
                    end;
                end;
                Staging_Emist_Trans_Header1.Error := false;
                Staging_Emist_Trans_Header1."Doc Created" := true;
                Staging_Emist_Trans_Header1."Doc No." := I_purhead."No.";
                Staging_Emist_Trans_Header1.Modify();
            until Staging_Emist_Trans_Header1.Next() = 0;
    end;


    [TryFunction]
    procedure CreateDocumentHeadCredit(var PurchHeader: Record "Purchase Header"; DetailsHeader: Record "Staging_E-mist_Trans_Header")
    var
        Rec_vend: Record Vendor;
        VendNo: Code[20];
    begin
        VendNo := '';
        Rec_vend.Reset();
        Rec_vend.SetRange(Emist_vendCode, DetailsHeader."Vendor No.");
        if Rec_vend.FindFirst() then begin
            VendNo := Rec_vend."No.";
            PurchHeader.Validate("Buy-from Vendor No.", VendNo);
            PurchHeader.Validate("Vendor GST Reg. No.", Rec_vend."GST Registration No.");
        end;
        PurchHeader.Validate("Posting Date", DetailsHeader."Posting Date");
        PurchHeader.Validate("Vendor Posting Group", 'DOMESTIC');
        PurchHeader.Validate("Document Date", DetailsHeader."Posting Date");
        PurchHeader.Validate("Vendor Cr. Memo No.", DetailsHeader."Vendor Invoice No.");
        PurchHeader.Validate("Location Code", DetailsHeader."Branch Code");
        PurchHeader."Shortcut Dimension 1 Code" := DetailsHeader."Branch Code";
    end;

    [TryFunction]
    procedure CreateDocumentLineCredit(var PurchLine: Record "Purchase Line"; DetailsLine: Record "Staging_E-mist_Trans_Detail")
    var
        EmistSetup: Record "E-Mist Setup";
        GlAccount: Code[20];
        Rec_Hsn: Record "HSN/SAC";
        Rec_PureHead: Record "Purchase Header";
        lPurchaseHeader: Record "Purchase Header";
        TaxTransactionValue: Record "Tax Transaction Value";
        TaxRecordID: RecordId;
        lPurchaseLine: Record "Purchase Line";
    begin
        Rec_PureHead.Reset();
        Rec_PureHead.SetRange("No.", DetailsLine.DocumentNo);
        if Rec_PureHead.FindFirst() then begin
            PurchLine.Validate("Document Type", PurchLine."Document Type"::"Credit Memo");
            PurchLine.Validate("Document No.", DetailsLine.DocumentNo);
        end;

        EmistSetup.Reset();
        EmistSetup.SetRange(DocType, DetailsLine.DocumentType);
        if not EmistSetup.FindFirst() then
            Error('No G/L Account found for Document Type: %1', DetailsLine.DocumentType)
        else
            GlAccount := EmistSetup."G/L Accounts";
        varLineNo := varLineNo + 10000;
        PurchLine."Line No." := varLineNo;
        PurchLine.Validate(Type, PurchLine.Type::"G/L Account");
        PurchLine.Validate("No.", EmistSetup."G/L Accounts");
        PurchLine.Validate(Quantity, 1);
    end;

    //

    //for case doc type 643 and location<>'' and location(recipient)='' and vendor no.<>10233
    procedure ProcessPurchaseInvLocBlank()
    var
        Staging_Emist_Trans_Header1: Record "Staging_E-mist_Trans_Header";
        Staging_Emist_Trans_Detail1: Record "Staging_E-mist_Trans_Detail";
        I_purhead: Record "Purchase Header";
        I_Purline: Record "Purchase Line";
        HSNList: List of [Code[20]];
        HSNCode: Code[20];
        success: Boolean;
        TotalGSTBaseAmount: Decimal;
        TotalCGSTAmount: Decimal;
        TotalSGSTAmount: Decimal;
        Rec_Hsn: Record "HSN/SAC";
    begin
        Staging_Emist_Trans_Header1.Reset();
        Staging_Emist_Trans_Header1.SetRange(Error, false);
        Staging_Emist_Trans_Header1.SetRange("Doc Created", false);
        Staging_Emist_Trans_Header1.SetRange("Doc No.", '');
        Staging_Emist_Trans_Header1.SetFilter("Doc Type", '643');
        Staging_Emist_Trans_Header1.SetFilter("Vendor No.", '<>%1', '10223');
        Staging_Emist_Trans_Header1.SetFilter("Location Code", '<>%1', '');
        Staging_Emist_Trans_Header1.SetFilter("Location Code (Recepient)", '=%1', '');
        Staging_Emist_Trans_Header1.SetFilter("Document No.", '<>%1', '');
        if Staging_Emist_Trans_Header1.FindSet() then
            repeat
                ClearLastError();
                I_purhead.Init();
                I_purhead.Validate("Document Type", I_purhead."Document Type"::Invoice);
                I_purhead.Validate("No.", Staging_Emist_Trans_Header1."Document No.");
                I_Purline.Reset();
                I_Purline.SetRange("Document Type", I_Purline."Document Type"::Invoice);
                I_Purline.SetRange("Document No.", I_purhead."No.");
                I_Purline.DeleteAll();
                if I_purhead.Insert() then;

                success := CreateDocumentHeadLoc(I_purhead, Staging_Emist_Trans_Header1);
                if not success then begin
                    Staging_Emist_Trans_Header1.Error := true;
                    Staging_Emist_Trans_Header1."Error Message" := GetLastErrorText();
                    Staging_Emist_Trans_Header1."Doc Created" := false;
                end;
                I_purhead.Modify();

                Staging_Emist_Trans_Header1.Error := false;
                Staging_Emist_Trans_Header1."Error Message" := '';

                // Collect Unique HSN Codes
                Clear(HSNList);
                Staging_Emist_Trans_Detail1.Reset();
                Staging_Emist_Trans_Detail1.SetRange(DocumentNo, Staging_Emist_Trans_Header1."Document No.");
                Staging_Emist_Trans_Detail1.SetRange(DocumentType, Staging_Emist_Trans_Header1."Doc Type");
                if Staging_Emist_Trans_Detail1.FindSet() then
                    repeat
                        if not HSNList.Contains(Staging_Emist_Trans_Detail1.HSNNo) then
                            HSNList.Add(Staging_Emist_Trans_Detail1.HSNNo);
                    until Staging_Emist_Trans_Detail1.Next() = 0;

                // Process each unique HSN and create a single line per HSN
                foreach HSNCode in HSNList do begin
                    TotalGSTBaseAmount := 0;
                    TotalCGSTAmount := 0;
                    TotalSGSTAmount := 0;

                    Staging_Emist_Trans_Detail1.Reset();
                    Staging_Emist_Trans_Detail1.SetRange(DocumentNo, Staging_Emist_Trans_Header1."Document No.");
                    Staging_Emist_Trans_Detail1.SetRange(DocumentType, Staging_Emist_Trans_Header1."Doc Type");
                    Staging_Emist_Trans_Detail1.SetRange(HSNNo, HSNCode);
                    if Staging_Emist_Trans_Detail1.FindSet() then
                        repeat
                            TotalGSTBaseAmount += Staging_Emist_Trans_Detail1.GSTBaseAmount;
                            TotalCGSTAmount += Staging_Emist_Trans_Detail1.CGSTAmount;
                            TotalSGSTAmount += Staging_Emist_Trans_Detail1.SGSTAmount;
                        until Staging_Emist_Trans_Detail1.Next() = 0;

                    I_Purline.Init();
                    I_Purline."Document No." := I_purhead."No.";
                    success := CreateDocumentLineLoc(I_Purline, Staging_Emist_Trans_Detail1);
                    I_Purline.Validate("Direct Unit Cost", TotalGSTBaseAmount);
                    I_Purline.Validate("Amount", TotalGSTBaseAmount);
                    Rec_Hsn.Reset();
                    Rec_Hsn.SetRange(Code, HSNCode);
                    Rec_Hsn.SetRange(ISSAC, true);
                    if Rec_Hsn.FindFirst() then begin
                        I_Purline.Validate("GST Group Code", Rec_Hsn."GST Group Code");
                        I_Purline.Validate("HSN/SAC Code", HSNCode);
                        I_Purline.Validate("GST Credit", I_Purline."GST Credit"::Availment);
                    end;
                    I_Purline.Insert(true);
                    if not success then begin
                        Staging_Emist_Trans_Header1.Error := true;
                        Staging_Emist_Trans_Header1."Error Message" := GetLastErrorText();
                        Staging_Emist_Trans_Header1."Doc Created" := false;
                    end;
                    I_Purline.Modify();
                    UpdateGSTAmountInfo(I_Purline."Document No.");
                end;

                Staging_Emist_Trans_Header1.Error := false;
                Staging_Emist_Trans_Header1."Doc Created" := true;
                Staging_Emist_Trans_Header1."Doc No." := I_purhead."No.";
                Staging_Emist_Trans_Header1.Modify();
            until Staging_Emist_Trans_Header1.Next() = 0;
    end;


    [TryFunction]
    procedure CreateDocumentHeadLoc(var PurchHeader: Record "Purchase Header"; DetailsHeader: Record "Staging_E-mist_Trans_Header")
    var
        Rec_vend: Record Vendor;
        VendNo: Code[20];
    begin
        VendNo := '';
        Rec_vend.Reset();
        Rec_vend.SetRange(Emist_vendCode, '<>%1', '10223');
        Rec_vend.SetRange(Emist_vendCode, DetailsHeader."Vendor No.");

        if Rec_vend.FindFirst() then begin
            VendNo := Rec_vend."No.";
            PurchHeader.Validate("Buy-from Vendor No.", VendNo);
            PurchHeader.Validate("Vendor GST Reg. No.", Rec_vend."GST Registration No.");
        end;
        PurchHeader.Validate("Posting Date", DetailsHeader."Posting Date");
        PurchHeader.Validate("Vendor Posting Group", 'DOMESTIC');
        PurchHeader.Validate("Document Date", DetailsHeader."Posting Date");
        PurchHeader.Validate("Vendor Invoice No.", DetailsHeader."Vendor Invoice No.");
        PurchHeader.Validate("Location Code", DetailsHeader."Branch Code");
        PurchHeader."Shortcut Dimension 1 Code" := DetailsHeader."Branch Code";
    end;

    [TryFunction]
    procedure CreateDocumentLineLoc(var PurchLine: Record "Purchase Line"; DetailsLine: Record "Staging_E-mist_Trans_Detail")
    var
        EmistSetup: Record "E-Mist Setup";
        GlAccount: Code[20];
        Rec_Hsn: Record "HSN/SAC";
        Rec_PureHead: Record "Purchase Header";
        lPurchaseHeader: Record "Purchase Header";
        TaxTransactionValue: Record "Tax Transaction Value";
        TaxRecordID: RecordId;
        lPurchaseLine: Record "Purchase Line";
    begin
        Rec_PureHead.Reset();
        Rec_PureHead.SetRange("No.", DetailsLine.DocumentNo);
        if Rec_PureHead.FindFirst() then begin
            PurchLine.Validate("Document Type", PurchLine."Document Type"::Invoice);
            PurchLine.Validate("Document No.", DetailsLine.DocumentNo);
        end;

        EmistSetup.Reset();
        EmistSetup.SetRange(DocType, DetailsLine.DocumentType);
        if not EmistSetup.FindFirst() then
            Error('No G/L Account found for Document Type: %1', DetailsLine.DocumentType)
        else
            GlAccount := EmistSetup."G/L Accounts";

        varLineNo := varLineNo + 10000;
        PurchLine."Line No." := varLineNo;
        PurchLine.Validate(Type, PurchLine.Type::"G/L Account");
        PurchLine.Validate("No.", EmistSetup."G/L Accounts");
        PurchLine.Validate(Quantity, 1);

    end;

    //
    //

    procedure UpdateGSTAmountInfo(DocNo: Code[20])
    var
        lPurchaseHeader: Record "Purchase Header";
        TaxTransactionValue: Record "Tax Transaction Value";
        TaxRecordID: RecordId;
        lPurchaseLine: Record "Purchase Line";
    begin
        lPurchaseHeader.GET(lPurchaseHeader."Document Type"::Invoice, DocNo);
        lPurchaseLine.Reset;
        lPurchaseLine.SetRange("Document Type", lPurchaseHeader."Document Type");
        lPurchaseLine.SetRange("Document No.", lPurchaseHeader."No.");
        if lPurchaseLine.FindSet() then
            repeat
                TaxRecordID := lPurchaseLine.RecordId;
                TaxTransactionValue.SetFilter("Tax Record ID", '%1', TaxRecordID);
                TaxTransactionValue.SetFilter("Value Type", '%1', TaxTransactionValue."Value Type"::Component);
                TaxTransactionValue.SetRange("Visible on Interface", true);
                if TaxTransactionValue.FindSet() then;
            until lPurchaseLine.Next() = 0;
        //lPurchaseHeader.Modify();
        Commit();
    end;
    //Case doc type 705
    procedure CreategenCreditMemo()
    var
        Staging_Emist_Trans_Header1: Record "Staging_E-mist_Trans_Header";
        Staging_Emist_Trans_Detail1: Record "Staging_E-mist_Trans_Detail";
        I_genLine: Record "Gen. Journal Line";
    begin
        Staging_Emist_Trans_Header1.Reset();
        Staging_Emist_Trans_Header1.SetRange(Error, false);
        Staging_Emist_Trans_Header1.SetRange("Doc Created", false);
        Staging_Emist_Trans_Header1.SetRange("Doc No.", '');
        Staging_Emist_Trans_Header1.SetFilter("Document No.", '<>%1', '');

        if Staging_Emist_Trans_Header1.FindSet() then
            repeat
                if not CreateGenVendor(I_genLine, Staging_Emist_Trans_Header1) then begin
                    Staging_Emist_Trans_Header1.Error := true;
                    Staging_Emist_Trans_Header1.Modify();
                end;
            until Staging_Emist_Trans_Header1.Next() = 0;
    end;

    procedure CreateGenVendor(var I_GenJournal: Record "Gen. Journal Line"; DetailsHeader: Record "Staging_E-mist_Trans_Header"): Boolean
    var
        Rec_vend: Record Vendor;
        VendNo: Code[20];
        LastLineNo: Integer;
        NoSeriesManagement: Codeunit NoSeriesManagement;
        DocNoSeriesCode: code[10];
        DocNo: Code[20];
    begin
        Clear(VendNo);
        Clear(DocNo);

        // 🔹 Check if Vendor exists
        Rec_vend.Reset();
        Rec_vend.SetRange(Emist_vendCode, DetailsHeader."Vendor No.");
        if not Rec_vend.FindFirst() then begin
            Error('Vendor not found for Vendor No. %1', DetailsHeader."Vendor No.");
            exit(false); //  Exit function if vendor is not found
        end;

        VendNo := Rec_vend."No.";

        //  Generate Document No.
        // Set your number series code
        DocNo := NoSeriesManagement.GetNextNo(DocNoSeriesCode, Today, true);
        if DocNo = '' then begin
            Error('Failed to generate Document No. for Vendor %1', VendNo);
            exit(false);
        end;

        //  Insert General Journal Line
        I_GenJournal.Init();
        I_GenJournal.Validate("Journal Template Name", 'GENERAL');
        I_GenJournal.Validate("Journal Batch Name", 'E-MIST');
        LastLineNo := LastLineNo + 10000;
        I_GenJournal.Validate("Document No.", DocNo);
        I_GenJournal.Validate("Document Type", I_GenJournal."Document Type"::"Credit Memo");
        I_GenJournal.Validate("Account Type", I_GenJournal."Account Type"::Vendor);
        I_GenJournal.Validate("Account No.", VendNo);

        if not I_GenJournal.Insert(true) then begin
            Error('Failed to insert General Journal Line for Vendor %1', VendNo);
            exit(false);
        end;

        exit(true);
    end;

    procedure CreateGenGl(var L_GenJou: Record "Gen. Journal Line"; DetailsLine: Record "Staging_E-mist_Trans_Detail")
    var
    begin

    end;

    var
        I_purhead: Record "Purchase Header";
        I_Purline: Record "Purchase Line";
        success: Boolean;
        varLineNo: Integer;
}