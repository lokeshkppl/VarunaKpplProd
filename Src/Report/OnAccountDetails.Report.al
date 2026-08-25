// Report 50041 "On Account Details"
// {
//     // D-MSPL-SS_06Aug2020

//     ProcessingOnly = true;

//     dataset
//     {
//         dataitem(Customer;Customer)
//         {
//             DataItemTableView = sorting(Name) order(ascending);
//             RequestFilterFields = "No.";
//             column(ReportForNavId_1170000028; 1170000028)
//             {
//             }
//             dataitem(CLE;"Cust. Ledger Entry")
//             {
//                 DataItemLink = "Customer No."=field("No.");
//                 DataItemTableView = sorting("Customer No.","Posting Date") where(Reversed=const(false));
//                 column(ReportForNavId_1000000047; 1000000047)
//                 {
//                 }

//                 trigger OnAfterGetRecord()
//                 var
//                     AppliedCLE: Record "Cust. Ledger Entry";
//                 begin
//                     Clear(BillMonth);
//                     if not HeaderPrinted then
//                       MakeExcelHeader;
//                     CalcFields("Remaining Amt. (LCY)");
//                     if (CLE."Remaining Amt. (LCY)" = 0) and not AllAccountType then //MDPL
//                       CurrReport.Skip; //MDPL
//                     SrNo += 1;


//                     if "Posting Date" <> 0D then
//                       BillYear := Date2dmy("Posting Date",3);

//                     DimEntry.Reset;
//                     DimEntry.SetRange("Dimension Set ID",CLE."Dimension Set ID");
//                     if DimEntry.FindSet then repeat
//                       DimensionValue.Reset;
//                       DimensionValue.SetRange("Dimension Code",DimEntry."Dimension Code");
//                       DimensionValue.SetRange(Code,DimEntry."Dimension Value Code");
//                       DimensionValue.SetRange("Dimension Value ID",DimEntry."Dimension Value ID");
//                       if DimensionValue.FindFirst then begin
//                         //IF DimensionValue."Dimension Code" = 'PROJECT' THEN
//                         //  ProjectName := DimEntry."Dimension Value Code";

//                         if DimensionValue."Dimension Code" = 'MONTH' then
//                           BillMonth := DimensionValue.Code; //DimensionValue.Name; //+' '+FORMAT(CLE."Year Code");///bill year
//                       end;
//                     until DimEntry.Next = 0;

//                     if AppliedCLE.Get(CLE."Closed by Entry No.") then;

//                     AppliedCLE.CalcFields("Remaining Amt. (LCY)");

//                     CalcFields(CLE."Remaining Amt. (LCY)",CLE."Amount (LCY)",CLE.Amount,CLE."Remaining Amount");

//                     //Narration
//                     Clear(PostedNarration);
//                     Clear(PostedNarrationTxt);
//                     PostedNarration.Reset;
//                     PostedNarration.SetCurrentkey("Entry No.","Transaction No.");
//                     PostedNarration.SetRange("Entry No.", 0);
//                     PostedNarration.SetRange("Transaction No.",CLE."Transaction No.");
//                     if PostedNarration.FindSet then begin
//                       repeat
//                         if PostedNarration.Narration <> '' then
//                           NarrationTxt := PostedNarration.Narration;
//                     //    IF PostedNarration.Narration1 <> '' THEN BEGIN
//                     //      IF NarrationTxt = '' THEN
//                     //        NarrationTxt := PostedNarration.Narration1
//                     //      ELSE
//                     //        NarrationTxt := NarrationTxt + ';' + PostedNarration.Narration1;
//                     //    END;
//                     //    IF PostedNarration.Narration2 <> '' THEN BEGIN
//                     //      IF NarrationTxt = '' THEN
//                     //        NarrationTxt := PostedNarration.Narration2
//                     //      ELSE
//                     //        NarrationTxt := NarrationTxt +';' + PostedNarration.Narration2;
//                     //    END;

