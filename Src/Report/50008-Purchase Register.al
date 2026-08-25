report 50008 "Purchase Register"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;
    dataset
    {
        dataitem("Purchase Header"; "Purchase Header")
        {
            CalcFields = Amount;
            DataItemTableView = where("Document Type" = const(order));
            RequestFilterFields = "No.", "Posting Date";
            trigger OnPreDataItem()
            begin
                Qty := 0;
                firstApproavlDateTime := 0DT;
                secApprovalDateTime := 0DT;
                thirdApprovalDateTime := 0DT;
                firstCOmment := '';
                secondCOmment := '';
                ThirdCOmment := '';
                FirstApproval := '';
                secApproval := '';
                thirdApproval := '';

            end;

            trigger OnAfterGetRecord()
            begin
                if RecPRH.Get("Requisition No.") then;

                StateName := '';
                if RecLoc.Get("Location Code") then begin
                    RecLoc.Reset();
                    RecLoc.SetRange(Code, RecLoc."State Code");
                    if RecLoc.FindFirst() then begin
                        StateName := RecLoc.Name;
                    end;
                end;
                GRND := 0D;
                RecRH.Reset();
                RecRH.SetRange("Order No.", "No.");
                if RecRH.FindFirst() then begin
                    StatusS := 'Submitted';
                    GRND := RecRH."Document Date";
                    RecPRL.Reset();
                    RecPRL.SetRange("Document No.", RecRH."No.");
                    if RecPRL.FindSet() then
                        Qty += RecPRL.Quantity;
                end;

                recPIH.reset();
                recPIH.setrange("Order No.", "No.");
                if recPIH.findfirst() then begin
                    StatusS := 'Posted';

                end;




                if "Posting Date" <> 0D then begin
                    FiscalMonth := Date2DMY("Posting Date", 2);
                    FiscalYear := Date2DWY("Posting Date", 3);
                    if FiscalMonth <= 3 then
                        FiscalYear := FiscalYear - 1
                    else
                        FiscalYear := FiscalYear;
                    Year := 'FY' + ' ' + Format(FiscalYear) + '-' + Format(FiscalYear + 1);

                end;

                RecApprovalEntry.Reset();
                RecApprovalEntry.SetRange("Document Type", "Document Type");
                RecApprovalEntry.SetRange("Document No.", "No.");
                if RecApprovalEntry.FindFirst() then begin
                    if RecApprovalEntry."Sequence No." = 1 then begin
                        FirstApproval := RecApprovalEntry."Approver ID";
                        firstApproavlDateTime := RecApprovalEntry."Date-Time Sent for Approval";
                        RecApprovalCommentLine.Reset();
                        RecApprovalCommentLine.SetRange("User ID", FirstApproval);
                        if RecApprovalCommentLine.FindFirst() then
                            firstCOmment := RecApprovalCommentLine.Comment;
                    end else if RecApprovalEntry."Sequence No." = 2 then begin
                        secApproval := RecApprovalEntry."Approver ID";
                        secApprovalDateTime := RecApprovalEntry."Date-Time Sent for Approval";
                        RecApprovalCommentLine.Reset();
                        RecApprovalCommentLine.SetRange("User ID", secApproval);
                        if RecApprovalCommentLine.FindFirst() then
                            SecondCOmment := RecApprovalCommentLine.Comment;
                    end else if RecApprovalEntry."Sequence No." = 3 then begin
                        thirdApproval := RecApprovalEntry."Approver ID";
                        thirdApprovalDateTime := RecApprovalEntry."Date-Time Sent for Approval";
                        RecApprovalCommentLine.Reset();
                        RecApprovalCommentLine.SetRange("User ID", thirdApproval);
                        if RecApprovalCommentLine.FindFirst() then
                            SecondCOmment := RecApprovalCommentLine.Comment;

                    end;

                end;
                IGSTTotal := 0;
                CGSTTotal := 0;
                SGSTTotal := 0;
                SGSTRate := 0;
                CGSTRate := 0;
                IGSTRate := 0;

                RecPL.Reset();
                RecPL.SetRange("Document No.", "No.");
                if RecPL.FindFirst() then begin
                    IGSTTotal := 0;
                    CGSTTotal := 0;
                    SGSTTotal := 0;

                    if GSTSetup.Get() then;
                    TaxTransactionValue.Reset();
                    TaxTransactionValue.SetRange("Tax Record ID", RecPL.RecordId);
                    TaxTransactionValue.SetRange("Tax Type", GSTSetup."GST Tax Type");
                    TaxTransactionValue.SetRange("Value Type", TaxTransactionValue."Value Type"::COMPONENT);
                    TaxTransactionValue.SetRange("Line No. Filter", RecPL."Line No.");
                    TaxTransactionValue.SetFilter(Percent, '<>%1', 0);

                    if TaxTransactionValue.FindSet() then
                        repeat
                            case TaxTransactionValue."Value ID" of
                                6:
                                    begin
                                        SGSTTotal := Round(TaxTransactionValue.Amount, 0.01);
                                        SGSTRate := TaxTransactionValue.Percent;
                                    end;
                                2:
                                    begin
                                        CGSTTotal := Round(TaxTransactionValue.Amount, 0.01);
                                        CGSTRate := TaxTransactionValue.Percent;
                                    end;
                                3:
                                    begin
                                        IGSTTotal := Round(TaxTransactionValue.Amount, 0.01);
                                        IGSTRate := TaxTransactionValue.Percent;
                                    end;
                            end;
                        until TaxTransactionValue.Next() = 0;
                    TotalAmount := RecPL."Line Amount" + CGSTTotal + SGSTTotal + IGSTTotal;

                end;
                Clear(TDSAmt);
                RecPL.Reset();
                RecPL.SetRange("Document No.", "No.");
                if RecPL.FindFirst() then
                    repeat
                        GetTDSAmount(RecPL.RecordId)
                    until RecPL.Next() = 0;

                MakeexcelBody();
            end;
        }
    }





    var
        myInt: Integer;
        GSTSetup: Record "GST Setup";
        RecLoc: Record Location;
        RecState: Record State;
        FiscalMonth: Integer;
        FiscalYear: Integer;

        StateName: Text;
        Year: Text;

        Qty: Decimal;
        ComponentName: Text;
        TaxTransactionValue: Record "Tax Transaction Value";
        SGSTTotal: Decimal;
        RecPL: Record "Purchase Line";
        CGSTTotal: Decimal;
        IGSTTotal: Decimal;
        CGSTRate: Decimal;
        IGSTRate: Decimal;
        SGSTRate: Decimal;
        TotalAmount: Decimal;
        RecCompanyInfo: Record "Company Information";
        RecPRH: Record "Purchase Requisition Header";
        RecRH: Record "Purch. Rcpt. Header";
        GRND: date;
        RecPRL: Record "purch. Rcpt. Line";
        UserSetup: Record User;
        RecApprovalEntry: Record "Approval Entry";
        TempExcelBuffer: Record "Excel Buffer" temporary;
        ReportName: Label 'Purchase Register';
        StatusS: Text;
        RecPIH: Record "Purch. Inv. Header";
        FirstApproval: Code[50];

        secApproval: Code[50];
        thirdApproval: Code[50];
        firstCOmment: Text;
        secondCOmment: Text;
        ThirdCOmment: Text;
        firstApproavlDateTime: DateTime;
        secApprovalDateTime: DateTime;
        thirdApprovalDateTime: DateTime;

        RecApprovalCommentLine: Record "Approval Comment Line";
        TDSAmt: Decimal;

    local procedure GetTDSAmount(RecID: RecordId): Decimal
    var
        GSTSetup: Record "GST Setup";
        TaxInfomation: Record "Tax Transaction Value";
        TaxTypeObjHelper: Codeunit "Tax Type Object Helper";
        sgst: Decimal;
        cgst: Decimal;
        igst: Decimal;
        ComponentAmt: Decimal;
    begin

        GSTSetup.Get();
        TaxInfomation.Reset();
        TaxInfomation.SetFilter("Tax Record ID", '%1', RecID);
        TaxInfomation.SetFilter("Value Type", '%1', TaxInfomation."Value Type"::COMPONENT);
        TaxInfomation.SetRange("Visible on Interface", true);
        if TaxInfomation.FindFirst() then
            repeat
                ComponentAmt := TaxTypeObjHelper.GetComponentAmountFrmTransValue(TaxInfomation);
                if TaxInfomation.GetAttributeColumName = 'TDS' then
                    TDSAmt += Abs(Round(ComponentAmt, 1, '='));
            until TaxInfomation.Next() = 0;

    end;


    local procedure MakeHeader()
    var
        myInt: Integer;
    begin
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn(CompanyName, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn(RecCompanyInfo.Address + ' ' + RecCompanyInfo."Address 2" + ' ' + RecCompanyInfo.city + ' ' + RecCompanyInfo."post Code", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);
        TempExcelBuffer.NewRow();
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn(ReportName, false, '', true, false, false, '40', TempExcelBuffer."cell type"::Text);
        TempExcelBuffer.NewRow;
        TempExcelBuffer.NewRow();

        TempExcelBuffer.AddColumn('Company Name', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//1
        TempExcelBuffer.AddColumn('Financial Year', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//2
        TempExcelBuffer.AddColumn('Department', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//3
        TempExcelBuffer.AddColumn('Purchase Group', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//4
        TempExcelBuffer.AddColumn('Purchase Sub Group', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//5
        TempExcelBuffer.AddColumn('Location', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//6
        // TempExcelBuffer.AddColumn('State', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//6.1
        TempExcelBuffer.AddColumn('Month Code', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//7
        TempExcelBuffer.AddColumn('Vendor Code', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//8
        TempExcelBuffer.AddColumn('Vendor Name', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//9
        TempExcelBuffer.AddColumn('Vendor Address', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//10
        TempExcelBuffer.AddColumn('Vendor GSTNo', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//11
        TempExcelBuffer.AddColumn('PO ID', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//12
        TempExcelBuffer.AddColumn('PO Date', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//13
        TempExcelBuffer.AddColumn('Quotation No', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//14
        TempExcelBuffer.AddColumn('Quotation Date', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//15
        TempExcelBuffer.AddColumn('Requisition No', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//16
        TempExcelBuffer.AddColumn('Requisition Date', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//17
        TempExcelBuffer.AddColumn('PO Qty', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//18
        TempExcelBuffer.AddColumn('PO Amount', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//19
        TempExcelBuffer.AddColumn('Category', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//20
        TempExcelBuffer.AddColumn('Item Name', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//21
        TempExcelBuffer.AddColumn('Description', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//22
        TempExcelBuffer.AddColumn('UOM', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//23  
        TempExcelBuffer.AddColumn('Qty', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//24
        TempExcelBuffer.AddColumn('Rate', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//25
        TempExcelBuffer.AddColumn('Amount', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//26
        TempExcelBuffer.AddColumn('G/SRN Code', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//27
        TempExcelBuffer.AddColumn('G/SRN Date', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//28
        TempExcelBuffer.AddColumn('G/SRN Qty', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//29



        TempExcelBuffer.AddColumn('Bill Date', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//30
        TempExcelBuffer.AddColumn('Invoice No', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//31
        TempExcelBuffer.AddColumn('Accounting Location', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//32
        TempExcelBuffer.AddColumn('Delivery Location', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//33
        TempExcelBuffer.AddColumn('Project Code', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//34   
        TempExcelBuffer.AddColumn('HSN/SAC Code', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//35
        TempExcelBuffer.AddColumn('Account Code', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//36
        TempExcelBuffer.AddColumn('Account Name', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//37

        TempExcelBuffer.AddColumn('Input Credit', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//38
        TempExcelBuffer.AddColumn('Charges Type', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//39
        TempExcelBuffer.AddColumn('Bill Qty', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//40
        TempExcelBuffer.AddColumn('Bill Rate', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//41
        TempExcelBuffer.AddColumn('Bill Amount', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//42
        TempExcelBuffer.AddColumn('IGST Rate', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//43
        TempExcelBuffer.AddColumn('IGST Amount', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//44
        TempExcelBuffer.AddColumn('CGST Rate', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//45
        TempExcelBuffer.AddColumn('CGST Amount', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//46
        TempExcelBuffer.AddColumn('SGST Rate', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//47
        TempExcelBuffer.AddColumn('SGST Amount', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//48
        TempExcelBuffer.AddColumn('Total Amount', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//49
        TempExcelBuffer.AddColumn('TDS Payble', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//49
        TempExcelBuffer.AddColumn('Net Payble', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//49
        TempExcelBuffer.AddColumn('First Approval', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//50
        TempExcelBuffer.AddColumn('First Approval On', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//51
        TempExcelBuffer.AddColumn('First Appval Remarks', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//52
        TempExcelBuffer.AddColumn('SecondApproval', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//53
        TempExcelBuffer.AddColumn('Second Approval On', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//54
        TempExcelBuffer.AddColumn('Second Approval Remarks', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//55
        TempExcelBuffer.AddColumn('Third Approval', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//56
        TempExcelBuffer.AddColumn('Third Approval On', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//57
        TempExcelBuffer.AddColumn('Third Approval Remarks', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//58
        TempExcelBuffer.AddColumn('Revert Remarks', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//59

        TempExcelBuffer.AddColumn('Status', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//60
        TempExcelBuffer.AddColumn('GRN Posting Date ', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//61
        TempExcelBuffer.AddColumn('Achievment Days', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//62
        TempExcelBuffer.AddColumn('Tracker ID', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//63
        TempExcelBuffer.AddColumn('Submited by', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//64
        TempExcelBuffer.AddColumn('Invoice submited date', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//65
        TempExcelBuffer.AddColumn('Invoice accepted date', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//66
        TempExcelBuffer.AddColumn('Accpeted by Account', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//67  
        TempExcelBuffer.AddColumn('Payment Status', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//68
    end;

    local procedure MakeexcelBody()
    begin
        TempExcelBuffer.NewRow;

        TempExcelBuffer.AddColumn(RecCompanyInfo.Name + ' ' + RecCompanyInfo."Name 2", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//1
        TempExcelBuffer.AddColumn(Year, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//2
        TempExcelBuffer.AddColumn("Purchase Header"."Department Code", false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//3
        TempExcelBuffer.AddColumn("Purchase Header"."Purchase Group", false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//4
        TempExcelBuffer.AddColumn("Purchase Header"."Purchase Group", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//5
        TempExcelBuffer.AddColumn("Purchase Header"."Location Code", false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//6
        // TempExcelBuffer.AddColumn(StateName, false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//6
        TempExcelBuffer.AddColumn("Purchase Header"."Shortcut Dimension 2 Code", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//7
        TempExcelBuffer.AddColumn("Purchase Header"."Buy-from Vendor No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//8
        TempExcelBuffer.AddColumn("Purchase Header"."Buy-from Vendor Name", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//9
        TempExcelBuffer.AddColumn("Purchase Header"."Buy-from Address" + ' ' + "Purchase Header"."Buy-from Address 2" + ' ' + "Purchase Header"."Buy-from City" + ' ' + "Purchase Header"."Buy-from Post Code", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//10
        TempExcelBuffer.AddColumn("Purchase Header"."Vendor GST Reg. No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//11
        TempExcelBuffer.AddColumn("Purchase Header"."No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//12
        TempExcelBuffer.AddColumn("Purchase Header"."Order Date", false, '', false, false, false, '', TempExcelBuffer."cell type"::date);//13
        TempExcelBuffer.AddColumn("Purchase Header"."Quote No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//14
        TempExcelBuffer.AddColumn("Purchase Header"."Document Date", false, '', false, false, false, '', TempExcelBuffer."cell type"::Date);//15
        TempExcelBuffer.AddColumn("Purchase Header"."Requisition No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//16
        TempExcelBuffer.AddColumn(RecPRH."Document Date", false, '', false, false, false, '', TempExcelBuffer."cell type"::date);//17
        TempExcelBuffer.AddColumn(RecPL.Quantity, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//18
        TempExcelBuffer.AddColumn("Purchase Header".amount, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//19
        TempExcelBuffer.AddColumn(RecPL."Item Category Code", false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//20

        TempExcelBuffer.AddColumn(RecPL.Description, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//21
        TempExcelBuffer.AddColumn(RecPL."Description 2", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//22
        TempExcelBuffer.AddColumn(RecPL."Unit of Measure", false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//23
        TempExcelBuffer.AddColumn(RecPL.Quantity, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//24
        TempExcelBuffer.AddColumn(RecPL."Unit Cost", false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//25
        TempExcelBuffer.AddColumn(RecPL."Line Amount", false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//26
        TempExcelBuffer.AddColumn(RecRH."No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//27
        TempExcelBuffer.AddColumn(RecRH."Document Date", false, '', false, false, false, '', TempExcelBuffer."cell type"::Date);//28
        TempExcelBuffer.AddColumn(Qty, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//29
        TempExcelBuffer.AddColumn("Purchase Header"."Document Date", false, '', false, false, false, '', TempExcelBuffer."cell type"::Date);//30

        TempExcelBuffer.AddColumn("Purchase Header"."Vendor Invoice No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//31
        TempExcelBuffer.AddColumn("Purchase Header"."Location Code", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//32
        TempExcelBuffer.AddColumn("Purchase Header"."Bill to-Location(POS)", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//33
        TempExcelBuffer.AddColumn("Purchase Header"."Shortcut Dimension 1 Code", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//34
        TempExcelBuffer.AddColumn(RecPL."HSN/SAC Code", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//35
        TempExcelBuffer.AddColumn(RecPL."No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//36
        TempExcelBuffer.AddColumn(RecPL.Description, false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//37


        TempExcelBuffer.AddColumn(RecPL."GST Credit", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//38
        TempExcelBuffer.AddColumn('', false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//39
        TempExcelBuffer.AddColumn(RecPL.Quantity, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//40
        TempExcelBuffer.AddColumn(RecPL."Unit Cost", false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//41
        TempExcelBuffer.AddColumn(RecPL."Line Amount", false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//42
        TempExcelBuffer.AddColumn(IGSTRate, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//43
        TempExcelBuffer.AddColumn(IGSTTotal, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//44
        TempExcelBuffer.AddColumn(CGSTRate, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//45
        TempExcelBuffer.AddColumn(CGSTTotal, false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//46
        TempExcelBuffer.AddColumn(SGSTRate, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//47
        TempExcelBuffer.AddColumn(SGSTTotal, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//48
        TempExcelBuffer.AddColumn(TotalAmount, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//49
        TempExcelBuffer.AddColumn(TDSAmt, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//49
        TempExcelBuffer.AddColumn(TotalAmount - TDSAmt, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//49


        TempExcelBuffer.AddColumn(FirstApproval, false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//50
        TempExcelBuffer.AddColumn(firstApproavlDateTime, false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//51
        TempExcelBuffer.AddColumn(firstCOmment, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//52
        TempExcelBuffer.AddColumn(secApproval, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//53
        TempExcelBuffer.AddColumn(secApprovalDateTime, false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//54
        TempExcelBuffer.AddColumn(secondCOmment, false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//55
        TempExcelBuffer.AddColumn(thirdApproval, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);// 56
        TempExcelBuffer.AddColumn(thirdApprovalDateTime, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);// 57
        TempExcelBuffer.AddColumn(ThirdCOmment, false, '', false, false, false, '', TempExcelBuffer."cell type"::text);// 58
        TempExcelBuffer.AddColumn('', false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//59



        TempExcelBuffer.AddColumn(StatusS, false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//60
        TempExcelBuffer.AddColumn("Purchase Header"."Invoice Posting Date", false, '', false, false, false, '', TempExcelBuffer."cell type"::Date);//61

        //TempExcelBuffer.AddColumn("Purchase Header"."Invoice Posting Date" - "Purchase Header"."posting Date", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//62
        TempExcelBuffer.AddColumn(GRND, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//62

        TempExcelBuffer.AddColumn("Purchase Header"."Tracking No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//63
        TempExcelBuffer.AddColumn("Purchase Header"."Bill Submitted By", false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//64
        TempExcelBuffer.AddColumn("Purchase Header"."Bill Submission Date", false, '', false, false, false, '', TempExcelBuffer."cell type"::Date);//65
        TempExcelBuffer.AddColumn("Purchase Header"."Bill Receiving Date", false, '', false, false, false, '', TempExcelBuffer."cell type"::date);// 66
        TempExcelBuffer.AddColumn("Purchase Header"."Bill Received By", false, '', false, false, false, '', TempExcelBuffer."cell type"::date);// 67
        TempExcelBuffer.AddColumn("Purchase Header"."Payment Status", false, '', false, false, false, '', TempExcelBuffer."cell type"::text);// 68
        // TempExcelBuffer.AddColumn("Purchase Header"."Payment Status", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//69





    end;




    trigger OnPreReport()
    begin
        RecCompanyInfo.get;
        TempExcelBuffer.Reset();
        TempExcelBuffer.DELETEALL();

        MakeHeader();
    end;

    trigger OnPostReport()
    begin
        CreateExcelBook();
    end;

    Local procedure CreateExcelBook();
    begin
        TempExcelBuffer.CreateNewBook('Purchase Register Report');
        TempExcelBuffer.WriteSheet('Purchase Register', CompanyName, UserId);
        TempExcelBuffer.CloseBook();
        TempExcelBuffer.SetFriendlyFilename('Purchase Register');
        TempExcelBuffer.OpenExcel();
    end;



}