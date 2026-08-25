// xmlport 50005 "JV Uploader"
// {
//     Direction = Import;
//     FieldDelimiter = '<None>';
//     Format = VariableText;
//     FormatEvaluate = Legacy;
//     TableSeparator = '<NewLine>';
//     TextEncoding = MSDOS;
//     UseRequestPage = false;

//     schema
//     {
//         textelement(Root)
//         {
//             tableelement("Gen. Journal Line"; "Gen. Journal Line")
//             {
//                 XmlName = 'GenJnlLine';
//                 fieldelement(a; "Gen. Journal Line"."Journal Template Name")
//                 {
//                 }
//                 fieldelement(b; "Gen. Journal Line"."Journal Batch Name")
//                 {
//                 }

//                 fieldelement(c; "Gen. Journal Line"."Document Type")
//                 {
//                     FieldValidate = Yes;
//                 }
//                 fieldelement(d; "Gen. Journal Line"."Document No.")
//                 {
//                     FieldValidate = Yes;
//                 }
//                 fieldelement(e; "Gen. Journal Line"."Posting Date")
//                 {
//                     FieldValidate = Yes;
//                 }
//                 fieldelement(DocDate; "Gen. Journal Line"."Document Date")
//                 {
//                     FieldValidate = Yes;
//                 }
//                 fieldelement(f; "Gen. Journal Line"."Account Type")
//                 {
//                     FieldValidate = Yes;
//                 }
//                 fieldelement(AccNO; "Gen. Journal Line"."Account No.")
//                 {
//                     FieldValidate = Yes;
//                 }

//                 fieldelement(n; "Gen. Journal Line"."Location Code")
//                 {
//                     FieldValidate = Yes;
//                 }

//                 // textelement(AmountLine)
//                 // {

//                 // }
//                 fieldelement(h; "Gen. Journal Line".Amount)
//                 {
//                     FieldValidate = Yes;
//                 }
//                 fieldelement(i; "Gen. Journal Line"."Bal. Account Type")
//                 {
//                     FieldValidate = Yes;
//                 }
//                 fieldelement(j; "Gen. Journal Line"."Bal. Account No.")
//                 {
//                     FieldValidate = Yes;
//                 }
//                 fieldelement(GST; "Gen. Journal Line"."GST Group Code")
//                 {
//                     FieldValidate = Yes;
//                 }
//                 fieldelement(HSN; "Gen. Journal Line"."HSN/SAC Code")
//                 {
//                     FieldValidate = Yes;
//                 }

//                 fieldelement(m; "Gen. Journal Line"."External Document No.")
//                 {
//                 }
//                 fieldelement(o; "Gen. Journal Line"."Shortcut Dimension 1 Code")
//                 {
//                     FieldValidate = Yes;
//                 }

//                 fieldelement(MonthCode; "Gen. Journal Line"."Shortcut Dimension 2 Code")
//                 {
//                     FieldValidate = Yes;
//                 }
//                 // fieldelement(VehicleNo; "Gen. Journal Line"."Vehicle No.")
//                 // {
//                 //     FieldValidate = Yes;
//                 // }

//                 // fieldelement(BankRecoNo; "Gen. Journal Line"."Unique Bank Reco. No.")
//                 // {
//                 // }
//                 // fieldelement(ExpType; "Gen. Journal Line"."Expense Type")
//                 // {
//                 // }
//                 fieldelement(TdsSectionCode; "Gen. Journal Line"."TDS Section Code")
//                 {
//                 }
//                 // fieldelement(BillDate; "Gen. Journal Line"."Bill Date")
//                 // {
//                 // }
//                 // fieldelement(FromDate; "Gen. Journal Line"."From Date")
//                 // {
//                 // }
//                 // fieldelement(ToDate; "Gen. Journal Line"."To Date")
//                 // {
//                 // }
//                 // fieldelement(Department; "Gen. Journal Line".Department)
//                 // {
//                 //     FieldValidate = Yes;
//                 // }
//                 // fieldelement(NatureofSupply; "Gen. Journal Line"."Nature of Frequency")
//                 // {
//                 //     FieldValidate = Yes;
//                 // }
//                 fieldelement(BalGenPostingType; "Gen. Journal Line"."Bal. Gen. Posting Type")
//                 {
//                     FieldValidate = Yes;
//                 }
//                 //KPPL-WO-2602005-Start