//                         if NarrationTxt <> '' then begin
//                           if PostedNarrationTxt = '' then
//                             PostedNarrationTxt := NarrationTxt
//                           else
//                             PostedNarrationTxt := CopyStr(PostedNarrationTxt + ';' + NarrationTxt, 1,249);
//                         end;
//                         Clear(NarrationTxt);
//                       until PostedNarration.Next =0;
//                     end;
//                     //Narration
//                     ExcelBuf.NewRow;
//                     ExcelBuf.AddColumn(SrNo,false,'',false,false,false,'',ExcelBuf."cell type"::Text);
//                     ExcelBuf.AddColumn(CLE."Posting Date",false,'',false,false,false,'',ExcelBuf."cell type"::Date);
//                     //ExcelBuf.AddColumn(CLE."Cheque No.",false,'',false,false,false,'',ExcelBuf."cell type"::Text); //3 - Cheque No/ RTGS/NEFT No.
//                     //ExcelBuf.AddColumn(CLE."Cheque Date",false,'',false,false,false,'',ExcelBuf."cell type"::Date);
//                     ExcelBuf.AddColumn(Abs(CLE.Amount),false,'',false,false,false,'',ExcelBuf."cell type"::Number);
//                     ExcelBuf.AddColumn(Abs(CLE.Amount) - Abs(CLE."Remaining Amt. (LCY)"),false,'',false,false,false,'',ExcelBuf."cell type"::Number); //'Amount Used'
//                     ExcelBuf.AddColumn(Abs(CLE."Remaining Amt. (LCY)"),false,'',false,false,false,'',ExcelBuf."cell type"::Number); //'Amount Not Used'
//                     ExcelBuf.AddColumn(Format(CLE."Location Code"),false,'',false,false,false,'',ExcelBuf."cell type"::Text);

//                     ExcelBuf.AddColumn(CLE."Entry No.",false,'',false,false,false,'',ExcelBuf."cell type"::Text); //'Vocuher Prepared Against Bill'
//                     ExcelBuf.AddColumn(BillMonth,false,'',false,false,false,'',ExcelBuf."cell type"::Text); //'Month Code'

//                     Clear(BankAccountLedgerEntry);
//                     BankAccountLedgerEntry.Reset;
//                     BankAccountLedgerEntry.SetRange("Document No.",CLE."Document No.");
//                     if BankAccountLedgerEntry.FindFirst then;
//                     ReconciledYN := 'N';
//                     if not (BankAccountLedgerEntry.Open) then
//                       ReconciledYN := 'Y';
//                     Clear(BankAccount);

//                     if BankAccount.Get(BankAccountLedgerEntry."Bank Account No.")then;

//                     Clear(ReceiveFromCust);
//                     if BankAccountLedgerEntry."Bal. Account Type" = BankAccountLedgerEntry."bal. account type"::Customer then
//                     if ReceiveFromCust.Get(BankAccountLedgerEntry."Bal. Account No.") then;

//                     CheckLedgerEntry.Reset;
//                     CheckLedgerEntry.SetRange("Bank Account Ledger Entry No.", BankAccountLedgerEntry."Entry No.");
//                     if CheckLedgerEntry.FindFirst then;
//                     //'Cancelled' Or 'Bounced'

//                     ExcelBuf.AddColumn(BankAccount."No.",false,'',false,false,false,'',ExcelBuf."cell type"::Text);//'Deposited In Bank' //BankAccount.Name
//                     ExcelBuf.AddColumn(CLE."Customer No.",false,'',false,false,false,'',ExcelBuf."cell type"::Text); //'Customer Code'
//                     ExcelBuf.AddColumn(CLE.Description,false,'',false,false,false,'',ExcelBuf."cell type"::Text); //'Received From' //ReceiveFromCust.Name
//                     ExcelBuf.AddColumn(CLE."Document No.",false,'',false,false,false,'',ExcelBuf."cell type"::Number); //'Transaction Document No'
//                     ExcelBuf.AddColumn(CLE."Document Date",false,'',false,false,false,'',ExcelBuf."cell type"::Number); //'Transaction Document Date'

