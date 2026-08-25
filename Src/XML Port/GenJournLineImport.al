// xmlport 50015 "Gen Journal Export"
// {
//     Direction = Export;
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
//             tableelement(Company; Integer)
//             {
//                 SourceTableView = SORTING(Number) ORDER(Ascending) WHERE(Number = CONST(1));

//                 textattribute(TemplateName)
//                 {
//                     trigger OnBeforePassVariable()
//                     begin
//                         TemplateName := GenJournLine.FIELDCAPTION("Journal Template Name");
//                     end;
//                 }
//                 textattribute(Batch)
//                 {
//                     trigger OnBeforePassVariable()
//                     begin
//                         Batch := GenJournLine.FIELDCAPTION("Journal Batch Name");
//                     end;
//                 }

//                 textattribute(DocumentType)
//                 {
//                     trigger OnBeforePassVariable()
//                     begin
//                         DocumentType := GenJournLine.FIELDCAPTION("Document Type");
//                     end;
//                 }
//                 textattribute(DocumentNo1)
//                 {
//                     trigger OnBeforePassVariable()
//                     begin
//                         DocumentNo1 := GenJournLine.FIELDCAPTION("Document No.");
//                     end;
//                 }
//                 textattribute(PostingDate)
//                 {
//                     trigger OnBeforePassVariable()
//                     begin
//                         PostingDate := GenJournLine.FIELDCAPTION("Posting Date");
//                     end;
//                 }
//                 textattribute(DocumentDate)
//                 {
//                     trigger OnBeforePassVariable()
//                     begin
//                         DocumentDate := GenJournLine.FIELDCAPTION("Document Date");
//                     end;
//                 }
//                 textattribute(AccountType)
//                 {
//                     trigger OnBeforePassVariable()
//                     begin
//                         AccountType := GenJournLine.FIELDCAPTION("Account Type");
//                     end;
//                 }
//                 textattribute(AccountNo)
//                 {
//                     trigger OnBeforePassVariable()
//                     begin
//                         AccountNo := GenJournLine.FIELDCAPTION("Account No.");
//                     end;
//                 }


//                 textattribute(LocationCode)
//                 {
//                     trigger OnBeforePassVariable()
//                     begin
//                         LocationCode := GenJournLine.FIELDCAPTION("Location Code");
//                     end;
//                 }



//                 textattribute(Amount)
//                 {
//                     trigger OnBeforePassVariable()
//                     begin
//                         Amount := GenJournLine.FIELDCAPTION("Amount");
//                     end;
//                 }
//                 textattribute(BalAccType)
//                 {
//                     trigger OnBeforePassVariable()
//                     begin
//                         BalAccType := GenJournLine.FIELDCAPTION("Bal. Account Type");
//                     end;
//                 }
//                 textattribute(BalAccNo)
//                 {
//                     trigger OnBeforePassVariable()
//                     begin
//                         BalAccNo := GenJournLine.FIELDCAPTION("Bal. Account No.");
//                     end;
//                 }
//                 textattribute(gstgroup)
//                 {
//                     trigger OnBeforePassVariable()
//                     begin
//                         gstgroup := 'GST Group';
//                     end;
//                 }
//                 textattribute(HS)
//                 {
//                     trigger OnBeforePassVariable()
//                     begin
//                         HS := 'HSN/SAC code';
//                     end;
//                 }
//                 textattribute(ExternalDocNo)
//                 {
//                     trigger OnBeforePassVariable()
//                     begin
//                         ExternalDocNo := GenJournLine.FieldCaption("External Document No.");
//                     end;
//                 }
//                 textattribute(Dimension1)
//                 {
//                     trigger OnBeforePassVariable()
//                     begin
//                         Dimension1 := GenJournLine.FieldCaption("Shortcut Dimension 1 Code");
//                         Dimension1 := 'Project Code';
//                     end;
//                 }
//                 textattribute(MonthCode)
//                 {
//                     trigger OnBeforePassVariable()
//                     begin
//                         MonthCode := 'Month Code';
//                     end;
//                 }
//                 textattribute(VehicleNo)
//                 {
//                     trigger OnBeforePassVariable()
//                     begin
//                         VehicleNo := 'Vehicle No.';
//                     end;
//                 }
//                 // textattribute(Narration)
//                 // {
//                 //     trigger OnBeforePassVariable()
//                 //     begin
//                 //         Narration := GenJournLine.FieldCaption(Narration);
//                 //     end;
//                 // }

