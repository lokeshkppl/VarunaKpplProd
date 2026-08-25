report 50043 "Bulk Purchase Invoice Creation"
{
    ApplicationArea = All;
    Caption = 'Bulk Purchase Invoice Creation';
    UseRequestPage = false;
    ProcessingOnly = true;

    dataset
    {
        dataitem(BulkPurchaseInvoiceData; "Bulk Purchase Invoice Data")
        {
            DataItemTableView = sorting("Entry No.");

            trigger OnPreDataItem()
            begin
                BulkPurchaseInvoiceData.SetRange(Verified, true);
                BulkPurchaseInvoiceData.SetRange(Error, false);
                BulkPurchaseInvoiceData.SetRange("PI Created", false);
                BulkPurchaseInvoiceData.SetFilter("Purchase Invoice No.", '%1', '');
                BulkPurchaseInvoiceData.SetRange("Purchase Invoice Line No.", 0);
                //  BulkPurchaseInvoiceData.SetRange("SO Posted", false);

                if GUIALLOWED then
                    Window.OPEN(Text001);
            end;

            trigger OnAfterGetRecord()
            var
                PurchaseHeader: Record "Sales Header";
                BulkPI: Record "Bulk Purchase Invoice Data";
            begin
                if GUIALLOWED then
                    Window.UPDATE(1, BulkPurchaseInvoiceData."Entry No.");
                CLEARLASTERROR;

                CLEAR(SONo);
                CLEAR(LastNo);
                CLEAR(NoSeriesCode);

                if not CreateSalesCrMemo(BulkPurchaseInvoiceData) Then begin
                    BulkPI.RESET;
                    BulkPI.SETRANGE("Vendor Code", BulkPurchaseInvoiceData."Vendor Code");
                    BulkPI.SETRANGE(Location, BulkPurchaseInvoiceData.Location);
                    BulkPI.SETRANGE("Posting Date", BulkPurchaseInvoiceData."Posting Date");
                    BulkPI.SETRANGE("Vendor Invoice No.", BulkPurchaseInvoiceData."Vendor Invoice No.");
                    // BulkPI.SETRANGE("Insurence No", BulkPurchaseInvoiceData."Insurence No");

                    if BulkPI.FINDSET then
                        repeat
                            BulkPI.Error := TRUE;
                            BulkPI."Error Message" := GETLASTERRORTEXT;
                            BulkPI."PI Created" := false;
                            BulkPI."Purchase Invoice No." := '';
                            BulkPI.Modify();
                        until BulkPI.Next() = 0;

                    CLEARLASTERROR;
                    PurchaseHeader.RESET;
                    PurchaseHeader.SETRANGE(PurchaseHeader."Document Type", PurchaseHeader."Document Type"::Invoice);
                    PurchaseHeader.SETRANGE(PurchaseHeader."No.", SONo);
                    if PurchaseHeader.FINDFIRST then
                        PurchaseHeader.DELETE(TRUE);

                    NoSeriesLine.RESET;
                    NoSeriesLine.SETRANGE(NoSeriesLine."Series Code", NoSeriesCode);
                    if NoSeriesLine.FINDLAST then begin
                        NoSeriesLine."Last No. Used" := LastNo;
                        NoSeriesLine.MODIFY;
                    end;
                end
                else begin
                    UpdateGSTAmountInfo(SONo);
                end;
            end;

            trigger OnPostDataItem()
            begin
                if GUIALLOWED then
                    Window.Close();
            end;

        }
    }
    [TryFunction]
    local Procedure CreateSalesCrMemo(pBulkPurchaseInvoiceData: Record "Bulk Purchase Invoice Data")
    var
        BulkSales: Record "Bulk Purchase Invoice Data";
        HeaderCreated: Boolean;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchaseSetup: Record "Purchases & Payables Setup";
        NoSeriesManagement: Codeunit "No. Series";
        varLineNo: Integer;
        // ItemTrackingCode: Record "Item Tracking Code";
        GLAccount: Record "G/L Account";
    // ItemMRP: Record "Item Wise MRP";
    begin
        CLEAR(HeaderCreated);
        BulkSales.RESET;
        BulkSales.SETRANGE(Error, false);
        BulkSales.SETRANGE("PI Created", false);
        BulkSales.SETRANGE("Purchase Invoice No.", '');
        BulkSales.SETRANGE("Vendor Code", pBulkPurchaseInvoiceData."Vendor Code");
        BulkSales.SETRANGE(Location, pBulkPurchaseInvoiceData.Location);
        BulkSales.SETRANGE("Posting Date", pBulkPurchaseInvoiceData."Posting Date");
        BulkSales.SETRANGE("Vendor Invoice No.", pBulkPurchaseInvoiceData."Vendor Invoice No.");
        if BulkSales.FINDSET then
            repeat
                if NOT HeaderCreated then begin
                    CLEAR(SONo);
                    CLEAR(LastNo);
                    CLEAR(NoSeriesCode);

                    PurchaseSetup.GET;
                    NoSeriesCode := PurchaseSetup."Invoice Nos.";

                    NoSeriesLine.RESET;
                    NoSeriesLine.SETRANGE(NoSeriesLine."Series Code", NoSeriesCode);
                    if NoSeriesLine.FINDLAST then
                        LastNo := NoSeriesLine."Last No. Used";

                    SONo := NoSeriesManagement.GetNextNo(NoSeriesCode, WorkDate(), true);

                    PurchaseHeader.RESET;
                    PurchaseHeader.Init();
                    PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::Invoice;
                    PurchaseHeader."No." := SONo;
                    PurchaseHeader."Created By Uploader" := true;
                    PurchaseHeader.VALIDATE("Buy-from Vendor No.", BulkSales."Vendor Code");
                    PurchaseHeader.VALIDATE("Posting Date", BulkSales."Posting Date");
                    PurchaseHeader.VALIDATE("Document Date", BulkSales."Posting Date");
                    PurchaseHeader.Validate("Location Code", BulkSales.Location);
                    PurchaseHeader.Validate("Vendor Invoice No.", BulkSales."Vendor Invoice No.");
                    PurchaseHeader.Insert();
                    HeaderCreated := true;

                    PurchaseHeader.RESET;

                    PurchaseHeader.Validate("Shortcut Dimension 1 Code", BulkSales.Location);//KPPL-S-2301217
                    PurchaseHeader.Validate("Shortcut Dimension 2 Code", BulkSales."Month Code");

                    PurchaseHeader.Modify();

                end;
                PurchaseHeader.RESET;
                if PurchaseHeader.GET(PurchaseHeader."Document Type"::Invoice, SONo) then begin
                    PurchaseLine.RESET;
                    PurchaseLine.SETRANGE("Document Type", PurchaseLine."Document Type"::Invoice);
                    PurchaseLine.SETRANGE("Document No.", PurchaseHeader."No.");
                    PurchaseLine.SETRANGE(Type, PurchaseLine.Type::"G/L Account");
                    PurchaseLine.SETRANGE("No.", BulkSales."GL Code");
                    PurchaseLine.SetFilter(Description, '%1', BulkSales.Description);
                    if PurchaseLine.FINDFIRST then begin
                        PurchaseLine.VALIDATE(Quantity, PurchaseLine.Quantity + BulkSales.Quantity);
                        PurchaseLine.VALIDATE("Qty. to Receive", PurchaseLine.Quantity);
                        PurchaseLine.VALIDATE("Qty. to Invoice", PurchaseLine.Quantity);
                        PurchaseLine.Modify(true);
                        BulkSales."Purchase Invoice Line No." := PurchaseLine."Line No.";
                    end else begin
                        varLineNo := varLineNo + 10000;
                        PurchaseLine.RESET;
                        PurchaseLine.INIT;
                        PurchaseLine."Document Type" := PurchaseLine."Document Type"::Invoice;
                        PurchaseLine."Document No." := PurchaseHeader."No.";
                        PurchaseLine."Line No." := varLineNo;
                        PurchaseLine.VALIDATE(Type, PurchaseLine.Type::"G/L Account");
                        PurchaseLine.VALIDATE("No.", BulkSales."GL Code");
                        //   PurchaseLine."Created By Uploader" := true;
                        // PurchaseLine.VALIDATE("Unit Cost", BulkSales."Unit Price");
                        PurchaseLine.VALIDATE(Quantity, BulkSales.Quantity);
                        PurchaseLine.Validate("Direct Unit Cost", BulkSales."Unit Price");
                        PurchaseLine.Validate("GST Group Code", BulkSales."GST Group");
                        PurchaseLine.Validate("HSN/SAC Code", BulkSales."HSN/SAC Code");
                        PurchaseLine.Validate("TDS Section Code", BulkSales."TDS Section");
                        if BulkSales."Insurence No" <> '' then
                            PurchaseLine.Validate("Insurance No.", BulkSales."Insurence No");
                        // if BulkSales."Bin Mandatory" then
                        //     PurchaseLine.Validate("Bin Code", 'STORE');
                        PurchaseLine.VALIDATE("Qty. to Receive", BulkSales.Quantity);
                        PurchaseLine.VALIDATE("Qty. to Invoice", BulkSales.Quantity);
                        // if ItemMRP.GET(BulkSales."Item No.") then
                        //     PurchaseLine."Item MRP" := ItemMRP.MRP;
                        PurchaseLine.INSERT(TRUE);
                        BulkSales."Purchase Invoice Line No." := PurchaseLine."Line No.";
                    end;
                    BulkSales."PI Created" := TRUE;
                    BulkSales."Purchase Invoice No." := SONo;
                    BulkSales.Error := FALSE;
                    BulkSales."Error Message" := '';
                    BulkSales.Modify();
                end;
            until BulkSales.Next() = 0;

        // //Item Tracking
        // BulkSales.RESET;
        // BulkSales.SETRANGE(Error, false);
        // BulkSales.SETRANGE("PI Created", true);
        // BulkSales.SETRANGE("Purchase Invoice No.", SONo);
        // if BulkSales.FINDSET then begin
        //     repeat
        //         PurchaseLine.RESET;
        //         PurchaseLine.SETRANGE("Document Type", PurchaseLine."Document Type"::Invoice);
        //         PurchaseLine.SETRANGE("Document No.", SONo);
        //         PurchaseLine.SETRANGE(Type, PurchaseLine.Type::"G/L Account");
        //         PurchaseLine.SETRANGE("Line No.", BulkSales."Purchase Invoice Line No.");
        //         if PurchaseLine.FindFirst() then begin
        //             GLAccount.GET(BulkSales."Item No.");
        //             if Item."Item Tracking Code" <> '' then begin
        //                 ItemTrackingCode.GET(Item."Item Tracking Code");
        //                 if ItemTrackingCode."Lot Sales Outbound Tracking" then begin
        //                     if NOT IsReservationEntryExist(PurchaseLine."Document No.", PurchaseLine."Line No.") then begin
        //                         AssignLotNo(PurchaseLine);
        //                     end;
        //                 end;
        //             end;
        //         end;
        //     until BulkSales.Next() = 0;
        // end;
    end;

    // local procedure IsReservationEntryExist(DocNo: Code[20]; Line: Integer): Boolean
    // begin
    //     ReservationEntry.Reset();
    //     ReservationEntry.SetRange("Source Type", Database::"Purchase Line");
    //     ReservationEntry.SetRange("Source ID", DocNo);
    //     ReservationEntry.SetRange("Source Ref. No.", Line);
    //     if ReservationEntry.FindSet then
    //         exit(true);
    //     exit(false);
    // end;

    // local procedure CreateReservationEntry(PurchaseLine: Record "Purchase Line"; LotNo: Code[50]; Qty: Decimal)
    // var
    //     EntryNo: Integer;
    // begin
    //     Clear(EntryNo);
    //     ReservationEntry.Reset();
    //     if ReservationEntry.FindLast() then
    //         EntryNo := ReservationEntry."Entry No.";
    //     EntryNo += 1;

    //     ReservationEntry.Init();
    //     ReservationEntry."Entry No." := EntryNo;
    //     ReservationEntry."Item No." := PurchaseLine."No.";
    //     ReservationEntry.Description := PurchaseLine.Description;
    //     ReservationEntry."Location Code" := PurchaseLine."Location Code";
    //     ReservationEntry."Variant Code" := PurchaseLine."Variant Code";
    //     ReservationEntry.Validate("Quantity (Base)", -(Qty));
    //     ReservationEntry."Reservation Status" := ReservationEntry."Reservation Status"::Surplus;
    //     ReservationEntry."Source Type" := Database::"Purchase Line";
    //     ReservationEntry."Source Subtype" := ReservationEntry."Source Subtype"::"1";
    //     ReservationEntry."Source ID" := PurchaseLine."Document No.";
    //     ReservationEntry."Source Ref. No." := PurchaseLine."Line No.";
    //     ReservationEntry."Qty. per Unit of Measure" := PurchaseLine."Qty. per Unit of Measure";
    //     ReservationEntry.VALIDATE("Lot No.", LotNo);
    //     ReservationEntry."Item Tracking" := ReservationEntry."Item Tracking"::"Lot No.";
    //     ReservationEntry."Created By" := UserId;
    //     ReservationEntry."Creation Date" := WorkDate();
    //     ReservationEntry.Insert();
    // end;

    // local procedure AssignLotNo(PurchaseLine: Record "Purchase Line")
    // var
    //     ReservEntry: Record "Reservation Entry";
    //     boolExit: Boolean;
    //     ItemLedgEntry: Record "Item Ledger Entry";
    //     ReserveQty: Decimal;
    //     RemainQty: Decimal;
    //     Qty: Decimal;
    // begin
    //     RemainQty := PurchaseLine.Quantity;
    //     ItemLedgEntry.Reset();
    //     ItemLedgEntry.SetCurrentKey("Posting Date");//KPPL-S-2301217
    //     ItemLedgEntry.Ascending(true);//KPPL-S-2301217
    //     ItemLedgEntry.SetRange("Item No.", PurchaseLine."No.");
    //     ItemLedgEntry.SetRange("Variant Code", PurchaseLine."Variant Code");
    //     ItemLedgEntry.SetRange(Open, true);
    //     ItemLedgEntry.SetRange("Location Code", PurchaseLine."Location Code");
    //     if ItemLedgEntry.FindSet() then
    //         repeat
    //             Qty := RemainQty;
    //             Clear(ReserveQty);
    //             ReservEntry.Reset();
    //             ReservEntry.SetRange("Item No.", ItemLedgEntry."Item No.");
    //             ReservEntry.SetRange("Variant Code", ItemLedgEntry."Variant Code");
    //             ReservEntry.SetRange("Location Code", ItemLedgEntry."Location Code");
    //             ReservEntry.SetFilter("Item Tracking", '<>%1', ReservEntry."Item Tracking"::None);
    //             ReservEntry.SetRange("Transferred from Entry No.", 0);  //KPPL-S-2301347
    //             ReservEntry.SetRange("Lot No.", ItemLedgEntry."Lot No.");
    //             if ReservEntry.FindFirst() then
    //                 repeat
    //                     ReserveQty += ABS(ReservEntry.Quantity);
    //                 until ReservEntry.Next() = 0;

    //             if (ItemLedgEntry."Remaining Quantity" > ReserveQty) then begin
    //                 if (ItemLedgEntry."Remaining Quantity" - ReserveQty - Qty) < 0 then begin
    //                     Qty := ItemLedgEntry."Remaining Quantity" - ReserveQty;
    //                     RemainQty := RemainQty - Qty;
    //                 end
    //                 else
    //                     RemainQty := 0;

    //                 if Qty > 0 then
    //                     CreateReservationEntry(PurchaseLine, ItemLedgEntry."LOT No.", Qty);

    //                 if RemainQty = 0 then
    //                     boolExit := true;
    //             end;
    //         until (ItemLedgEntry.Next() = 0) OR (boolExit);
    // end;


    procedure UpdateGSTAmountInfo(DocNo: Code[20])
    var
        lPurchaseHeader: Record "Purchase Header";
        TaxTransactionValue: Record "Tax Transaction Value";
        TaxRecordID: RecordId;
        lPurchaseLine: Record "Purchase Line";
    begin
        lPurchaseHeader.GET(lPurchaseHeader."Document Type"::Invoice, DocNo);
        // lPurchaseHeader."GST Base Amount" := 0;
        // lPurchaseHeader."GST Amount" := 0;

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
            // repeat
            //     if TaxTransactionValue."Value ID" = 10 then
            //         lPurchaseHeader."GST Base Amount" += TaxTransactionValue.Amount;
            //     if TaxTransactionValue."Value ID" in [2, 3, 6] then
            //         lPurchaseHeader."GST Amount" += TaxTransactionValue.Amount;
            // until TaxTransactionValue.Next() = 0;
            until lPurchaseLine.Next() = 0;
        lPurchaseHeader.Modify();
        // Commit();
    end;

    var
        Window: Dialog;
        Text001: Label 'PI Creating  #1##########';
        SONo: Code[20];
        LastNo: Code[20];
        NoSeriesCode: code[10];
        NoSeriesLine: Record "No. Series Line";
        ReservationEntry: Record "Reservation Entry";
        A: Page 497;
        B: page "Item Tracking Lines";
}