//                     ExcelBuf.AddColumn(ReconciledYN,false,'',false,false,false,'',ExcelBuf."cell type"::Text); //'Reconciled Y/N'
//                     ExcelBuf.AddColumn('',false,'',false,false,false,'',ExcelBuf."cell type"::Text); //'Cheque Status'
//                     ExcelBuf.AddColumn(PostedNarrationTxt,false,'',false,false,false,'',ExcelBuf."cell type"::Text); //'Narration'
//                     HeaderPrinted := true;
//                 end;

//                 trigger OnPreDataItem()
//                 begin
//                     SetFilter("Document Type",'%1|%2',"document type"::Payment,"document type"::" ");
//                     if EndingDate <> 0D then
//                       SetFilter("Posting Date",'%1..%2',StartingDate,EndingDate);
//                 end;
//             }

//             trigger OnAfterGetRecord()
//             begin
//                 //Payment Terms


//                 // CLEAR(InvAmount);
//                 // CLEAR(VoucherAmt);
//                 // CLEAR(OnAccAmt);
//                 // CLEAR(OverDueAmount);
//                 // CLEAR(NotDueAmt);
//                 // CLEAR(CLEntry);
//                 // CLEntry.RESET;
//                 // CLEntry.SETRANGE("Customer No.","No.");
//                 // CLEntry.SETFILTER("Document Type",'%1|%2',CLEntry."Document Type"::Invoice,CLEntry."Document Type"::" ");
//                 // IF EndingDate <> 0D THEN
//                 //  CLEntry.SETFILTER("Posting Date",'..%1',EndingDate);
//                 // IF CLEntry.FINDSET THEN REPEAT
//                 //  CLEntry.CALCFIELDS("Remaining Amt. (LCY)");
//                 //
//                 //  IF CLEntry."Remaining Amt. (LCY)" > 0 THEN BEGIN
//                 //    //++ Total Invoice Bill Amount (Pending for Payment)
//                 //    IF CLEntry."Document Type" = CLEntry."Document Type"::Invoice THEN BEGIN
//                 //      InvAmount += CLEntry."Remaining Amt. (LCY)";
//                 //      TotalInvAmount += CLEntry."Remaining Amt. (LCY)";
//                 //    END ELSE BEGIN
//                 //      VoucherAmt += CLEntry."Remaining Amt. (LCY)";
//                 //      TotalVoucherAmt += CLEntry."Remaining Amt. (LCY)";
//                 //    END;
//                 //    //-- Total Invoice Bill Amount (Pending for Payment)
//                 //
//                 //    //>> OverDue & NotDue Amount
//                 //    IF CLEntry."Document Type" = CLEntry."Document Type"::Invoice THEN BEGIN
//                 //      BillDate := 0D;
//                 //      CLEAR(SalesInvHdr);
//                 //      IF SalesInvHdr.GET(CLEntry."Document No.") THEN BEGIN
//                 //        IF SalesInvHdr."Bill Submission Date" <> 0D THEN
//                 //          BillDate := CALCDATE(Customer."Payment Terms Code",SalesInvHdr."Bill Submission Date");
//                 //      END;
//                 //
//                 //      IF (BillDate < TODAY) AND (BillDate <> 0D) THEN BEGIN
//                 //        OverDueAmount += CLEntry."Remaining Amt. (LCY)";
//                 //        TOverDueAmount += CLEntry."Remaining Amt. (LCY)";
//                 //        AgeingAmtFun;
//                 //      END ELSE BEGIN
//                 //        NotDueAmt += CLEntry."Remaining Amt. (LCY)";
//                 //        TNotDueAmt += CLEntry."Remaining Amt. (LCY)";
//                 //      END;
//                 //        // END ELSE BEGIN
//                 //        // BillDate := CustLedger."Due Date";
//                 //        // IF (BillDate < TODAY) AND (BillDate <> 0D) THEN BEGIN
//                 //        //  OverDueAmt += CustLedg."Remaining Amt. (LCY)";
//                 //        //  TOverDueAmt += CustLedg."Remaining Amt. (LCY)";
//                 //        //  AgeingAmtFun;
//                 //        // END ELSE BEGIN
//                 //        //  NotDueAmt += CustLedg."Remaining Amt. (LCY)";
//                 //        //  TNotDueAmt += CustLedg."Remaining Amt. (LCY)";
//                 //        // END;
//                 //    END;
//                 //    //<< OverDue & NotDue Amount
//                 //  END;
//                 //
//                 //  //++ OnAccount Payment Received (Not Adjusted)
//                 //  IF CLEntry."Remaining Amt. (LCY)" < 0 THEN BEGIN
//                 //    OnAccAmt += CLEntry."Remaining Amt. (LCY)";
//                 //    TOnAccAmt += CLEntry."Remaining Amt. (LCY)";
//                 //  END;
//                 //  //-- OnAccount Payment Received (Not Adjusted)
//                 // UNTIL CLEntry.NEXT = 0;
//                 //

