// codeunit 50003 "Atlas Integration"
// {

//     trigger OnRun()
//     begin
//     end;

//     var
//         Window: Dialog;
//         SONo: Code[20];
//         LastNo: code[20];
//         NoSeriesCode: code[10];
//         NoSeriesLine: Record "No. Series Line";
//         LastDocNo: code[20];
//         DocNoSeriesCode: code[10];
//         DocNo: Code[20];
//         TemplateName: Code[10];
//         GeneralLedgerSetup: Record "General Ledger Setup";
//         TONO: Code[20];

//     procedure ProcessSalesTransaction()
//     var
//         SalesTransaction: Record "Atlas Sales Transaction";
//         SalesTransaction1: Record "Atlas Sales Transaction";
//         Text001: Label 'SO Creating  #1##########';
//         SalesHeader: Record "Sales Header";
//     begin
//         GeneralLedgerSetup.Get();
//         GeneralLedgerSetup.TestField("Atlas Non Taxable Charge Item");
//         GeneralLedgerSetup.TestField("Atlas Location");

//         if GuiAllowed then
//             Window.Open(Text001);

//         SalesTransaction.Reset();
//         SalesTransaction.SetRange(Error, false);
//         SalesTransaction.SetRange("SO Created", false);
//         SalesTransaction.SetRange("Sales Order No.", '');
//         if SalesTransaction.FindSet() then
//             repeat
//                 if GuiAllowed then
//                     Window.Update(1, SalesTransaction.EntryNo);
//                 ClearLastError();

//                 Clear(SONo);
//                 Clear(LastNo);
//                 Clear(NoSeriesCode);

//                 if not CreateSalesOrder(SalesTransaction) then begin
//                     SalesTransaction1.Reset();
//                     SalesTransaction1.SetRange("Customer No.", SalesTransaction."Customer No.");
//                     SalesTransaction1.SetRange(TranDate, SalesTransaction.TranDate);
//                     SalesTransaction1.SetRange("Product Family", SalesTransaction."Product Family");
//                     if SalesTransaction1.FindSet() then
//                         repeat
//                             SalesTransaction1.Error := true;
//                             SalesTransaction1."Error Message" := GetLastErrorText();
//                             SalesTransaction1."SO Created" := false;
//                             SalesTransaction1."Sales Order No." := '';
//                             SalesTransaction1.Modify();
//                         until SalesTransaction1.Next() = 0;

//                     ClearLastError();
//                     SalesHeader.Reset();
//                     SalesHeader.SetRange(SalesHeader."Document Type", SalesHeader."Document Type"::Order);
//                     SalesHeader.SetRange(SalesHeader."No.", SONo);
//                     if SalesHeader.FindFirst() then
//                         SalesHeader.DELETE(true);

//                     NoSeriesLine.Reset();
//                     NoSeriesLine.SetRange(NoSeriesLine."Series Code", NoSeriesCode);
//                     if NoSeriesLine.FINDLAST then begin
//                         NoSeriesLine."Last No. Used" := LastNo;
//                         NoSeriesLine.MODifY;
//                     end;
//                 end
//                 else begin
//                     ItemChargeAssignment(SONo);
//                 end;
//             until SalesTransaction.Next() = 0;
//     end;

//     [TryFunction]
//     Procedure CreateSalesOrder(pSalesTransaction: Record "Atlas Sales Transaction")
//     var
//         SalesTransaction: Record "Atlas Sales Transaction";
//         HeaderCreated: Boolean;
//         SalesHeader: Record "Sales Header";
//         SalesLine: Record "Sales Line";
//         SalesSetup: Record "Sales & Receivables Setup";
//         NoSeriesManagement: Codeunit NoSeriesManagement;
//         varLineNo: Integer;
//         SalesLine2: Record "Sales Line";
//         AssignItemChargeSales: Codeunit "Item Charge Assgnt. (Sales)";
//         ItemChargeAssgntSales: Record "Item Charge Assignment (Sales)";
//         Item: Record Item;
//     begin
//         Clear(HeaderCreated);
//         SalesTransaction.Reset();
//         SalesTransaction.SetRange(SalesTransaction.Error, false);
//         SalesTransaction.SetRange(SalesTransaction."SO Created", false);
//         SalesTransaction.SetRange(SalesTransaction."Sales Order No.", '');
//         SalesTransaction.SetRange(SalesTransaction."Customer No.", pSalesTransaction."Customer No.");
//         SalesTransaction.SetRange(SalesTransaction.TranDate, pSalesTransaction.TranDate);
//         SalesTransaction.SetRange("Product Family", pSalesTransaction."Product Family");
//         if SalesTransaction.FindSet() then
//             repeat
//                 Item.Get(SalesTransaction."Item No.");
//                 GeneralLedgerSetup.Get();
//                 if not HeaderCreated then begin
//                     Clear(SONo);
//                     Clear(LastNo);
//                     Clear(NoSeriesCode);

//                     SalesSetup.Get();
//                     NoSeriesCode := SalesSetup."Order Nos.";

//                     NoSeriesLine.Reset();
//                     NoSeriesLine.SetRange(NoSeriesLine."Series Code", NoSeriesCode);
//                     if NoSeriesLine.FindLast() then
//                         LastNo := NoSeriesLine."Last No. Used";

