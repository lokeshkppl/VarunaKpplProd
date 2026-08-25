report 50007 "Vil GSTR1 (Invoice)"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;

    dataset
    {
        dataitem("Sales Invoice Header"; "Sales Invoice Header")
        {
            CalcFields = Amount;
            RequestFilterFields = "No.", "Posting Date";


            dataitem("Sales Invoice Line"; "Sales Invoice Line")
            {
                DataItemLink = "Document No." = field("No.");


                trigger OnAfterGetRecord()
                begin

                    PlaceofSupply := '';
                    if "Sales Invoice Line"."GST Place of Supply" = "Sales Invoice Line"."GST Place of Supply"::"Ship-to Address" then begin
                        RecState.Reset();
                        RecState.SetRange(code, "Sales Invoice Header"."GST Ship-to State Code");
                        if RecState.FindFirst() then begin
                            PlaceofSupply := RecState.Description;
                        end
                    end else begin
                        if "Sales Invoice Line"."GST Place of Supply" = "Sales Invoice Line"."GST Place of Supply"::"Bill-to Address" then begin
                            RecState.Reset();
                            RecState.SetRange(code, "Sales Invoice Header"."GST Bill-to State Code");
                            if RecState.FindFirst() then begin
                                PlaceofSupply := RecState.Description;
                            end
                        end;
                    end;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                HSN := '';
                LineAmount := 0;



                RecSIL.Reset();
                RecSIL.SetRange("Document No.", "No.");
                if RecSIL.FindFirst() then begin
                    LineAmount := RecSIL."Line Amount";
                    HSN := RecSIL."HSN/SAC Code";
                    DCription := RecSIL.Description;

                    if RecSIL.Type = RecSIL.Type::"G/L Account" then
                        G_S := 'S'
                    else
                        G_S := 'G';

                    CGSTAmt := 0;
                    CGSTRate := 0;
                    SGSTAmt := 0;
                    SGSTRate := 0;
                    IGSTAmt := 0;
                    CGSTLedgerName := '';
                    SGSTLedgerName := '';
                    IGSTLedgerName := '';
                    CGSTLedgerCode := '';
                    SGSTLedgerCode := '';
                    IGSTLedgerCode := '';
                    IGSTRate := 0;
                    POS := '';

                    PlaceofSupply := '';
                    if RecSIL."GST Place of Supply" = RecSIL."GST Place of Supply"::"Ship-to Address" then begin
                        RecState.Reset();
                        RecState.SetRange(code, "Sales Invoice Header"."GST Ship-to State Code");
                        if RecState.FindFirst() then begin
                            PlaceofSupply := RecState.Description;
                        end
                    end else begin
                        if RecSIL."GST Place of Supply" = RecSIL."GST Place of Supply"::"Bill-to Address" then begin
                            RecState.Reset();
                            RecState.SetRange(code, "Sales Invoice Header"."GST Bill-to State Code");
                            if RecState.FindFirst() then begin
                                PlaceofSupply := RecState.Description;
                            end
                        end;
                    end;

                    DetailedGSTLE.RESET;
                    DetailedGSTLE.SETRANGE(DetailedGSTLE."Document No.", RecSIL."Document No.");
                    DetailedGSTLE.SETRANGE(DetailedGSTLE."Document Line No.", RecSIL."Line No.");
                    IF DetailedGSTLE.FINDSET THEN
                        REPEAT
                            POS := Format(DetailedGSTLE."GST Place of Supply");
                            ReverseCharhe := DetailedGSTLE."Reverse Charge";
                            IsShowRecord := true;
                            IF DetailedGSTLE."GST Component Code" = 'CGST' THEN BEGIN
                                CGSTRate := DetailedGSTLE."GST %";
                                CGSTAmt := ABS(DetailedGSTLE."GST Amount");
                                CGSTLedgerCode := DetailedGSTLE."G/L Account No.";
                                if GLAccount.Get(CGSTLedgerCode) then
                                    CGSTLedgerName := GLAccount.Name;
                            END ELSE
                                IF DetailedGSTLE."GST Component Code" = 'SGST' THEN BEGIN
                                    SGSTRate := DetailedGSTLE."GST %";
                                    SGSTAmt := ABS(DetailedGSTLE."GST Amount");
                                    SGSTLedgerCode := DetailedGSTLE."G/L Account No.";
                                    if GLAccount.Get(SGSTLedgerCode) then
                                        SGSTLedgerName := glaccount.Name

                                END ELSE
                                    IF DetailedGSTLE."GST Component Code" = 'IGST' THEN BEGIN
                                        IGSTRate := DetailedGSTLE."GST %";
                                        IGSTAmt := ABS(DetailedGSTLE."GST Amount");
                                        IGSTLedgerCode := DetailedGSTLE."G/L Account No.";
                                        if GLAccount.Get(IGSTLedgerCode) then
                                            IGSTLedgerName := glaccount.Name
                                    END;
                        UNTIL DetailedGSTLE.NEXT = 0
                    else
                        IsShowRecord := false;
                end;

                if RecLocation.Get("Location Code") then begin
                    if RecState.Get(RecLocation."State Code") then;
                end;



                // PlaceofSupply := '';
                // if "GST Bill-to State Code" = '' then begin
                //     RecState.Reset();
                //     RecState.SetRange(code, "GST Ship-to State Code");
                //     if RecState.FindFirst() then begin
                //         PlaceofSupply := RecState.Description;
                //     end
                // end else begin
                //     RecState.Reset();
                //     RecState.SetRange(code, "GST Bill-to State Code");
                //     if RecState.FindFirst() then begin
                //         PlaceofSupply := RecState.Description;
                //     end
                // end;



                if RecCustomer.Get("Sell-to Customer No.") then;
                if Cancelled then
                    Bill_Status := 'Cancelled'
                else
                    Bill_Status := 'Non-Cancelled';

                PosCreditMemo.Reset();
                PosCreditMemo.SetRange("Applies-to Doc. No.", "No.");
                if PosCreditMemo.FindFirst() then;


                // if Stg_Vil_Bill_Det.get("No.") then begin
                //     if Stg_Vil_Bill_Det."reverse Type" then
                //         Tax_Type := 'Reverse'
                //     else
                //         Tax_Type := 'Forward';
                // end;/////-------Alka -------------

                if "Customer GST Reg. No." <> '' then
                    CusGSTStatus := 'Currect'
                else
                    CusGSTStatus := '';
                if IsShowRecord then
                    MakeexcelBody();

            end;
        }
    }


    var
        myInt: Integer;
        RecLocation: Record Location;
        IsShowRecord: Boolean;
        RecState: Record State;
        RecCustomer: Record Customer;
        DetailedGSTLE: Record "Detailed GST Ledger Entry";
        CGSTRate: Decimal;
        CGSTAmt: Decimal;
        CGSTLedgerCode: Code[20];
        SGSTLedgerCode: Code[20];
        IGSTLedgerCode: Code[20];
        POS: Text;
        CGSTLedgerName: Text;
        PlaceofSupply: Text;
        G_S: Text;
        DCription: Text;
        ReverseCharhe: Boolean;
        GLAccount: Record "G/L Account";
        SGSTLedgerName: Text;
        IGSTLedgerName: Text;
        SGSTRate: Decimal;
        SGSTAmt: Decimal;
        IGSTRate: Decimal;
        IGSTAmt: Decimal;
        RecSIL: Record "Sales Invoice Line";
        Bill_Status: Text;
        HSN: code[20];
        PosCreditMemo: Record "Sales Cr.Memo Header";
        //Stg_Vil_Bill_Det: Record 50101;
        CusGSTStatus: Text;
        Tax_Type: Text;
        TempExcelBuffer: Record "Excel Buffer" temporary;
        Compinfo: Record "Company Information";
        LineAmount: Decimal;
        ReportName: Label 'Vil GSTR1 (Invoice)';

    local procedure MakeHeader()
    var
        myInt: Integer;
    begin
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn(CompanyName, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn(Compinfo.Address + ' ' + Compinfo."Address 2" + ' ' + Compinfo.city + ' ' + Compinfo."post Code", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);
        TempExcelBuffer.NewRow();
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn(ReportName, false, '', true, false, false, '40', TempExcelBuffer."cell type"::Text);
        TempExcelBuffer.NewRow;
        TempExcelBuffer.NewRow();



        TempExcelBuffer.AddColumn('Billing State', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//1
        TempExcelBuffer.AddColumn('Bill No.', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//2
        TempExcelBuffer.AddColumn('Bill Date', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//3

        TempExcelBuffer.AddColumn('Document Type', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//3.1
        TempExcelBuffer.AddColumn('Place of Supply', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//3.2
        TempExcelBuffer.AddColumn('Service / Goods', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//3.3
        TempExcelBuffer.AddColumn('Description', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//3.4
        TempExcelBuffer.AddColumn('Is Reverse Charge Applicable', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//3.5
        TempExcelBuffer.AddColumn('Is this a Bill of Supply', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//3.6
        TempExcelBuffer.AddColumn('Is this a Nil Rated/Exempt/NonGST item', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//3.7
        TempExcelBuffer.AddColumn('Type of Export', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//3.8


        TempExcelBuffer.AddColumn('GST Customer Type', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//3.9

        TempExcelBuffer.AddColumn('Ref. Invoiceno', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//4
        TempExcelBuffer.AddColumn('Ref. Invoice Date', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//5
        TempExcelBuffer.AddColumn('Our GSTNo', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//6
        TempExcelBuffer.AddColumn('SAC/HSN Code', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//7
        TempExcelBuffer.AddColumn('Bill Type', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//8
        TempExcelBuffer.AddColumn('Bill Status', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//9
        TempExcelBuffer.AddColumn('Bill Finalized', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//10
        TempExcelBuffer.AddColumn('Bill Cancelled', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//11
        TempExcelBuffer.AddColumn('Bill Category', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//12
        TempExcelBuffer.AddColumn('Tax Type', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//13
        TempExcelBuffer.AddColumn('Customer', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//14
        TempExcelBuffer.AddColumn('Customer Type', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//15
        TempExcelBuffer.AddColumn('state', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//16
        TempExcelBuffer.AddColumn('GSTNo', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//17
        TempExcelBuffer.AddColumn('Customer  GST NO Status', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//18
        // TempExcelBuffer.AddColumn('Freight', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//19
        // TempExcelBuffer.AddColumn('Others', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//20
        TempExcelBuffer.AddColumn('Taxable Amount', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//21
        // TempExcelBuffer.AddColumn('Late Penalty', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//22
        // TempExcelBuffer.AddColumn('Non Taxable  Amount', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//23  
        TempExcelBuffer.AddColumn('SGSTRate', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//24
        TempExcelBuffer.AddColumn('SGST', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//25
        TempExcelBuffer.AddColumn('CGSTRate', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//26
        TempExcelBuffer.AddColumn('CGST', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//27
        TempExcelBuffer.AddColumn('IGSTRate', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//28
        TempExcelBuffer.AddColumn('IGST', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//29
        TempExcelBuffer.AddColumn('Bill Amount', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//30
        TempExcelBuffer.AddColumn('Income Ledger', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//31
        TempExcelBuffer.AddColumn('Customer Ledger', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//32
        TempExcelBuffer.AddColumn('SGSTLedger', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//33
        TempExcelBuffer.AddColumn('CGSTLedger', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//34   
        TempExcelBuffer.AddColumn('IGSTLedger', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//35
        TempExcelBuffer.AddColumn('Voucherno', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//36
        TempExcelBuffer.AddColumn('Reason Debit Note/Credit Note', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//37
        TempExcelBuffer.AddColumn('Income Ledger Code', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//38
        TempExcelBuffer.AddColumn('Supply Of GST', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//39
        // TempExcelBuffer.AddColumn('Entry Tax', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//40
        // TempExcelBuffer.AddColumn('Toll Tax', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//41
        // TempExcelBuffer.AddColumn('Green Tax', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//42
        // TempExcelBuffer.AddColumn('Discount', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//43
        TempExcelBuffer.AddColumn('IRN', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//44



    end;

    local procedure MakeexcelBody()
    begin
        TempExcelBuffer.NewRow;

        TempExcelBuffer.AddColumn(RecState.Description, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//1
        TempExcelBuffer.AddColumn("Sales Invoice Header"."No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//2
        TempExcelBuffer.AddColumn("Sales Invoice Header"."Posting Date", false, '', false, false, false, '', TempExcelBuffer."cell type"::Date);//3
        TempExcelBuffer.AddColumn('Invoice', false, '', false, false, false, '', TempExcelBuffer."cell type"::Date);//3.1
                                                                                                                    // if "Sales Invoice Header"."GST Ship-to State Code" = '' then
        TempExcelBuffer.AddColumn(PlaceofSupply, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text)//3.2
        // else
        //     TempExcelBuffer.AddColumn("Sales Invoice Header"."GST Ship-to State Code", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//3.2
;
        TempExcelBuffer.AddColumn(G_S, false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//3.3
        TempExcelBuffer.AddColumn(DCription, false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//3.4
        TempExcelBuffer.AddColumn(ReverseCharhe, false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//3.5
        TempExcelBuffer.AddColumn('', false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//3.6
        TempExcelBuffer.AddColumn('', false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//3.7
        TempExcelBuffer.AddColumn('', false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//3.8

        TempExcelBuffer.AddColumn("Sales Invoice Header"."gst customer Type", false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//3.9

        TempExcelBuffer.AddColumn(PosCreditMemo."Reference Invoice No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//4
        TempExcelBuffer.AddColumn(PosCreditMemo."Posting Date", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//5
        TempExcelBuffer.AddColumn(RecLocation."GST Registration No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//6
        TempExcelBuffer.AddColumn(RecSIL."HSN/SAC Code", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//7
        TempExcelBuffer.AddColumn('', false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//8
        TempExcelBuffer.AddColumn(Bill_Status, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//9
        TempExcelBuffer.AddColumn(PosCreditMemo.Cancelled, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//10
        TempExcelBuffer.AddColumn(PosCreditMemo.Cancelled, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//11
        TempExcelBuffer.AddColumn("Sales Invoice Header"."Nature of Supply", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//12
        TempExcelBuffer.AddColumn(Tax_Type, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//13
        TempExcelBuffer.AddColumn("Sales Invoice Header"."Sell-to Customer Name" + ' ' + "Sales Invoice Header"."Sell-to Customer Name 2", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//14
        TempExcelBuffer.AddColumn(RecCustomer."Customer Type", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//15

        if "Sales Invoice Header"."GST Ship-to State Code" = '' then
            TempExcelBuffer.AddColumn("Sales Invoice Header"."GST Bill-to State Code", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text)//16
        else
            TempExcelBuffer.AddColumn("Sales Invoice Header"."GST Ship-to State Code", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//16


        if "Sales Invoice Header"."Ship-to GST Reg. No." = '' then
            TempExcelBuffer.AddColumn("Sales Invoice Header"."Customer GST Reg. No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text)//17
        else
            TempExcelBuffer.AddColumn("Sales Invoice Header"."Ship-to GST Reg. No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//17




        TempExcelBuffer.AddColumn(CusGSTStatus, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//18
        // TempExcelBuffer.AddColumn('', false, '', false, false, false, '', TempExcelBuffer."cell type"::Date);//19
        // TempExcelBuffer.AddColumn(RecSIL."Line Amount", false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//20
        TempExcelBuffer.AddColumn(RecSIL."Line Amount", false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//21
        // TempExcelBuffer.AddColumn(0, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//22
        // TempExcelBuffer.AddColumn(RecSIL."Line Amount", false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//23
        TempExcelBuffer.AddColumn(SGSTRate, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//24
        TempExcelBuffer.AddColumn(SGSTAmt, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//25
        TempExcelBuffer.AddColumn(CGSTRate, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//26
        TempExcelBuffer.AddColumn(CGSTAmt, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//27
        TempExcelBuffer.AddColumn(IGSTRate, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//28
        TempExcelBuffer.AddColumn(IGSTAmt, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//29
        TempExcelBuffer.AddColumn("Sales Invoice Header".Amount + CGSTAmt + SGSTAmt + IGSTAmt, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//30

        TempExcelBuffer.AddColumn(0, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//31
        TempExcelBuffer.AddColumn(0, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//32
        TempExcelBuffer.AddColumn(0, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//33
        TempExcelBuffer.AddColumn(0, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//34
        TempExcelBuffer.AddColumn(0, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//35
        TempExcelBuffer.AddColumn("Sales Invoice Header"."External Document No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//36
        TempExcelBuffer.AddColumn(0, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//37
        TempExcelBuffer.AddColumn(0, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//38
        TempExcelBuffer.AddColumn("Sales Invoice Line"."GST Jurisdiction Type", false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//39
        // TempExcelBuffer.AddColumn(0, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//40
        // TempExcelBuffer.AddColumn(0, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//41
        // TempExcelBuffer.AddColumn(0, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//42
        // TempExcelBuffer.AddColumn(0, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//43
        TempExcelBuffer.AddColumn("Sales Invoice Header"."IRN Hash", false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//44






    end;




    trigger OnPreReport()
    begin
        Compinfo.get();
        Compinfo.CalcFields(Picture);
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
        TempExcelBuffer.CreateNewBook('Vil GSTR1 (Invoice)');
        TempExcelBuffer.WriteSheet('Vil GSTR1 (Invoice)', CompanyName, UserId);
        TempExcelBuffer.CloseBook();
        TempExcelBuffer.SetFriendlyFilename('Vil GSTR1 (Invoice)');
        TempExcelBuffer.OpenExcel();
    end;




}