//                 //>>Balance Amount
//                 BalanceAmt := Abs(InvAmount) + Abs(VoucherAmt)- Abs(OnAccAmt);
//                 TBalanceAmt := Abs(InvAmount)+ Abs(VoucherAmt) - Abs(OnAccAmt);
//                 //<< Balance Amount

//                 // IF BalanceAmt = 0 THEN
//                 //  CurrReport.SKIP;

//                 Clear(AgeingDate);
//                 Clear(P_AgeingDate);
//             end;

//             trigger OnPostDataItem()
//             begin
//                 MakeExcelFooter;
//                 ExcelBuf.OnlyCreateBook2('',Format(ESheetName),'',COMPANYNAME,UserId,false);
//             end;

//             trigger OnPreDataItem()
//             begin
//                 Clear(SrNo);
//                 Clear(TotalVoucherAmt);
//                 ExcelBuf.DeleteAll;
//                 HeaderPrinted := false;
//             end;
//         }
//     }

//     requestpage
//     {

//         layout
//         {
//             area(content)
//             {
//                 group(Options)
//                 {
//                     Caption = 'Options';
//                     field(StartingDate;StartingDate)
//                     {
//                         ApplicationArea = Basic;
//                         Caption = 'Starting Date';
//                     }
//                     field(EndingDate;EndingDate)
//                     {
//                         ApplicationArea = Basic;
//                         Caption = 'Ending Date';
//                     }
//                     field(AllAccountType;AllAccountType)
//                     {
//                         ApplicationArea = Basic;
//                         Caption = 'All Account Types';
//                     }
//                 }
//             }
//         }

//         actions
//         {
//         }

//         trigger OnQueryClosePage(CloseAction: action): Boolean
//         begin
//             if (CloseAction = Action::OK) and (EndingDate = 0D) then
//               Error('Please enter date');
//         end;
//     }

//     labels
//     {
//     }

//     trigger OnPostReport()
//     begin
//         ExcelBuf.OnlyOpenExcel2();
//     end;