//                     SONo := NoSeriesManagement.GetNextNo(NoSeriesCode, Today, true);

//                     SalesHeader.Reset();
//                     SalesHeader.Init();
//                     SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
//                     SalesHeader."No." := SONo;
//                     SalesHeader."Atlas Order" := true;
//                     SalesHeader.Validate("Sell-to Customer No.", SalesTransaction."Customer No.");
//                     SalesHeader.Validate("Posting Date", SalesTransaction.TranDate);
//                     SalesHeader.Validate("Document Date", SalesTransaction.TranDate);
//                     SalesHeader.Insert(true);
//                     HeaderCreated := true;
//                 end;

//                 SalesHeader.Reset();
//                 if SalesHeader.GET(SalesHeader."Document Type"::Order, SONo) then begin
//                     SalesHeader.Validate("Location Code", GeneralLedgerSetup."Atlas Location");
//                     SalesHeader.Modify(true);

//                     SalesLine.Reset();
//                     SalesLine.SetRange("Document Type", SalesHeader."Document Type");
//                     SalesLine.SetRange("Document No.", SalesHeader."No.");
//                     SalesLine.SetRange(Type, SalesLine.Type::Item);
//                     SalesLine.SetRange("No.", SalesTransaction."Item No.");
//                     if SalesLine.FindFirst() then begin
//                         SalesLine.Validate(Quantity, SalesLine.Quantity + SalesTransaction.Qty);
//                         SalesLine.Validate("Unit Price Incl. of Tax", SalesTransaction."Unit Price");
//                         SalesLine."Taxable Amount" := SalesLine."Taxable Amount" + SalesTransaction."Taxable Amount";
//                         SalesLine."Non Taxable Amount" := SalesLine."Non Taxable Amount" + SalesTransaction."Non Taxable Amount";
//                         SalesLine.Validate("Line Discount Amount", 0);
//                         SalesLine.Validate("Line Discount Amount", SalesLine."Non Taxable Amount");
//                         SalesLine.Modify(true);

//                         if SalesTransaction."Non Taxable Amount" <> 0 then begin
//                             SalesLine2.Reset();
//                             SalesLine2.SetRange("Document Type", SalesHeader."Document Type");
//                             SalesLine2.SetRange("Document No.", SalesHeader."No.");
//                             SalesLine2.SetRange("Parent Item No.", SalesLine."No.");
//                             SalesLine2.SetRange("Parent Line No.", SalesLine."Line No.");
//                             SalesLine2.SetRange(Type, SalesLine.Type::"Charge (Item)");
//                             SalesLine2.SetRange("No.", GeneralLedgerSetup."Atlas Non Taxable Charge Item");
//                             if SalesLine2.FindFirst() then begin
//                                 SalesLine2.Validate("Unit Price", SalesLine2."Unit Price Incl. of Tax" + SalesTransaction."Non Taxable Amount");
//                                 SalesLine2."Taxable Amount" := SalesLine2."Taxable Amount" + SalesTransaction."Taxable Amount";
//                                 SalesLine2."Non Taxable Amount" := SalesLine2."Non Taxable Amount" + SalesTransaction."Non Taxable Amount";
//                                 SalesLine2.Modify(true);
//                             end;
//                         end;
//                     end else begin
//                         varLineNo := varLineNo + 10000;
//                         SalesLine.Reset();
//                         SalesLine.Init();
//                         SalesLine."Document Type" := SalesHeader."Document Type";
//                         SalesLine."Document No." := SalesHeader."No.";
//                         SalesLine."Line No." := varLineNo;
//                         SalesLine.Type := SalesLine.Type::Item;
//                         SalesLine.Validate("No.", SalesTransaction."Item No.");
//                         SalesLine.Validate(Quantity, SalesTransaction.Qty);
//                         SalesLine.Validate("Price Inclusive of Tax", true);
//                         SalesLine.Validate("Unit Price Incl. of Tax", SalesTransaction."Unit Price");
//                         SalesLine.Validate("Line Discount Amount", SalesTransaction."Non Taxable Amount");
//                         SalesLine."Taxable Amount" := SalesTransaction."Taxable Amount";
//                         SalesLine."Non Taxable Amount" := SalesTransaction."Non Taxable Amount";
//                         SalesLine."Parent Line" := true;
//                         SalesLine."Atlas Order" := true;
//                         SalesLine.Insert(true);

//                         if SalesTransaction."Non Taxable Amount" <> 0 then begin
//                             varLineNo := varLineNo + 10000;
//                             SalesLine2.Reset();
//                             SalesLine2.INIT;
//                             SalesLine2."Document Type" := SalesHeader."Document Type";
//                             SalesLine2."Document No." := SalesHeader."No.";
//                             SalesLine2."Line No." := varLineNo;
//                             SalesLine2.Type := SalesLine2.Type::"Charge (Item)";
//                             SalesLine2.Validate("No.", GeneralLedgerSetup."Atlas Non Taxable Charge Item");
//                             SalesLine2.Validate(Quantity, 1);
//                             //SalesLine2.Validate("Price Inclusive of Tax", true);
//                             //SalesLine2.Validate("Unit Price Incl. of Tax", SalesTransaction."Non Taxable Amount");
//                             SalesLine2.Validate("Unit Price", SalesTransaction."Non Taxable Amount");
//                             SalesLine2."Taxable Amount" := SalesTransaction."Taxable Amount";
//                             SalesLine2."Non Taxable Amount" := SalesTransaction."Non Taxable Amount";
//                             SalesLine2."Child Line" := true;
//                             SalesLine2."Parent Line No." := SalesLine."Line No.";
//                             SalesLine2."Customer Posting Group" := SalesLine."Customer Posting Group";
//                             SalesLine2."Parent Item No." := SalesLine."No.";
//                             SalesLine2."Atlas Order" := true;
//                             SalesLine2.Insert(true);