//                 // fieldelement(DepartmentType; "Gen. Journal Line".Department)
//                 // {
//                 //     FieldValidate = Yes;
//                 // }
//                 // fieldelement(SubDepartmentType; "Gen. Journal Line"."Sub Department")
//                 // {
//                 //     FieldValidate = Yes;
//                 // }
//                 // fieldelement(ProductType; "Gen. Journal Line".Product)
//                 // {
//                 //     FieldValidate = Yes;
//                 // }
//                 // fieldelement(ProductType; "Gen. Journal Line".Product)
//                 // {
//                 //     FieldValidate = Yes;
//                 // }

//                 //KPPL-WO-2602005-Start

//                 trigger OnAfterInitRecord();
//                 begin
//                     RowNo += 1;
//                     IF RowNo = 1 THEN
//                         currXMLport.SKIP;
//                 end;

//                 trigger OnBeforeInsertRecord()
//                 var
//                     GenJoLine: Record "Gen. Journal Line";
//                     LineNo: Integer;
//                     AMount: Decimal;
//                     CallTaxEngine: Codeunit "Calculate Tax";
//                 begin
//                     GenJoLine.SetRange("Journal Template Name", "Gen. Journal Line"."Journal Template Name");
//                     GenJoLine.SetRange("Journal Batch Name", "Gen. Journal Line"."Journal Batch Name");
//                     if GenJoLine.FindLast() then
//                         LineNo := GenJoLine."Line No." + 10000 else
//                         LineNo := 10000;
//                     "Gen. Journal Line"."Line No." := LineNo;
//                     CallTaxEngine.CallTaxEngineOnGenJnlLine("Gen. Journal Line", "Gen. Journal Line");
//                     // Evaluate(AMount, AmountLine);
//                     // "Gen. Journal Line".Validate(Amount, AMount);
//                     // "Gen. Journal Line".VALIDATE("Gen. Journal Line"."Account No.", "Gen. Journal Line"."Account No.");
//                     // "Gen. Journal Line".VALIDATE("Gen. Journal Line".Narration);
//                     // "Gen. Journal Line".VALIDATE("Gen. Journal Line"."Bal. Account No.");
//                     // EVALUATE(Dim1, StateCode);
//                     // EVALUATE(Dim2, Happay);
//                     // EVALUATE(Dim3, PettyCash);
//                     // EVALUATE(Dim4, "Reward&Reco");
//                     // EVALUATE(Dim5, FixedDeposit);
//                     // EVALUATE(Dim6, Incentives);
//                     // "Gen. Journal Line".ValidateShortcutDimCode(3, );
//                     // "Gen. Journal Line".ValidateShortcutDimCode(4, Dim2);
//                     // "Gen. Journal Line".ValidateShortcutDimCode(5, Dim3);
//                     // "Gen. Journal Line".ValidateShortcutDimCode(6, Dim4);
//                     // "Gen. Journal Line".ValidateShortcutDimCode(7, Dim5);
//                     // "Gen. Journal Line".ValidateShortcutDimCode(8, Dim6);
//                     // EVALUATE(GST_Code, GSTGroup);
//                     // EVALUATE(Hsn1, HSN);
//                     // "Gen. Journal Line".VALIDATE("Gen. Journal Line"."GST Group Code", GST_Code);
//                     // "Gen. Journal Line".VALIDATE("Gen. Journal Line"."HSN/SAC Code", Hsn1);
//                     // "Gen. Journal Line".MODIFY(TRUE);
//                 end;

//                 trigger OnAfterInsertRecord()
//                 begin

//                 end;
//             }
//         }
//     }

//     requestpage
//     {

//         layout
//         {
//         }

//         actions
//         {
//         }
//     }

//     trigger OnPostXmlPort();
//     begin
//     end;

//     trigger OnPreXmlPort();
//     begin
//         FirstLine := TRUE;
//     end;


//     var
//         RowNo: Integer;
//         FirstLine: Boolean;
//         Dim1: Code[50];
//         Dim2: Code[50];
//         Dim3: Code[50];
//         Dim4: Code[50];
//         Dim5: Code[50];
//         Dim6: Code[50];
//         TypeOfTransactions: Option " ",Purchase,Sales;
//         DocumentNo: Code[20];
//         TotalDocLineNos: Integer;
//         Hsn1: Code[10];
//         GST_Code: Code[10];
// }