//     var
//         SrNoLbl: label 'Sr No.';
//         ProjectLbl: label 'Project';
//         PartyLbl: label 'Name of Parties';
//         CreditLbl: label 'Credit Period';
//         BillRefLbl: label 'Bill Ref No.';
//         BillTypeLbl: label 'Bill Type';
//         BillMonthLbl: label 'Bill Month';
//         BillDateLbl: label 'Bill Date';
//         BillSubmissionLbl: label 'Bill Submission Date';
//         DueDateLbl: label 'Due Date';
//         BillAmountLbl: label 'Bill Amount';
//         AdjustedAmtLbl: label 'Adjusted Amount';
//         BillStatusLbl: label 'Billing Status';
//         AgeingLbl: label 'Ageing';
//         RemarkLbl: label 'Remark';
//         DimEntry: Record "Dimension Set Entry";
//         DimensionValue: Record "Dimension Value";
//         VendLedg: Record "Vendor Ledger Entry";
//         DetailedCustEntry: Record "Detailed Cust. Ledg. Entry";
//         ExcelBuf: Record "Excel Buffer" temporary;
//         CompanyInfo: Record "Company Information";
//         CheckLedgerEntry: Record "Check Ledger Entry";
//         BankAccountLedgerEntry: Record "Bank Account Ledger Entry";
//         BankAccount: Record "Bank Account";
//         ReceiveFromCust: Record Customer;
//         PostedNarration: Record UnknownRecord16548;
//         StartingDate: Date;
//         EndingDate: Date;
//         SrNo: Integer;
//         ProjectName: Text;
//         BillMonth: Text;
//         RecoveryAmt: Decimal;
//         AdjustedAmt: Decimal;
//         BillYear: Integer;
//         DocumentType: Option " ",Payment,Invoice,"Credit Memo","Finance Charge Memo",Reminder,Refund;
//         AppliedDocTypeLbl: label 'Applied Document Type';
//         PaymentExpDateLbl: label 'Payment Expected Date';
//         "---BIS502": Integer;
//         OnAccAmt: Decimal;
//         NotDueAmt: Decimal;
//         BalanceAmt: Decimal;
//         Comment_txt: Text;
//         BillDate: Date;
//         "-----BIS502": label 'BIS502';
//         NoLbl: label 'No.';
//         NameLbl: label 'Name';
//         LocationLbl: label 'Location';
//         PaymentLbl: label 'Payment Terms';
//         InvoiceAmtLbl: label 'Total Invoice Bill amount Pending for Payment received';
//         OnAccountLbl: label 'On account Payment';
//         BalanceLbl: label 'Balance';
//         OverDueLbl: label 'Over Due';
//         NotDueLbl: label 'Not Due';
//         RemarksLbl: label 'Remarks';
//         HeaderPrinted: Boolean;
//         TRecoveryAmt: Decimal;
//         TAdjustedAmt: Decimal;
//         TOnAccAmt: Decimal;
//         TBalanceAmt: Decimal;
//         TNotDueAmt: Decimal;
//         TAgeingAmt: array [10] of Decimal;
//         BillingStatus2: Option All,"Not Submitted","No Due Amount","OverDue Amount";
//         IncludeCollected: Boolean;
//         OnAccountDetailsLbl: label 'On Account Details Report';
//         ReportDateLbl: label 'Report Date';
//         NoDueAmount: Decimal;
//         BillingStatus3: Text;
//         AmttoCustomer: Decimal;
//         TAMT: array [5] of Decimal;
//         TAMOUNT: array [8] of Decimal;
//         EFileName: label 'OnAccountDetails.xlsx';
//         ESheetName: label 'On Account Details';
//         InvAmount: Decimal;
//         TotalInvAmount: Decimal;
//         VoucherAmt: Decimal;
//         TotalVoucherAmt: Decimal;
//         OverDueAmount: Decimal;
//         TOverDueAmount: Decimal;
//         AgeingDate: Date;
//         P_AgeingDate: Date;
//         ReconciledYN: Text[10];
//         PostedNarrationTxt: Text[250];
//         NarrationTxt: Text;
//         AllAccountType: Boolean;