//                         end;
//                         //SalesLine2.ShowItemChargeAssgnt;
//                     end;

//                     if SalesTransaction."Non Taxable Amount" <> 0 then begin
//                         ItemChargeAssgntSales.Reset();
//                         ItemChargeAssgntSales.SetRange("Document Type", SalesLine2."Document Type");
//                         ItemChargeAssgntSales.SetRange("Document No.", SalesLine2."Document No.");
//                         ItemChargeAssgntSales.SetRange("Document Line No.", SalesLine2."Line No.");
//                         ItemChargeAssgntSales.SetRange("Item Charge No.", SalesLine2."No.");
//                         if not ItemChargeAssgntSales.FindLast() then begin
//                             ItemChargeAssgntSales."Document Type" := SalesLine2."Document Type";
//                             ItemChargeAssgntSales."Document No." := SalesLine2."Document No.";
//                             ItemChargeAssgntSales."Document Line No." := SalesLine2."Line No.";
//                             ItemChargeAssgntSales."Item Charge No." := SalesLine2."No.";
//                             ItemChargeAssgntSales."Unit Cost" := SalesTransaction."Non Taxable Amount";
//                             ItemChargeAssgntSales."Atlas Order" := true;
//                             ItemChargeAssgntSales."Taxable Amount" := SalesTransaction."Taxable Amount";
//                             ItemChargeAssgntSales."Non Taxable Amount" := SalesTransaction."Non Taxable Amount";
//                         end;


//                         AssignItemChargeSales.CreateDocChargeAssgn(ItemChargeAssgntSales, SalesLine2."Shipment No.");
//                         AssignItemChargeSales.AssignItemCharges(SalesLine2, 1, SalesLine2."Unit Price", 1, SalesLine2."Unit Price", 'Equally');
//                     end;
//                 end;
//                 SalesTransaction."SO Created" := true;
//                 SalesTransaction."Sales Order No." := SONo;
//                 SalesTransaction.Error := FALSE;
//                 SalesTransaction."Error Message" := '';
//                 SalesTransaction.Modify();
//             until SalesTransaction.Next() = 0;
//     end;

//     local procedure InsertSalesHeader(var SalesHeader: Record "Sales Header"): Boolean
//     var
//         SalesSetup: Record "Sales & Receivables Setup";
//         NoSeriesManagement: Codeunit NoSeriesManagement;
//     begin
//         Clear(SONo);
//         Clear(LastNo);
//         Clear(NoSeriesCode);

//         SalesSetup.GET;
//         NoSeriesCode := SalesSetup."Order Nos.";

//         NoSeriesLine.Reset();
//         NoSeriesLine.SetRange(NoSeriesLine."Series Code", NoSeriesCode);
//         if NoSeriesLine.FINDLAST then
//             LastNo := NoSeriesLine."Last No. Used";

//         SONo := NoSeriesManagement.GetNextNo(NoSeriesCode, Today, true);

//         SalesHeader.Reset();
//         SalesHeader.Init();
//         SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
//         SalesHeader."No." := SONo;
//         SalesHeader."Atlas Order" := true;
//         if SalesHeader.Insert(true) then
//             exit(true)
//         else
//             exit(false);
//     end;

//     procedure ItemChargeAssignment(pSalesOrderNo: Code[20])
//     var
//         SalesTransaction: Record "Atlas Sales Transaction";
//         SalesHeader: Record "Sales Header";
//         SalesLine: Record "Sales Line";
//         ItemChargeAssgntSales: Record "Item Charge Assignment (Sales)";
//     begin
//         SalesHeader.Reset();
//         SalesHeader.GET(SalesHeader."Document Type"::Order, pSalesOrderNo);

//         SalesLine.Reset();
//         SalesLine.SetRange("Document Type", SalesHeader."Document Type");
//         SalesLine.SetRange("Document No.", SalesHeader."No.");
//         SalesLine.SetRange(Type, SalesLine.Type::"Charge (Item)");
//         if SalesLine.FindSet() then
//             repeat
//                 ItemChargeAssgntSales.Reset();
//                 ItemChargeAssgntSales.SetRange("Document Type", SalesLine."Document Type");
//                 ItemChargeAssgntSales.SetRange("Document No.", SalesLine."Document No.");
//                 ItemChargeAssgntSales.SetRange("Document Line No.", SalesLine."Line No.");
//                 ItemChargeAssgntSales.SetRange("Item Charge No.", SalesLine."No.");
//                 if ItemChargeAssgntSales.FindSet() then
//                     repeat
//                         if ItemChargeAssgntSales."Document Line No." / 2 = ItemChargeAssgntSales."Line No." then begin
//                             ItemChargeAssgntSales.Validate("Qty. to Assign", 1);
//                             ItemChargeAssgntSales."Atlas Order" := true;
//                             ItemChargeAssgntSales."Taxable Amount" := SalesLine."Taxable Amount";
//                             ItemChargeAssgntSales."Non Taxable Amount" := SalesLine."Non Taxable Amount";
//                             ItemChargeAssgntSales.Modify(true);
//                         end
//                         else
//                             ItemChargeAssgntSales.Delete(true);
//                     until ItemChargeAssgntSales.Next() = 0;
//             until SalesLine.Next() = 0;

