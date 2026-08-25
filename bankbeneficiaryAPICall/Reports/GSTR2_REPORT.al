// report 70003 "GSTR2 Report VIL"
// {
//     UsageCategory = ReportsAndAnalysis;
//     Caption = 'GSTR2 Report VIL';
//     ApplicationArea = All;
//     ProcessingOnly = true;
//     dataset
//     {
//         dataitem(Integer; Integer)
//         {
//             DataItemTableView = where(Number = const(1));
//             trigger OnAfterGetRecord()
//             begin
//                 CreateBody();
//                 ExcelBuffer.CreateNewBook('GSTR2 Report VIL');
//                 ExcelBuffer.WriteSheet('GSTR2 Report VIL', CompanyName, UserId);

//                 ExcelBuffer.CloseBook();
//                 ExcelBuffer.SetFriendlyFilename('GSTR2 Report VIL');
//                 ExcelBuffer.OpenExcel();
//                 ;
//             end;

//             trigger OnPreDataItem()
//             begin
//                 ExcelBuffer.DeleteAll();
//                 CreateHeader();
//             end;
//         }
//     }

//     requestpage
//     {
//         AboutTitle = 'Teaching tip title';
//         AboutText = 'Teaching tip content';
//         layout
//         {
//             area(Content)
//             {
//                 group(GroupName)
//                 {
//                     field(FromDate; FromDate)
//                     {
//                         ApplicationArea = all;

//                     }
//                     field(ToDate; ToDate)
//                     {
//                         ApplicationArea = all;

//                     }
//                 }
//             }
//         }

//         actions
//         {
//             area(processing)
//             {
//                 action(LayoutName)
//                 {

//                 }
//             }
//         }
//     }
//     var
//         myInt: Integer;
//         ExcelBuffer: Record "Excel Buffer";
//         FromDate: Date;
//         ToDate: Date;
//         DocumentNo: Code[20];

//     local procedure CreateHeader()
//     var
//         myInt: Integer;
//     begin
//         ExcelBuffer.AddColumn('State', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//         );
//         ExcelBuffer.AddColumn('Bill No.', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//       );
//         ExcelBuffer.AddColumn('Bill Date', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//       );
//         ExcelBuffer.AddColumn('Vendor Bill Date', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//       );
//         ExcelBuffer.AddColumn('Source', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//       );
//         ExcelBuffer.AddColumn('Vendor Name', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//       );
//         ExcelBuffer.AddColumn('Suppler Gst No', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//       );
//         ExcelBuffer.AddColumn('Bill Type', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//       );
//         ExcelBuffer.AddColumn('Vendor Bill No', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//       );
//         ExcelBuffer.AddColumn('Taxable Amount', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//       );
//         //   ExcelBuffer.AddColumn('SGST ', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//         // );
//         ExcelBuffer.AddColumn('SGST A/C', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//       );
//         //   ExcelBuffer.AddColumn('CGST', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//         // );
//         ExcelBuffer.AddColumn('CGST A/C', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//       );
//         //   ExcelBuffer.AddColumn('IGST', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//         // );
//         ExcelBuffer.AddColumn('IGST A/C', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//       );
//         //   ExcelBuffer.AddColumn('Discount', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//         // );
//         ExcelBuffer.AddColumn('Discount A/C', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//       );
//         ExcelBuffer.AddColumn('Net Amount', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//       );
//         ExcelBuffer.AddColumn('Vocher No', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//       );
//         ExcelBuffer.AddColumn('Registration Type', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//       );
//         ExcelBuffer.AddColumn('HSN Code', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//       );
//         ExcelBuffer.AddColumn('Expenses Type', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//       );
//         ExcelBuffer.AddColumn('Entry By(EMP code)', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//       );
//         ExcelBuffer.AddColumn('Entry Date', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
//       );
//     end;