//     local procedure MakeExcelHeader()
//     begin
//         ExcelBuf.NewRow;
//         CompanyInfo.Get;
//         ExcelBuf.AddColumn(CompanyInfo.Name,false,'',true,false,true,'',ExcelBuf."cell type"::Text);
//         ExcelBuf.NewRow;
//         ExcelBuf.AddColumn(Format('On Account Details Report'),false,'',true,false,true,'',ExcelBuf."cell type"::Text);
//         ExcelBuf.NewRow;
//         ExcelBuf.AddColumn(ReportDateLbl,false,'',true,false,true,'',ExcelBuf."cell type"::Text);
//         ExcelBuf.AddColumn(EndingDate,false,'',true,false,true,'',ExcelBuf."cell type"::Text);

//         ExcelBuf.NewRow;
//         ExcelBuf.AddColumn(SrNoLbl,false,'',true,false,true,'',ExcelBuf."cell type"::Text);
//         ExcelBuf.AddColumn('Posting Date',false,'',true,false,true,'',ExcelBuf."cell type"::Text);
//         ExcelBuf.AddColumn('Cheque No/ RTGS/NEFT No.',false,'',true,false,true,'',ExcelBuf."cell type"::Text);
//         ExcelBuf.AddColumn('Cheque Date',false,'',true,false,true,'',ExcelBuf."cell type"::Text);
//         ExcelBuf.AddColumn('Posted Amount',false,'',true,false,true,'',ExcelBuf."cell type"::Text);
//         ExcelBuf.AddColumn('Amount Used',false,'',true,false,true,'',ExcelBuf."cell type"::Text);
//         ExcelBuf.AddColumn('Amount Not Used',false,'',true,false,true,'',ExcelBuf."cell type"::Text);
//         ExcelBuf.AddColumn('Location Code',false,'',true,false,true,'',ExcelBuf."cell type"::Text);
//         ExcelBuf.AddColumn('Vocuher Prepared Against Bill',false,'',true,false,true,'',ExcelBuf."cell type"::Text);
//         ExcelBuf.AddColumn('Month Code',false,'',true,false,true,'',ExcelBuf."cell type"::Text);
//         ExcelBuf.AddColumn('Deposited In Bank',false,'',true,false,true,'',ExcelBuf."cell type"::Text);
//         ExcelBuf.AddColumn('Customer Code',false,'',true,false,true,'',ExcelBuf."cell type"::Text);
//         ExcelBuf.AddColumn('Received From',false,'',true,false,true,'',ExcelBuf."cell type"::Text);
//         ExcelBuf.AddColumn('Transaction Document No',false,'',true,false,true,'',ExcelBuf."cell type"::Text);
//         ExcelBuf.AddColumn('Transaction Document Date',false,'',true,false,true,'',ExcelBuf."cell type"::Text);
//         ExcelBuf.AddColumn('Reconciled Y/N',false,'',true,false,true,'',ExcelBuf."cell type"::Text);
//         ExcelBuf.AddColumn('Cheque Status',false,'',true,false,true,'',ExcelBuf."cell type"::Text);
//         ExcelBuf.AddColumn('Narration',false,'',true,false,true,'',ExcelBuf."cell type"::Text);
//         HeaderPrinted := true;
//     end;


//     procedure MakeExcelBody()
//     var
//         J: Integer;
//     begin
//     end;


//     procedure MakeExcelFooter()
//     var
//         J: Integer;
//     begin
//         ExcelBuf.NewRow;
//         // ExcelBuf.AddColumn(FORMAT('Total'),FALSE,'',TRUE,FALSE,TRUE,'',ExcelBuf."Cell Type"::Text);
//         // ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Text);
//         // ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Date);
//         // ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Text);
//         // ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Date);
//         // ExcelBuf.AddColumn(TotalPostedAmount,FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Number);
//         // ExcelBuf.AddColumn(TotalAmountUsed,FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Number);
//         // ExcelBuf.AddColumn(TotalAmountNotUsed,FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Number);
//         // ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Text);
//         // ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Text);
//         // ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Text);
//         // ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Text);
//         // ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Text);
//         // ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Text);
//         // ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Text);
//         // ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Text);
//         // ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Text);
//     end;


//     procedure AgeingAmtFun()
//     begin
//     end;
// }