//         SalesTransaction.Reset();
//         SalesTransaction.SetRange(SalesTransaction.Error, false);
//         SalesTransaction.SetRange(SalesTransaction."SO Created", true);
//         SalesTransaction.SetRange(SalesTransaction."Sales Order No.", pSalesOrderNo);
//         if SalesTransaction.FindSet() then begin
//             SalesTransaction.ModifyAll("Item Charge Assignment", true);
//         end;
//     end;

//     procedure ProcessCollectionTransaction()
//     var
//         CollectionTransaction: Record "Atlas Collection Transaction";
//         CollectionTransaction1: Record "Atlas Collection Transaction";
//         CollectionTransactionOff: Record "Atlas Collection Transaction";
//         CollectionTransaction2: Record "Atlas Collection Transaction";
//         Text001: Label 'Payment Entry Creating  #1##########';
//         GenJournalLine: Record "Gen. Journal Line";
//     begin
//         if GUIALLOWED then
//             Window.OPEN(Text001);

//         CollectionTransaction.Reset();
//         CollectionTransaction.SetRange(CollectionTransaction.Error, false);
//         CollectionTransaction.SetRange(CollectionTransaction."Payment Journal Created", false);
//         CollectionTransaction.SetRange(CollectionTransaction."Payment Journal Document No.", '');
//         CollectionTransaction.SetRange(CollectionTransaction."Balance Type", CollectionTransaction."Balance Type"::On);
//         if CollectionTransaction.FindSet() then
//             repeat
//                 if GUIALLOWED then
//                     Window.UPDATE(1, CollectionTransaction.EntryNo);
//                 ClearLASTERROR;

//                 Clear(DocNo);
//                 Clear(LastDocNo);
//                 Clear(DocNoSeriesCode);
//                 TemplateName := 'PAYMENTS';
//                 GeneralLedgerSetup.GET;

//                 if NOT CreatePaymentJournalON(CollectionTransaction) then begin
//                     CollectionTransaction1.Reset();
//                     CollectionTransaction1.SetRange(CollectionTransaction1."Customer No.", CollectionTransaction."Customer No.");
//                     CollectionTransaction1.SetRange(CollectionTransaction1.TranDate, CollectionTransaction.TranDate);
//                     CollectionTransaction1.SetRange(CollectionTransaction1."Balance Type", CollectionTransaction."Balance Type"::On);
//                     if CollectionTransaction1.FindSet() then
//                         repeat
//                             CollectionTransaction1.Error := true;
//                             CollectionTransaction1."Error Message" := GETLASTERRORTEXT;
//                             CollectionTransaction1."Payment Journal Created" := false;
//                             CollectionTransaction1."Payment Journal Document No." := '';
//                             CollectionTransaction1.Modify();
//                         until CollectionTransaction1.Next() = 0;
//                 end;
//             until CollectionTransaction.Next() = 0;
//     end;

//     procedure ProcessCollectionTransactionOff()
//     var
//         CollectionTransaction: Record "Atlas Collection Transaction";
//         CollectionTransaction1: Record "Atlas Collection Transaction";
//         CollectionTransactionOff: Record "Atlas Collection Transaction";
//         CollectionTransaction2: Record "Atlas Collection Transaction";
//         Text001: Label 'Payment Entry Creating  #1##########';
//         GenJournalLine: Record "Gen. Journal Line";
//     begin
//         if GUIALLOWED then
//             Window.OPEN(Text001);

//         CollectionTransaction.Reset();
//         CollectionTransaction.SetRange(CollectionTransaction.Error, false);
//         CollectionTransaction.SetRange(CollectionTransaction."Payment Journal Created", false);
//         CollectionTransaction.SetRange(CollectionTransaction."Payment Journal Document No.", '');
//         CollectionTransaction.SetRange(CollectionTransaction."Balance Type", CollectionTransaction."Balance Type"::Off);
//         if CollectionTransaction.FindSet() then
//             repeat
//                 if GUIALLOWED then
//                     Window.UPDATE(1, CollectionTransaction.EntryNo);
//                 ClearLASTERROR;

//                 Clear(DocNo);
//                 Clear(LastDocNo);
//                 Clear(DocNoSeriesCode);
//                 TemplateName := 'PAYMENTS';
//                 GeneralLedgerSetup.GET;

//                 if NOT CreatePaymentJournalOFF(CollectionTransaction) then begin
//                     CollectionTransaction1.Reset();
//                     CollectionTransaction1.SetRange(CollectionTransaction1."Customer No.", CollectionTransaction."Customer No.");
//                     CollectionTransaction1.SetRange(CollectionTransaction1.TranDate, CollectionTransaction.TranDate);
//                     CollectionTransaction1.SetRange(CollectionTransaction1."Balance Type", CollectionTransaction."Balance Type"::Off);
//                     if CollectionTransaction1.FindSet() then
//                         repeat
//                             CollectionTransaction1.Error := true;
//                             CollectionTransaction1."Error Message" := GETLASTERRORTEXT;
//                             CollectionTransaction1."Payment Journal Created" := false;
//                             CollectionTransaction1."Payment Journal Document No." := '';
//                             CollectionTransaction1.Modify();
//                         until CollectionTransaction1.Next() = 0;
//                 end;
//             until CollectionTransaction.Next() = 0;


