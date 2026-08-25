report 70002 "Purchase Register New"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;

    dataset
    {
        dataitem(Vendor; Vendor)
        {
            trigger OnPreDataItem()
            begin
                ExcelBuffer.DeleteAll();
                MakeExcelHeader();
            end;

            trigger OnAfterGetRecord()
            begin
                MakeExcelBody();
            end;

            trigger OnPostDataItem()
            begin
                ExcelBuffer.CreateNewBook('Purchase Register');

                ExcelBuffer.WriteSheet('Purchase Register', CompanyName, UserId);
                ExcelBuffer.SetFriendlyFilename('Purchase Register');
                ExcelBuffer.CloseBook();
                ExcelBuffer.OpenExcel();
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
                        trigger OnValidate()
                        begin
                            if ToDate = 0D then
                                Error(EndDateErr);

                            if (FromDate <> 0D) and (ToDate <> 0D) and (FromDate > ToDate) then
                                Error(StartDtGreaterErr);
                        end;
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
        FromDate: Date;
        ToDate: Date;
        ExcelBuffer: Record "Excel Buffer";
        PurchInvoiceLine: Record "Purch. Inv. Line";
        PurchCrMemoLine: Record "Purch. Cr. Memo Line";
        IGSTAmtINV: Decimal;
        CGSTAmtINV: Decimal;
        SGSTAmtINV: Decimal;
        SGSTAmtCr: Decimal;
        IGSTAmtCr: Decimal;
        CGSTAmtCr: Decimal;
        GRNDocNo: text;
        StartDateErr: Label 'You must enter Start Date.';
        EndDateErr: Label 'You must enter End Date.';
        StartDtGreaterErr: Label 'You must not enter Start Date that is greater than End Date.';
        f: Page 139;

    local procedure MakeExcelBody()
    var
        myInt: Integer;
        PurchInvocieHeader: Record "Purch. Inv. Header";
        PurchCrMemoHeader: Record "Purch. Cr. Memo Hdr.";
        PurcReciptLine: Record "Purch. Rcpt. Line" temporary;
        ValueEntry: Record "Value Entry";
    begin
        PurchInvoiceLine.Reset();
        PurchInvoiceLine.SetRange("Buy-from Vendor No.", Vendor."No.");
        PurchInvoiceLine.SetRange("Posting Date", FromDate, ToDate);
        if PurchInvoiceLine.FindFirst() then
            repeat
                Clear(GRNDocNo);

                PurchInvoiceLine.FilterPstdDocLineValueEntries(ValueEntry);
                PurchInvoiceLine.GetPurchRcptLines(PurcReciptLine);
                if PurchInvocieHeader.Get(PurchInvoiceLine."Document No.") then;
                // PurcReciptLine.SetRange("Order No.", PurchInvoiceLine."Order No.");
                // PurcReciptLine.SetRange("Order Line No.", PurchInvoiceLine."Order Line No.");
                if PurcReciptLine.FindFirst() then
                    repeat
                        GRNDocNo += PurcReciptLine."Document No." + ', ';
                    until PurcReciptLine.Next() = 0;
                if GRNDocNo <> '' then
                    GRNDocNo := CopyStr(GRNDocNo, 1, StrLen(GRNDocNo) - 2);
                ExcelBuffer.NewRow();
                ExcelBuffer.AddColumn(PurchInvoiceLine."Location Code", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn('Invoice', FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchInvoiceLine."Order No.", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchInvocieHeader."Order Date", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Date);
                ExcelBuffer.AddColumn(PurchInvoiceLine."Document No.", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchInvocieHeader."Document Date", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Date);
                ExcelBuffer.AddColumn(GRNDocNo, FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchInvoiceLine."Buy-from Vendor No.", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchInvocieHeader."Buy-from Vendor Name", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(Vendor."GST Registration No.", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchInvocieHeader."Vendor Invoice No.", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchInvocieHeader."Document Date", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchInvoiceLine."Bin Code", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchInvoiceLine."No.", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchInvoiceLine.Description, FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchInvoiceLine.Quantity, FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Number);
                ExcelBuffer.AddColumn(PurchInvoiceLine."Direct Unit Cost", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Number);
                ExcelBuffer.AddColumn(PurchInvoiceLine."Line Amount", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Number);
                ExcelBuffer.AddColumn(PurchInvoiceLine."GST Group Code", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchInvoiceLine."HSN/SAC Code", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);

                AddGSTDetailsForInvoice(PurchInvoiceLine);

                ExcelBuffer.AddColumn(CGSTAmtINV, FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Number);
                ExcelBuffer.AddColumn(SGSTAmtINV, FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Number);
                ExcelBuffer.AddColumn(IGSTAmtINV, FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Number);
                ExcelBuffer.AddColumn(PurchInvoiceLine."Line Amount" + CGSTAmtINV + SGSTAmtINV + IGSTAmtINV, FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Number);
                ExcelBuffer.AddColumn('', FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchInvocieHeader."User ID", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);

            until PurchInvoiceLine.Next() = 0;
     
        PurchCrMemoLine.Reset();
        PurchCrMemoLine.SetRange("Buy-from Vendor No.", Vendor."No.");
        PurchCrMemoLine.SetRange("Posting Date", FromDate, ToDate);
        if PurchCrMemoLine.FindFirst() then
            repeat
                Clear(GRNDocNo);
                if PurchCrMemoHeader.Get(PurchCrMemoLine."Document No.") then;
                // PurchCrMemoLine.FilterPstdDocLineValueEntries(ValueEntry);
                // PurchCrMemoLine.GetPurchRcptLines(PurcReciptLine);
                // PurcReciptLine.SetRange("Order No.", PurchCrMemoLine."Order No.");
                // PurcReciptLine.SetRange("Order Line No.", PurchCrMemoLine."Order Line No.");
                // if PurcReciptLine.FindFirst() then
                //     repeat
                //         GRNDocNo += PurcReciptLine."Document No." + ', ';
                //     until PurcReciptLine.Next() = 0;
                if GRNDocNo <> '' then
                    GRNDocNo := CopyStr(GRNDocNo, 1, StrLen(GRNDocNo) - 2);
                ExcelBuffer.NewRow();
                ExcelBuffer.AddColumn(PurchCrMemoLine."Location Code", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn('Credit Note', FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchCrMemoLine."Order No.", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(GRNDocNo, FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchCrMemoLine."Document No.", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchCrMemoHeader."Document Date", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Date);
                ExcelBuffer.AddColumn('', FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchCrMemoLine."Buy-from Vendor No.", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchCrMemoHeader."Buy-from Vendor Name", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(Vendor."GST Registration No.", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchCrMemoHeader."Vendor Cr. Memo No.", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchCrMemoHeader."Document Date", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchCrMemoLine."Bin Code", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchCrMemoLine."No.", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchCrMemoLine.Description, FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchCrMemoLine.Quantity, FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Number);
                ExcelBuffer.AddColumn(PurchCrMemoLine."Direct Unit Cost", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Number);
                ExcelBuffer.AddColumn(PurchCrMemoLine."Line Amount", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Number);
                ExcelBuffer.AddColumn(PurchCrMemoLine."GST Group Code", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchCrMemoLine."HSN/SAC Code", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);

                AddGSTDetailsForCrNote(PurchCrMemoLine);

                ExcelBuffer.AddColumn(CGSTAmtCr, FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Number);
                ExcelBuffer.AddColumn(SGSTAmtCr, FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Number);
                ExcelBuffer.AddColumn(IGSTAmtCr, FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Number);
                ExcelBuffer.AddColumn(PurchCrMemoLine."Line Amount" + CGSTAmtCr + SGSTAmtCr + IGSTAmtCr, FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Number);
                ExcelBuffer.AddColumn('', FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(PurchCrMemoHeader."User ID", FALSE, '', false, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);

            until PurchCrMemoLine.Next() = 0;
    end;

    local procedure MakeExcelHeader()
    var
        myInt: Integer;
    begin
        ExcelBuffer.AddColumn('Location Code', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Entry Type', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        //    ExcelBuffer.AddColumn('Document No.', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Purchase Order No.', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Purchase Order Date', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Purchase Invocie/CN No.', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Purchase Invocie/CN Date', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('MRN No.', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Vendor No.', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Vendor Name', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Vendor GST Registration No', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Vendor Invoice No', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Vendor Invoice Date', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Bin Code', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Item No.', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Description', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Quantity', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Direct Unit Cost Excl. VAT', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Line Amount Excl. VAT', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('GST Group Code', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('HSN/SAC Code', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('CGST', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('SGST', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('IGST', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Net Total', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('External Document No', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('User ID', FALSE, '', true, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
    end;

    local procedure AddGSTDetailsForInvoice(PurcInvLine: Record "Purch. Inv. Line")
    var
        DetailedGstLedgerEntry: Record "Detailed GST Ledger Entry";
    begin
        Clear(IGSTAmtINV);
        Clear(CGSTAmtINV);
        Clear(SGSTAmtINV);
        DetailedGstLedgerEntry.SetRange("Entry Type", DetailedGstLedgerEntry."Entry Type"::"Initial Entry");
        DetailedGstLedgerEntry.SetRange("Document No.", PurcInvLine."Document No.");
        DetailedGstLedgerEntry.SetRange("Document Line No.", PurcInvLine."Line No.");
        if DetailedGstLedgerEntry.FindFirst() then
            repeat
                case DetailedGstLedgerEntry."GST Component Code" of
                    'IGST':
                        IGSTAmtINV += DetailedGstLedgerEntry."GST Amount";
                    'CGST':
                        CGSTAmtINV += DetailedGstLedgerEntry."GST Amount";
                    'SGST':
                        SGSTAmtINV += DetailedGstLedgerEntry."GST Amount";
                end
            until DetailedGstLedgerEntry.Next() = 0;
    end;

    local procedure AddGSTDetailsForCrNote(PurchCrMemoLine: Record "Purch. Cr. Memo Line")
    var
        DetailedGstLedgerEntry: Record "Detailed GST Ledger Entry";
    begin
        Clear(IGSTAmtCr);
        Clear(CGSTAmtCr);
        Clear(SGSTAmtCr);
        DetailedGstLedgerEntry.SetRange("Entry Type", DetailedGstLedgerEntry."Entry Type"::"Initial Entry");
        DetailedGstLedgerEntry.SetRange("Document No.", PurchCrMemoLine."Document No.");
        DetailedGstLedgerEntry.SetRange("Document Line No.", PurchCrMemoLine."Line No.");
        if DetailedGstLedgerEntry.FindFirst() then
            repeat
                case DetailedGstLedgerEntry."GST Component Code" of
                    'IGST':
                        IGSTAmtCr += DetailedGstLedgerEntry."GST Amount";
                    'CGST':
                        CGSTAmtCr += DetailedGstLedgerEntry."GST Amount";
                    'SGST':
                        SGSTAmtCr += DetailedGstLedgerEntry."GST Amount";
                end
            until DetailedGstLedgerEntry.Next() = 0;
    end;
}