//     local procedure CreateBody()
//     var
//         myInt: Integer;
//         DetailedGSTLedgerEnrty: Record "Detailed GST Ledger Entry";
//         DetailedGSTLedgerEnrty2: Record "Detailed GST Ledger Entry";
//         PIL: Record "Purch. Inv. Line";
//         PIH: Record "Purch. Inv. Header";
//         IGSTAMt: Decimal;
//         CGSTAMT: Decimal;
//         SCGSTAMt: Decimal;
//         TaxableValue: Decimal;
//         User: Record User;
//         locationstatecd: Text;
//         reclocation: Record Location;
//         State: Record State;
//     begin
//         DetailedGSTLedgerEnrty.SetRange("Source Type", DetailedGSTLedgerEnrty."Source Type"::Vendor);
//         DetailedGSTLedgerEnrty.SetRange("Posting Date", FromDate, ToDate);
//         DetailedGSTLedgerEnrty.SetRange("Document Type", DetailedGSTLedgerEnrty."Document Type"::Invoice);
//         DetailedGSTLedgerEnrty.SetFilter(Type, '<>%1', DetailedGSTLedgerEnrty.Type::Item);
//         if DetailedGSTLedgerEnrty.FindFirst() then
//             repeat
//                 if DocumentNo <> DetailedGSTLedgerEnrty."Document No." then begin
//                     SCGSTAMt := 0;
//                     CGSTAMT := 0;
//                     IGSTAMt := 0;
//                     ExcelBuffer.NewRow();
//                     DocumentNo := DetailedGSTLedgerEnrty."Document No.";
//                     DetailedGSTLedgerEnrty2.SetRange("Document No.", DetailedGSTLedgerEnrty."Document No.");
//                     DetailedGSTLedgerEnrty2.SetRange("Source Type", DetailedGSTLedgerEnrty2."Source Type"::Vendor);
//                     DetailedGSTLedgerEnrty2.SetRange("Document Type", DetailedGSTLedgerEnrty2."Document Type"::Invoice);
//                     if DetailedGSTLedgerEnrty2.FindFirst() then
//                         repeat
//                             case DetailedGSTLedgerEnrty2."GST Component Code" of
//                                 'IGST':
//                                     IGSTAMt += DetailedGSTLedgerEnrty2."GST Amount";
//                                 'CGST':
//                                     CGSTAMt += DetailedGSTLedgerEnrty2."GST Amount";
//                                 'SGST':
//                                     SCGSTAMt += DetailedGSTLedgerEnrty2."GST Amount";
//                             end;
//                             TaxableValue += DetailedGSTLedgerEnrty2."GST Base Amount";

//                         until DetailedGSTLedgerEnrty2.Next() = 0;


//                     PIH.Get(DetailedGSTLedgerEnrty."Document No.");
//                     PIL.SetRange("Document No.", PIH."No.");
//                     if PIL.FindFirst() then;
//                     reclocation.Reset();
//                     if State.Get(PIH."Location State Code") then
//                         locationstatecd := State.Code + ' ' + State.Description;
//                     ExcelBuffer.AddColumn(locationstatecd, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn(PIH."No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn(PIH."Posting Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn(PIH."Document Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn('Vendor', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn(PIH."Buy-from Vendor Name", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn(PIH."Vendor GST Reg. No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn(PIl.Type, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn(PIH."Vendor Invoice No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn(TaxableValue, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn(SCGSTAMt, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     // ExcelBuffer.AddColumn(TaxableValue, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                     //  );
//                     ExcelBuffer.AddColumn(CGSTAMt, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     // ExcelBuffer.AddColumn(TaxableValue, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                     //  );
//                     ExcelBuffer.AddColumn(IGSTAMt, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     // ExcelBuffer.AddColumn(TaxableValue, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                     //  );
//                     PIH.CalcFields("Invoice Discount Amount");
//                     ExcelBuffer.AddColumn(PIH."Invoice Discount Amount", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                     );
//                     ExcelBuffer.AddColumn(CGSTAMT + SCGSTAMt + IGSTAMt + TaxableValue, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                     );
//                     ExcelBuffer.AddColumn(PIH."No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                    );
//                     ExcelBuffer.AddColumn(PIH."GST Vendor Type", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                    );
//                     ExcelBuffer.AddColumn(PIL."HSN/SAC Code", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                   );
//                     ExcelBuffer.AddColumn(PIL."No." + ' - ' + PIL.Description, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                   );
//                     if User.Get(PIH.SystemCreatedBy) then;
//                     ExcelBuffer.AddColumn(User."Full Name", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                   );
//                     ExcelBuffer.AddColumn(PIH."Posting Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                   );

//                 end;
//             until DetailedGSTLedgerEnrty.Next() = 0;
//         CreateCRMemo();
//     end;