//     end;

//     [TryFunction]
//     Procedure CreatePaymentJournalON(pCollectionTransaction: Record "Atlas Collection Transaction")
//     var
//         CollectionTransaction: Record "Atlas Collection Transaction";
//         GenJournalLine: Record "Gen. Journal Line";
//         GenJournalLine1: Record "Gen. Journal Line";
//         GenLedgerSetup: Record "General Ledger Setup";
//         GenJournalBatch: Record "Gen. Journal Batch";
//         NoSeriesManagement: Codeunit NoSeriesManagement;
//         varLineNo: Integer;
//         Customer: Record Customer;
//         varAmt: Decimal;
//         BankAccount: Record "Bank Account";
//         CollAmt: Decimal;
//         GenJournalLineAmt: Record "Gen. Journal Line";
//         CollectionTransactionAmt: Record "Atlas Collection Transaction";
//     begin
//         pCollectionTransaction.TestField(TranDate);
//         Customer.GET(pCollectionTransaction."Customer No.");

//         CollectionTransaction.Reset();
//         CollectionTransaction.SetRange(CollectionTransaction.Error, false);
//         CollectionTransaction.SetRange(CollectionTransaction."Payment Journal Created", false);
//         CollectionTransaction.SetRange(CollectionTransaction."Payment Journal Document No.", '');
//         CollectionTransaction.SetRange(CollectionTransaction."Customer No.", pCollectionTransaction."Customer No.");
//         CollectionTransaction.SetRange(CollectionTransaction.TranDate, pCollectionTransaction.TranDate);
//         CollectionTransaction.SetRange(CollectionTransaction."Balance Type", pCollectionTransaction."Balance Type"::On);
//         if CollectionTransaction.FindSet() then
//             repeat
//                 //CollAmt := CollectionTransaction."Payment Amount";
//                 GenJournalLine.Reset();
//                 GenJournalLine.SetRange("Journal Template Name", TemplateName);
//                 GenJournalLine.SetRange("Journal Batch Name", GenLedgerSetup."Atlas Collection Batch");
//                 GenJournalLine.SetRange("Account Type", GenJournalLine."Account Type"::Customer);
//                 GenJournalLine.SetRange("Account No.", CollectionTransaction."Customer No.");
//                 GenJournalLine.SetRange("Posting Date", CollectionTransaction.TranDate);
//                 GenJournalLine.SetRange(OnBal, true);
//                 //GenJournalLine.SetRange("Bal. Account Type", GenJournalLine."Bal. Account Type"::"Bank Account");
//                 if GenJournalLine.FindFirst() then begin
//                     //  varAmt := ABS(GenJournalLine.Amount) + ABS(CollectionTransaction."Payment Amount");
//                     //  GenJournalLine.Validate(Amount, -(varAmt));
//                     //  GenJournalLine.Modify(true);
//                 end
//                 else begin
//                     Clear(DocNo);
//                     Clear(LastDocNo);
//                     Clear(DocNoSeriesCode);

//                     BankAccount.Reset();
//                     BankAccount.SetRange("Atlas Customer No.", pCollectionTransaction."Customer No.");
//                     if BankAccount.FindFirst() then;
//                     BankAccount.TestField("Atlas Customer No.");
//                     GenLedgerSetup.GET;
//                     GenLedgerSetup.TestField("Atlas Collection Batch");
//                     GenJournalBatch.Get(TemplateName, GenLedgerSetup."Atlas Collection Batch");
//                     DocNoSeriesCode := GenJournalBatch."No. Series";

//                     NoSeriesLine.Reset();
//                     NoSeriesLine.SetRange(NoSeriesLine."Series Code", DocNoSeriesCode);
//                     if NoSeriesLine.FINDLAST then
//                         LastDocNo := NoSeriesLine."Last No. Used";

//                     DocNo := NoSeriesManagement.GetNextNo(DocNoSeriesCode, Today, true);

//                     GenJournalLine1.Reset();
//                     GenJournalLine1.SetRange("Journal Template Name", TemplateName);
//                     GenJournalLine1.SetRange("Journal Batch Name", GenLedgerSetup."Atlas Collection Batch");
//                     if GenJournalLine1.FindLast then
//                         varLineNo := GenJournalLine1."Line No.";

//                     GenJournalLine.Reset();
//                     if CollectionTransaction."Balance Type" = CollectionTransaction."Balance Type"::On then begin
//                         GenJournalLine.Init();
//                         GenJournalLine."Journal Template Name" := TemplateName;
//                         GenJournalLine."Journal Batch Name" := GenLedgerSetup."Atlas Collection Batch";
//                         GenJournalLine."Line No." := varLineNo + 10000;
//                         GenJournalLine."Document No." := DocNo;