//                 // textattribute(Dimension2)
//                 // {
//                 //     trigger OnBeforePassVariable()
//                 //     begin
//                 //         Dimension2 := GenJournLine.FieldCaption("Shortcut Dimension 2 Code");
//                 //     end;
//                 // }


//                 // textattribute(happay)
//                 // {

//                 // }
//                 // textattribute(pettycash)
//                 // {
//                 //     XmlName = 'PettyCash';
//                 // }
//                 // textattribute("reward&reco")
//                 // {
//                 //     XmlName = 'RewardReco';
//                 // }
//                 // textattribute(incentives)
//                 // {
//                 //     XmlName = 'Incentives';
//                 // }
//                 // textattribute(fixeddeposit)
//                 // {
//                 //     XmlName = 'FixedDeposit';
//                 // }
//                 // textattribute(BankRecoNo)
//                 // {
//                 //     trigger OnBeforePassVariable()
//                 //     begin
//                 //         BankRecoNo := GenJournLine.FieldCaption("Unique Bank Reco. No.");
//                 //     end;
//                 // }
//                 // textattribute(ExpType)
//                 // {
//                 //     trigger OnBeforePassVariable()
//                 //     begin
//                 //         ExpType := GenJournLine.FieldCaption("Expense Type");
//                 //     end;
//                 // }
//                 textattribute(TdsSectionCode)
//                 {
//                     trigger OnBeforePassVariable()
//                     begin
//                         TdsSectionCode := GenJournLine.FieldCaption("TDS Section Code");
//                     end;
//                 }
//                 // textattribute(BillDate)
//                 // {
//                 //     trigger OnBeforePassVariable()
//                 //     begin
//                 //         BillDate := GenJournLine.FieldCaption("Bill Date");
//                 //     end;
//                 // }
//                 // textattribute(FromDate)
//                 // {
//                 //     trigger OnBeforePassVariable()
//                 //     begin
//                 //         FromDate := GenJournLine.FieldCaption("From Date");
//                 //     end;
//                 // }
//                 // textattribute(ToDate)
//                 // {
//                 //     trigger OnBeforePassVariable()
//                 //     begin
//                 //         ToDate := GenJournLine.FieldCaption("To Date");
//                 //     end;
//                 // }
//                 // textattribute(DepartmentCode)
//                 // {
//                 //     trigger OnBeforePassVariable()
//                 //     begin
//                 //         DepartmentCode := GenJournLine.FieldCaption(Department);
//                 //     end;
//                 // }
//                 // textattribute(NatureofFrequency)
//                 // {
//                 //     trigger OnBeforePassVariable()
//                 //     begin
//                 //         NatureofFrequency := GenJournLine.FieldCaption("Nature of Frequency");
//                 //     end;
//                 // }

//                 textattribute(BalGenPostingType)
//                 {
//                     trigger OnBeforePassVariable()
//                     begin
//                         BalGenPostingType := GenJournLine.FieldCaption("Bal. Gen. Posting Type");
//                     end;
//                 }
//                 //KPPL-WO-2602005-Start
//                 // textattribute(DepartmentType)
//                 // {
//                 //     trigger OnBeforePassVariable()
//                 //     begin
//                 //         DepartmentType := GenJournLine.FieldCaption(Department);
//                 //     end;
//                 // }
//                 // textattribute(SubDepartmentType)
//                 // {
//                 //     trigger OnBeforePassVariable()
//                 //     begin
//                 //         SubDepartmentType := GenJournLine.FieldCaption("Sub Department");
//                 //     end;
//                 // }
//                 // textattribute(ProductType)
//                 // {
//                 //     trigger OnBeforePassVariable()
//                 //     begin
//                 //         ProductType := GenJournLine.FieldCaption(Product);
//                 //     end;
//                 // }

//                 //KPPL-WO-2602005-Start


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
//         MESSAGE('Done');
//     end;

//     trigger OnPreXmlPort();
//     begin
//         FirstLine := TRUE;
//     end;

//     var
//         GenJournLine: Record "Gen. Journal Line";
//         CalculateTax: Codeunit "Calculate Tax";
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