//     local procedure CreateCRMemo()
//     var
//         myInt: Integer;
//         DetailedGSTLedgerEnrty: Record "Detailed GST Ledger Entry";
//         DetailedGSTLedgerEnrty2: Record "Detailed GST Ledger Entry";
//         PIL: Record "Purch. Cr. Memo Line";
//         PIH: Record "Purch. Cr. Memo Hdr.";
//         IGSTAMt: Decimal;
//         CGSTAMT: Decimal;
//         SCGSTAMt: Decimal;
//         TaxableValue: Decimal;
//         User: Record User;
//     begin
//         DetailedGSTLedgerEnrty.SetRange("Source Type", DetailedGSTLedgerEnrty."Source Type"::Vendor);
//         DetailedGSTLedgerEnrty.SetRange("Posting Date", FromDate, ToDate);
//         DetailedGSTLedgerEnrty.SetRange("Document Type", DetailedGSTLedgerEnrty."Document Type"::"Credit Memo");
//         DetailedGSTLedgerEnrty.SetFilter(Type, '<>%1', DetailedGSTLedgerEnrty.Type::Item);
//         if DetailedGSTLedgerEnrty.FindFirst() then
//             repeat
//                 if DocumentNo <> DetailedGSTLedgerEnrty."Document No." then begin
//                     ExcelBuffer.NewRow();
//                     DocumentNo := DetailedGSTLedgerEnrty."Document No.";
//                     DetailedGSTLedgerEnrty2.SetRange("Document No.", DetailedGSTLedgerEnrty."Document No.");
//                     DetailedGSTLedgerEnrty2.SetRange("Source Type", DetailedGSTLedgerEnrty2."Source Type"::Vendor);
//                     DetailedGSTLedgerEnrty2.SetRange("Document Type", DetailedGSTLedgerEnrty2."Document Type"::"Credit Memo");
//                     if DetailedGSTLedgerEnrty2.FindFirst() then
//                         repeat
//                             case DetailedGSTLedgerEnrty2."GST Component Code" of
//                                 'IGST':
//                                     IGSTAMt += DetailedGSTLedgerEnrty2."GST Amount";
//                                 'CGST':
//                                     CGSTAMt += DetailedGSTLedgerEnrty2."GST Amount";
//                                 'SGST':
//                                     SCGSTAMt += DetailedGSTLedgerEnrty2."GST Amount";
//                             end;
//                             TaxableValue += DetailedGSTLedgerEnrty2."GST Base Amount";

//                         until DetailedGSTLedgerEnrty2.Next() = 0;


//                     PIH.Get(DetailedGSTLedgerEnrty."Document No.");
//                     PIL.SetRange("Document No.", PIH."No.");
//                     if PIL.FindFirst() then;
//                     ExcelBuffer.AddColumn(PIH."Buy-from Post Code", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn(PIH."No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn(PIH."Posting Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn(PIH."Document Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn('Vendor', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn(PIH."Buy-from Vendor Name", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn(PIH."Vendor GST Reg. No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn(PIl.Type, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn(TaxableValue, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn(SCGSTAMt, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn(TaxableValue, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn(CGSTAMt, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn(TaxableValue, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn(IGSTAMt, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     ExcelBuffer.AddColumn(TaxableValue, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                      );
//                     PIH.CalcFields("Invoice Discount Amount");
//                     ExcelBuffer.AddColumn(PIH."Invoice Discount Amount", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                     );
//                     ExcelBuffer.AddColumn(CGSTAMT + SCGSTAMt + IGSTAMt + TaxableValue, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                     );
//                     ExcelBuffer.AddColumn(PIH."No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                    );
//                     ExcelBuffer.AddColumn(PIH."GST Vendor Type", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                    );
//                     ExcelBuffer.AddColumn(PIL."HSN/SAC Code", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                   );
//                     ExcelBuffer.AddColumn(PIL."No." + ' - ' + PIL.Description, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                   );
//                     if User.Get(PIH.SystemCreatedBy) then;
//                     ExcelBuffer.AddColumn(User."Full Name", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                   );
//                     ExcelBuffer.AddColumn(PIH."Posting Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
//                   );

//                 end;
//             until DetailedGSTLedgerEnrty.Next() = 0;
//     end;

// }