//                         GenJournalLine.OnBal := true;
//                         GenJournalLine.Validate("Posting Date", CollectionTransaction.TranDate);
//                         GenJournalLine.Validate("Document Type", GenJournalLine."Document Type"::Payment);
//                         GenJournalLine.Validate("Account Type", GenJournalLine."Account Type"::Customer);
//                         GenJournalLine.Validate("Account No.", CollectionTransaction."Customer No.");
//                         GenJournalLine.Validate("Currency Code", CollectionTransaction.Currency);
//                         ///////
//                         CollectionTransactionAmt.Reset();
//                         CollectionTransactionAmt.SetRange(CollectionTransactionAmt.Error, false);
//                         CollectionTransactionAmt.SetRange(CollectionTransactionAmt."Payment Journal Created", false);
//                         CollectionTransactionAmt.SetRange(CollectionTransactionAmt."Payment Journal Document No.", '');
//                         CollectionTransactionAmt.SetRange(CollectionTransactionAmt."Customer No.", pCollectionTransaction."Customer No.");
//                         CollectionTransactionAmt.SetRange(CollectionTransactionAmt.TranDate, pCollectionTransaction.TranDate);
//                         CollectionTransactionAmt.SetRange(CollectionTransactionAmt."Balance Type", pCollectionTransaction."Balance Type"::On);
//                         if CollectionTransactionAmt.FindSet() then
//                             CollectionTransactionAmt.CalcSums("Payment Amount");
//                         ///////
//                         varAmt := ABS(CollectionTransactionAmt."Payment Amount");
//                         GenJournalLine.Validate(Amount, -(varAmt));
//                         GenJournalLine.Validate("Bal. Account Type", GenJournalLine."Bal. Account Type"::"Bank Account");
//                         GenJournalLine.Validate("Bal. Account No.", BankAccount."No.");
//                         GenJournalLine.Insert(true);
//                     end;
//                 end;

//                 CollectionTransaction."Payment Journal Created" := true;
//                 CollectionTransaction."Payment Journal Document No." := DocNo;
//                 CollectionTransaction.Error := FALSE;
//                 CollectionTransaction."Error Message" := '';
//                 CollectionTransaction.Modify();
//             until CollectionTransaction.Next() = 0;
//     end;

//     [TryFunction]
//     Procedure CreatePaymentJournalOFF(pCollectionTransaction1: Record "Atlas Collection Transaction")
//     var
//         CollectionTransaction: Record "Atlas Collection Transaction";
//         GenJournalLine: Record "Gen. Journal Line";
//         GenJournalLine1: Record "Gen. Journal Line";
//         GenLedgerSetup: Record "General Ledger Setup";
//         GenJournalBatch: Record "Gen. Journal Batch";
//         NoSeriesManagement: Codeunit NoSeriesManagement;
//         varLineNo: Integer;
//         Customer: Record Customer;
//         varAmt: Decimal;
//         BankAccount: Record "Bank Account";
//         CollectionTransactionAmt: Record "Atlas Collection Transaction";
//     begin
//         pCollectionTransaction1.TestField(TranDate);
//         Customer.GET(pCollectionTransaction1."Customer No.");

//         CollectionTransaction.Reset();
//         CollectionTransaction.SetRange(CollectionTransaction.Error, false);
//         CollectionTransaction.SetRange(CollectionTransaction."Payment Journal Created", false);
//         CollectionTransaction.SetRange(CollectionTransaction."Payment Journal Document No.", '');
//         CollectionTransaction.SetRange(CollectionTransaction."Customer No.", pCollectionTransaction1."Customer No.");
//         CollectionTransaction.SetRange(CollectionTransaction.TranDate, pCollectionTransaction1.TranDate);
//         CollectionTransaction.SetRange(CollectionTransaction."Balance Type", pCollectionTransaction1."Balance Type"::Off);
//         if CollectionTransaction.FindSet() then
//             repeat
//                 GenJournalLine.Reset();
//                 GenJournalLine.SetRange("Journal Template Name", TemplateName);
//                 GenJournalLine.SetRange("Journal Batch Name", GenLedgerSetup."Atlas Collection Batch");
//                 GenJournalLine.SetRange("Account Type", GenJournalLine."Account Type"::Customer);
//                 GenJournalLine.SetRange("Account No.", CollectionTransaction."Customer No.");
//                 GenJournalLine.SetRange("Posting Date", CollectionTransaction.TranDate);
//                 GenJournalLine.SetRange(OffBal, true);
//                 if GenJournalLine.FindFirst() then begin
//                     //varAmt := ABS(GenJournalLine.Amount) + ABS(CollectionTransaction."Payment Amount");
//                     //GenJournalLine.Validate(Amount, -(varAmt));
//                     //GenJournalLine.Modify(true);
//                 end
//                 else begin
//                     Clear(DocNo);
//                     Clear(LastDocNo);
//                     Clear(DocNoSeriesCode);

//                     BankAccount.Reset();
//                     BankAccount.SetRange("Atlas Customer No.", pCollectionTransaction1."Customer No.");
//                     if BankAccount.FindFirst() then;
//                     BankAccount.TestField("Atlas Customer No.");
//                     GenLedgerSetup.GET;
//                     GenLedgerSetup.TestField("Atlas Collection Batch");
//                     GenJournalBatch.Get(TemplateName, GenLedgerSetup."Atlas Collection Batch");
//                     DocNoSeriesCode := GenJournalBatch."No. Series";

