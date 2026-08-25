report 50010 "GSTR2(ITC Register)"
{
    UsageCategory = ReportsAndAnalysis;
    Caption = 'GSTR2(ITC Register)';
    ApplicationArea = All;
    ProcessingOnly = true;
    dataset
    {
        dataitem(Integer; Integer)
        {
            DataItemTableView = where(Number = const(1));
            trigger OnAfterGetRecord()
            begin
                CreateBody();
                // ExcelBuffer.CreateNewBook('Item Wise Report');
                // ExcelBuffer.WriteSheet('Item Wise Report', CompanyName, UserId);
                ExcelBuffer.CreateNewBook('GSTR2(ITC Register)');
                ExcelBuffer.WriteSheet('GSTR2(ITC Register)', CompanyName, UserId);
                ExcelBuffer.SetFriendlyFilename('GSTR2(ITC Register)');
                ExcelBuffer.CloseBook();
                ExcelBuffer.OpenExcel();
                ;
            end;

            trigger OnPreDataItem()
            begin
                if (FromDate = 0D) or (ToDate = 0D) then
                    Error('Date reuried');
                if FromDate > ToDate then
                    Error('From date must be less than To Date');

                ExcelBuffer.DeleteAll();
                CreateHeader();
            end;
        }
    }

    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    field(FromDate; FromDate)
                    {
                        ApplicationArea = all;

                    }
                    field(ToDate; ToDate)
                    {
                        ApplicationArea = all;

                    }
                }
            }
        }

        actions
        {
            area(processing)
            {
                action(LayoutName)
                {

                }
            }
        }
    }
    var
        myInt: Integer;
        ExcelBuffer: Record "Excel Buffer";
        FromDate: Date;
        ToDate: Date;
        DocumentNo: Code[20];
        IGSTPer: Decimal;
        CGSTPer: Decimal;
        SGSTPer: Decimal;
        Companyonfo: Record "Company Information";

    local procedure CreateHeader()
    var
        myInt: Integer;
    begin
        ExcelBuffer.AddColumn('State', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
        );
        ExcelBuffer.AddColumn('Bill No.', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
      );
        ExcelBuffer.AddColumn('Bill Date', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
      );
        ExcelBuffer.AddColumn('Invoice Type', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
         );

        ExcelBuffer.AddColumn('Vendor Bill Date', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
      );
        ExcelBuffer.AddColumn('Source', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
      );
        ExcelBuffer.AddColumn('Reverse Type', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
       );
        ExcelBuffer.AddColumn('Vendor Name', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
      );
        ExcelBuffer.AddColumn('Suppler Gst No', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
      );
        ExcelBuffer.AddColumn('Bill Type', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
      );
        ExcelBuffer.AddColumn('Vendor Bill No', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
      );
        ExcelBuffer.AddColumn('Taxable Amount', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
      );
        ExcelBuffer.AddColumn('SGST Rate ', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
      );
        ExcelBuffer.AddColumn('SGST Input', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
      );
        ExcelBuffer.AddColumn('CGST Rate', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
      );
        ExcelBuffer.AddColumn('CGST Input', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
      );
        ExcelBuffer.AddColumn('IGST Rate', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
      );
        ExcelBuffer.AddColumn('IGST Input', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
      );
        //   ExcelBuffer.AddColumn('Discount', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
        // );
        //   ExcelBuffer.AddColumn('Discount Input', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
        // );
        ExcelBuffer.AddColumn('Invoice Amount', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
      );
        ExcelBuffer.AddColumn('Vocher No', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
      );
        ExcelBuffer.AddColumn('Registration Type', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
      );
        ExcelBuffer.AddColumn('HSN Code', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
      );
        ExcelBuffer.AddColumn('Expenses Type', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
      );
        ExcelBuffer.AddColumn('Entry By(EMP code)', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
      );
        ExcelBuffer.AddColumn('Entry Date', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
      );
        ExcelBuffer.AddColumn('Our GST Reg No', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
         );
        ExcelBuffer.AddColumn('Our Pan No', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
        );
    end;

    local procedure CreateBody()
    var
        myInt: Integer;
        DetailedGSTLedgerEnrty: Record "Detailed GST Ledger Entry";
        DetailedGSTLedgerEnrty2: Record "Detailed GST Ledger Entry";
        PIL: Record "Purch. Inv. Line";
        PIH: Record "Purch. Inv. Header";
        IGSTAMt: Decimal;
        CGSTAMT: Decimal;
        SCGSTAMt: Decimal;
        TaxableValue: Decimal;
        User: Record User;
        locationstatecd: Text;
        reclocation: Record Location;
        State: Record State;
    begin
        DetailedGSTLedgerEnrty.SetRange("Source Type", DetailedGSTLedgerEnrty."Source Type"::Vendor);
        DetailedGSTLedgerEnrty.SetRange("Posting Date", FromDate, ToDate);
        DetailedGSTLedgerEnrty.SetRange("Document Type", DetailedGSTLedgerEnrty."Document Type"::Invoice);
        DetailedGSTLedgerEnrty.SetFilter(Type, '<>%1', DetailedGSTLedgerEnrty.Type::Item);
        if DetailedGSTLedgerEnrty.FindFirst() then
            repeat
                if DocumentNo <> DetailedGSTLedgerEnrty."Document No." then begin

                    SCGSTAMt := 0;
                    CGSTAMT := 0;
                    IGSTPer := 0;
                    CGSTPer := 0;
                    SGSTPer := 0;
                    IGSTAMt := 0;

                    ExcelBuffer.NewRow();
                    DocumentNo := DetailedGSTLedgerEnrty."Document No.";
                    DetailedGSTLedgerEnrty2.SetRange("Document No.", DetailedGSTLedgerEnrty."Document No.");
                    DetailedGSTLedgerEnrty2.SetRange("Source Type", DetailedGSTLedgerEnrty2."Source Type"::Vendor);
                    DetailedGSTLedgerEnrty2.SetRange("Document Type", DetailedGSTLedgerEnrty2."Document Type"::Invoice);
                    if DetailedGSTLedgerEnrty2.FindFirst() then
                        repeat
                            IF DetailedGSTLedgerEnrty2."GST Component Code" = 'CGST' THEN BEGIN
                                CGSTPer := DetailedGSTLedgerEnrty2."GST %";
                                CGSTAmt += ABS(DetailedGSTLedgerEnrty2."GST Amount");

                            END ELSE
                                IF DetailedGSTLedgerEnrty2."GST Component Code" = 'SGST' THEN BEGIN
                                    SGSTPer := DetailedGSTLedgerEnrty2."GST %";
                                    SCGSTAMt += ABS(DetailedGSTLedgerEnrty2."GST Amount");

                                END ELSE
                                    IF DetailedGSTLedgerEnrty2."GST Component Code" = 'IGST' THEN BEGIN
                                        IGSTPer := DetailedGSTLedgerEnrty2."GST %";
                                        IGSTAmt += ABS(DetailedGSTLedgerEnrty2."GST Amount");

                                    END;
                            TaxableValue += DetailedGSTLedgerEnrty2."GST Base Amount";
                        until DetailedGSTLedgerEnrty2.Next() = 0;


                    PIH.Get(DetailedGSTLedgerEnrty."Document No.");
                    PIL.SetRange("Document No.", PIH."No.");
                    if PIL.FindFirst() then;
                    State.Reset();
                    if State.Get(PIH."Location State Code") then;
                    ExcelBuffer.AddColumn(State.Code + '- ' + State.Description, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                     );
                    ExcelBuffer.AddColumn(PIH."No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                     );
                    ExcelBuffer.AddColumn(PIH."Posting Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date
                     );
                    ExcelBuffer.AddColumn('Invoice', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                    );

                    ExcelBuffer.AddColumn(PIH."Document Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date
                     );
                    ExcelBuffer.AddColumn('Vendor', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                     );
                    ExcelBuffer.AddColumn('FCM', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                    ); ////reverse type add pending
                    ExcelBuffer.AddColumn(PIH."Buy-from Vendor Name", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                     );
                    ExcelBuffer.AddColumn(PIH."Vendor GST Reg. No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                     );
                    ExcelBuffer.AddColumn(PIl.Type, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                     );
                    ExcelBuffer.AddColumn(PIH."Vendor Invoice No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                     );
                    ExcelBuffer.AddColumn(TaxableValue, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
                     );

                    ExcelBuffer.AddColumn(SGSTPer, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
                    );
                    ExcelBuffer.AddColumn(SCGSTAMt, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
                     );
                    ExcelBuffer.AddColumn(CGSTPer, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
                      );
                    ExcelBuffer.AddColumn(CGSTAMt, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
                     );
                    ExcelBuffer.AddColumn(IGSTPer, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
                     );
                    ExcelBuffer.AddColumn(IGSTAMt, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
                     );
                    // ExcelBuffer.AddColumn(TaxableValue, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                    //  );
                    PIH.CalcFields("Invoice Discount Amount");
                    // ExcelBuffer.AddColumn(PIH."Invoice Discount Amount", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                    // );
                    ExcelBuffer.AddColumn(CGSTAMT + SCGSTAMt + IGSTAMt + TaxableValue, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
                    );
                    ExcelBuffer.AddColumn(PIH."Vendor Invoice No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                   );
                    ExcelBuffer.AddColumn(PIH."GST Vendor Type", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                   );
                    ExcelBuffer.AddColumn(PIL."HSN/SAC Code", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                  );
                    ExcelBuffer.AddColumn(PIL."No." + '- ' + PIL.Description, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                  );
                    if User.Get(PIH.SystemCreatedBy) then;
                    ExcelBuffer.AddColumn(User."Full Name", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                  );
                    ExcelBuffer.AddColumn(PIH."Posting Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date
                  );
                    ExcelBuffer.AddColumn(PIH."Location GST Reg. No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                     );
                    ExcelBuffer.AddColumn(Companyonfo."P.A.N. No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                    );

                end;
            until DetailedGSTLedgerEnrty.Next() = 0;
        CreateCRMemo();
    end;

    local procedure CreateCRMemo()
    var
        myInt: Integer;
        DetailedGSTLedgerEnrty: Record "Detailed GST Ledger Entry";
        DetailedGSTLedgerEnrty2: Record "Detailed GST Ledger Entry";
        PIL: Record "Purch. Cr. Memo Line";
        PIH: Record "Purch. Cr. Memo Hdr.";
        IGSTAMt: Decimal;
        CGSTAMT: Decimal;
        SCGSTAMt: Decimal;
        TaxableValue: Decimal;
        User: Record User;
        State: Record State;
    begin
        DetailedGSTLedgerEnrty.SetRange("Source Type", DetailedGSTLedgerEnrty."Source Type"::Vendor);
        DetailedGSTLedgerEnrty.SetRange("Posting Date", FromDate, ToDate);
        DetailedGSTLedgerEnrty.SetRange("Document Type", DetailedGSTLedgerEnrty."Document Type"::"Credit Memo");
        DetailedGSTLedgerEnrty.SetFilter(Type, '<>%1', DetailedGSTLedgerEnrty.Type::Item);
        if DetailedGSTLedgerEnrty.FindFirst() then
            repeat
                if DocumentNo <> DetailedGSTLedgerEnrty."Document No." then begin
                    ExcelBuffer.NewRow();
                    DocumentNo := DetailedGSTLedgerEnrty."Document No.";
                    DetailedGSTLedgerEnrty2.SetRange("Document No.", DetailedGSTLedgerEnrty."Document No.");
                    DetailedGSTLedgerEnrty2.SetRange("Source Type", DetailedGSTLedgerEnrty2."Source Type"::Vendor);
                    DetailedGSTLedgerEnrty2.SetRange("Document Type", DetailedGSTLedgerEnrty2."Document Type"::"Credit Memo");
                    if DetailedGSTLedgerEnrty2.FindFirst() then
                        repeat
                            case DetailedGSTLedgerEnrty2."GST Component Code" of
                                'IGST':
                                    IGSTAMt += DetailedGSTLedgerEnrty2."GST Amount";
                                'CGST':
                                    CGSTAMt += DetailedGSTLedgerEnrty2."GST Amount";
                                'SGST':
                                    SCGSTAMt += DetailedGSTLedgerEnrty2."GST Amount";
                            end;
                            TaxableValue += DetailedGSTLedgerEnrty2."GST Base Amount";

                        until DetailedGSTLedgerEnrty2.Next() = 0;


                    PIH.Get(DetailedGSTLedgerEnrty."Document No.");
                    PIL.SetRange("Document No.", PIH."No.");
                    if PIL.FindFirst() then;
                    if State.Get(PIH."Location State Code") then;
                    ExcelBuffer.AddColumn(State.Code + '- ' + State.Description, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                     );
                    ExcelBuffer.AddColumn(PIH."No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                     );
                    ExcelBuffer.AddColumn(PIH."Posting Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date
                     );
                    ExcelBuffer.AddColumn(PIH."Document Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date
                     );
                    ExcelBuffer.AddColumn('Vendor', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                     );
                    ExcelBuffer.AddColumn(PIH."Buy-from Vendor Name", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                     );
                    ExcelBuffer.AddColumn(PIH."Vendor GST Reg. No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                     );
                    ExcelBuffer.AddColumn(PIl.Type, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                     );
                    ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                     );
                    ExcelBuffer.AddColumn(TaxableValue, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
                     );
                    ExcelBuffer.AddColumn(SCGSTAMt, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
                     );
                    ExcelBuffer.AddColumn(TaxableValue, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
                     );
                    ExcelBuffer.AddColumn(CGSTAMt, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
                     );
                    ExcelBuffer.AddColumn(TaxableValue, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
                     );
                    ExcelBuffer.AddColumn(IGSTAMt, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
                     );
                    ExcelBuffer.AddColumn(TaxableValue, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
                     );
                    PIH.CalcFields("Invoice Discount Amount");
                    // ExcelBuffer.AddColumn(PIH."Invoice Discount Amount", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                    // );
                    ExcelBuffer.AddColumn(CGSTAMT + SCGSTAMt + IGSTAMt + TaxableValue, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
                    );
                    ExcelBuffer.AddColumn(PIH."Vendor Cr. Memo No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                   );
                    ExcelBuffer.AddColumn(PIH."GST Vendor Type", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                   );
                    ExcelBuffer.AddColumn(PIL."HSN/SAC Code", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                  );
                    ExcelBuffer.AddColumn(PIL."No." + '- ' + PIL.Description, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                  );
                    if User.Get(PIH.SystemCreatedBy) then;
                    ExcelBuffer.AddColumn(User."Full Name", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                  );
                    ExcelBuffer.AddColumn(PIH."Posting Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date
                  );
                    ExcelBuffer.AddColumn(Companyonfo."P.A.N. No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                      );

                end;
            until DetailedGSTLedgerEnrty.Next() = 0;
    end;

    trigger OnPreReport()
    begin
        Companyonfo.get;
    end;

}