//                     NoSeriesLine.Reset();
//                     NoSeriesLine.SetRange(NoSeriesLine."Series Code", DocNoSeriesCode);
//                     if NoSeriesLine.FINDLAST then
//                         LastDocNo := NoSeriesLine."Last No. Used";

//                     DocNo := NoSeriesManagement.GetNextNo(DocNoSeriesCode, Today, true);

//                     GenJournalLine1.Reset();
//                     GenJournalLine1.SetRange("Journal Template Name", TemplateName);
//                     GenJournalLine1.SetRange("Journal Batch Name", GenLedgerSetup."Atlas Collection Batch");
//                     if GenJournalLine1.FindLast then
//                         varLineNo := GenJournalLine1."Line No.";

//                     GenJournalLine.Reset();
//                     GenJournalLine.Init();
//                     GenJournalLine."Journal Template Name" := TemplateName;
//                     GenJournalLine."Journal Batch Name" := GenLedgerSetup."Atlas Collection Batch";
//                     GenJournalLine."Line No." := varLineNo + 10000;
//                     GenJournalLine."Document No." := DocNo;
//                     GenJournalLine.OffBal := true;
//                     GenJournalLine.Validate("Posting Date", CollectionTransaction.TranDate);
//                     GenJournalLine.Validate("Document Type", GenJournalLine."Document Type"::Payment);
//                     GenJournalLine.Validate("Account Type", GenJournalLine."Account Type"::Customer);
//                     GenJournalLine.Validate("Account No.", CollectionTransaction."Customer No.");
//                     GenJournalLine.Validate("Currency Code", CollectionTransaction.Currency);
//                     ///////
//                     CollectionTransactionAmt.Reset();
//                     CollectionTransactionAmt.SetRange(CollectionTransactionAmt.Error, false);
//                     CollectionTransactionAmt.SetRange(CollectionTransactionAmt."Payment Journal Created", false);
//                     CollectionTransactionAmt.SetRange(CollectionTransactionAmt."Payment Journal Document No.", '');
//                     CollectionTransactionAmt.SetRange(CollectionTransactionAmt."Customer No.", pCollectionTransaction1."Customer No.");
//                     CollectionTransactionAmt.SetRange(CollectionTransactionAmt.TranDate, pCollectionTransaction1.TranDate);
//                     CollectionTransactionAmt.SetRange(CollectionTransactionAmt."Balance Type", pCollectionTransaction1."Balance Type"::Off);
//                     if CollectionTransactionAmt.FindSet() then
//                         CollectionTransactionAmt.CalcSums("Payment Amount");
//                     ///////
//                     varAmt := ABS(CollectionTransactionAmt."Payment Amount");
//                     GenJournalLine.Validate(Amount, -(varAmt));
//                     GenJournalLine.Validate("Bal. Account Type", GenJournalLine."Bal. Account Type"::"G/L Account");
//                     GenJournalLine.Validate("Bal. Account No.", BankAccount."Off Balance G/L Account");
//                     GenJournalLine.Insert(true);
//                 end;

//                 CollectionTransaction."Payment Journal Created" := true;
//                 CollectionTransaction."Payment Journal Document No." := DocNo;
//                 CollectionTransaction.Error := FALSE;
//                 CollectionTransaction."Error Message" := '';
//                 CollectionTransaction.Modify();
//             until CollectionTransaction.Next() = 0;
//     end;

//     procedure ProcessTransferTransaction()
//     var
//         TransferTransaction: Record "Atlas Transfer Orders";
//         transferTransaction1: Record "Atlas Transfer Orders";
//         Text001: Label 'Transfer Order Creating  #1##########';
//         TransferHeader: Record "Transfer Header";
//     begin
//         GeneralLedgerSetup.Get();
//         GeneralLedgerSetup.TestField("From Location Atlas Transfer");
//         GeneralLedgerSetup.TestField("To Location Atlas Transfer");

//         if GuiAllowed then
//             Window.Open(Text001);

//         TransferTransaction.Reset();
//         TransferTransaction.SetRange(Error, false);
//         TransferTransaction.SetRange("Transfer Order Created", false);
//         TransferTransaction.SetRange("Transfer Order No.", '');
//         if TransferTransaction.FindSet() then
//             repeat
//                 if GuiAllowed then
//                     Window.Update(1, TransferTransaction.EntryNo);
//                 ClearLastError();

//                 Clear(TONo);
//                 Clear(LastNo);
//                 Clear(NoSeriesCode);

//                 if not CreateTransferOrder(TransferTransaction) then begin
//                     TransferTransaction.Reset();
//                     TransferTransaction1.SetRange("Transation Date", TransferTransaction."Transation Date");
//                     TransferTransaction1.SetRange("SKU Code", TransferTransaction."SKU Code");
//                     if TransferTransaction1.FindSet() then
//                         repeat
//                             TransferTransaction1.Error := true;
//                             TransferTransaction1."Error Message" := GetLastErrorText();
//                             TransferTransaction1."Transfer Order Created" := false;
//                             TransferTransaction1."Transfer Order No." := '';
//                             TransferTransaction1.Modify();
//                         until TransferTransaction1.Next() = 0;

//                     ClearLastError();
//                     TransferHeader.Reset();
//                     TransferHeader.SetRange(TransferHeader."No.", TONo);
//                     if TransferHeader.FindFirst() then
//                         TransferHeader.DELETE(true);

//                     NoSeriesLine.Reset();
//                     NoSeriesLine.SetRange(NoSeriesLine."Series Code", NoSeriesCode);
//                     if NoSeriesLine.FINDLAST then begin
//                         NoSeriesLine."Last No. Used" := LastNo;
//                         NoSeriesLine.MODifY;
//                     end;
//                 end

//             until TransferTransaction.Next() = 0;
//     end;

//     [TryFunction]
//     Procedure CreateTransferOrder(pTransferTransaction: Record "Atlas Transfer Orders")
//     var
//         TransferTransaction: Record "Atlas Transfer Orders";
//         HeaderCreated: Boolean;
//         TransferHeader: Record "Transfer Header";
//         TransferLine: Record "Transfer Line";
//         InvtSetup: Record "Inventory Setup";
//         //GeneralLedgerSetup: Record "General Ledger Setup";
//         NoSeriesManagement: Codeunit NoSeriesManagement;
//         varLineNo: Integer;
//         TransferLine2: Record "Transfer Line";
//         //AssignItemChargeSales: Codeunit "Item Charge Assgnt. (Sales)";
//         //ItemChargeAssgntSales: Record "Item Charge Assignment (Sales)";
//         Item: Record Item;
//     begin
//         Clear(HeaderCreated);

//         TransferTransaction.Reset();
//         TransferTransaction.SetRange(TransferTransaction.Error, false);
//         TransferTransaction.SetRange(TransferTransaction."Transfer Order Created", false);
//         TransferTransaction.SetRange(TransferTransaction."Transfer Order No.", '');
//         //TransferTransaction.SetRange(TransferTransaction."Customer No.", pSalesTransaction."Customer No.");
//         TransferTransaction.SetRange(TransferTransaction."Transation Date", pTransferTransaction."Transation Date");
//         TransferTransaction.SetRange("SKU Code", pTransferTransaction."SKU Code");
//         //TransferTransaction.SetFilter(qty, '>%1', 0);
//         if TransferTransaction.FindSet() then
//             repeat
//                 Item.Get(TransferTransaction."SKU Code");
//                 if TransferTransaction.Qty < 0 then
//                     Error('Inventory Shuold Be in Positive');
//                 GeneralLedgerSetup.Get();
//                 if not HeaderCreated then begin
//                     Clear(TONo);
//                     Clear(LastNo);
//                     Clear(NoSeriesCode);

//                     InvtSetup.Get();
//                     NoSeriesCode := InvtSetup."Transfer Order Nos.";

//                     NoSeriesLine.Reset();
//                     NoSeriesLine.SetRange(NoSeriesLine."Series Code", NoSeriesCode);
//                     if NoSeriesLine.FindLast() then
//                         LastNo := NoSeriesLine."Last No. Used";

//                     TONo := NoSeriesManagement.GetNextNo(NoSeriesCode, Today, true);

//                     TransferHeader.Reset();
//                     TransferHeader.Init();
//                     TransferHeader."No." := TONo;
//                     //TransferHeader."Atlas Order" := true;
//                     //TransferHeader.Validate("Sell-to Customer No.", SalesTransaction."Customer No.");
//                     TransferHeader.Validate("Posting Date", TransferTransaction."Transation Date");
//                     //TransferHeader.Status := TransferHeader.Status::Released;
//                     TransferHeader.Insert(true);
//                     HeaderCreated := true;
//                 end;

//                 TransferHeader.Reset();
//                 if TransferHeader.GET(TONo) then begin
//                     //  if TransferTransaction.Qty > 0 then begin
//                     TransferHeader.Validate("Transfer-from Code", GeneralLedgerSetup."From Location Atlas Transfer");
//                     TransferHeader.Validate("Transfer-To Code", GeneralLedgerSetup."To Location Atlas Transfer");
//                     TransferHeader.Validate("In-Transit Code", GeneralLedgerSetup."In-Transit Atlas Transfer");
//                     //end else begin

//                     TransferHeader.Modify(true);
//                     // end;
//                 end;


//                 TransferLine.Reset();
//                 TransferLine.SetRange("Document No.", TransferHeader."No.");
//                 TransferLine.SetRange("Item No.", TransferTransaction."SKU Code");
//                 if TransferLine.FindFirst() then begin
//                     TransferLine.Validate(Quantity, Abs(TransferLine.Quantity + TransferTransaction.Qty));
//                     TransferLine.Modify(true);
//                     ;
//                 end else begin
//                     varLineNo := varLineNo + 10000;
//                     TransferLine.Reset();
//                     TransferLine.Init();
//                     TransferLine."Document No." := TransferHeader."No.";
//                     TransferLine."Line No." := varLineNo;
//                     TransferLine.Validate("Item No.", TransferTransaction."SKU Code");
//                     TransferLine.Validate(Quantity, TransferTransaction.Qty);
//                     TransferLine.Insert(true);

//                 end;
//                 //SalesLine2.ShowItemChargeAssgnt;

//                 TransferTransaction."Transfer Order Created" := true;
//                 TransferTransaction."Transfer Order No." := TONo;
//                 TransferTransaction.Error := FALSE;
//                 TransferTransaction."Error Message" := '';
//                 TransferTransaction.Modify();
//             until TransferTransaction.Next() = 0;

//     end;

// }

