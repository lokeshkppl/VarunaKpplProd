report 50004 "Unregistered Vendor Report"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;
    dataset
    {
        dataitem("Detailed GST Ledger Entry"; "Detailed GST Ledger Entry")
        {
            DataItemTableView = sorting("Posting Date") where("Source Type" = const("Source Type"::Vendor), "GST Vendor Type" = const(Unregistered));
            PrintOnlyIfDetail = true;
            RequestFilterFields = "Posting Date", "Document No.", "Source No.";
            column(CompName; Compinfo.Name) { }
            column(CompPic; Compinfo.Picture) { }
            column(CompAdd; Compinfo.Address + ' ' + Compinfo."Address 2") { }
            column(Location_Code; "Location Code") { }
            column(State; State) { }
            column(Document_No_; "Document No.") { }
            column(Posting_Date; "Posting Date") { }
            column(Source_No_; "Source No.") { }
            column(VendorName; recvendor.Name) { }
            column(Buyer_Seller_Reg__No_; "Buyer/Seller Reg. No.") { }
            column(External_Document_No_; "External Document No.") { }
            column(GST_Base_Amount; "GST Base Amount") { }
            column(GST_Vendor_Type; "GST Vendor Type") { }
            column(HSN_SAC_Code; "HSN/SAC Code") { }
            column(GSTRate; GSTRate) { }
            column(TotalCGST; TotalCGST) { }
            column(TotalIGST; TotalIGST) { }
            column(TotalSGST; TotalSGST) { }
            column(User; User) { }

            trigger OnPreDataItem()
            begin

            end;

            trigger OnAfterGetRecord()
            begin
                GSTRate := 0;
                Clear(TotalCGST);
                Clear(TotalIGST);
                Clear(TotalSGST);
                Clear(State);
                Clear(StateCode);
                Clear(User);

                if recvendor.get("Source No.") then;
                if RecLocation.get("Location Code") then begin
                    StateCode := RecLocation."State Code";

                    RecState.Reset();
                    RecState.SetRange("Code", StateCode);
                    if RecState.FindFirst() then begin
                        State := RecState.Description + ' ' + RecState."State Code (GST Reg. No.)";
                    end;
                end;

                GSTLedger.Reset();
                GSTLedger.SetRange("Document No.", "Detailed GST Ledger Entry"."Document No.");
                if GSTLedger.Findfirst() then begin

                    User := GSTLedger."User ID";

                end;



                DetailedGSTLE.Reset();
                DetailedGSTLE.SetRange("Document No.", "Detailed GST Ledger Entry"."Document No.");
                if DetailedGSTLE.FindSet then
                    repeat
                        if DetailedGSTLE."GST Component Code" = 'CGST' then begin
                            GSTRate := DetailedGSTLE."GST %";
                            TotalCGST += abs(DetailedGSTLE."GST Amount");
                        end else
                            if DetailedGSTLE."GST Component Code" = 'SGST' then begin
                                GSTRate := DetailedGSTLE."GST %";
                                TotalSGST += abs(DetailedGSTLE."GST Amount");
                            end else
                                if DetailedGSTLE."GST Component Code" = 'IGST' then begin
                                    GSTRate := DetailedGSTLE."GST %";
                                    TotalIGST += abs(DetailedGSTLE."GST Amount");
                                end;

                    until DetailedGSTLE.Next = 0;

                if (TotalCGST = 0) and (TotalSGST = 0) and ((TotalIGST = 0)) then
                    MakeexcelBody();

            end;

        }
    }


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



        TempExcelBuffer.AddColumn('State', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//1
        TempExcelBuffer.AddColumn('Voucher No.', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//2
        TempExcelBuffer.AddColumn('Posting Date', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//3
        TempExcelBuffer.AddColumn('Vendor Bill Date', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//4
        TempExcelBuffer.AddColumn('Vendor Name', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//5
        // TempExcelBuffer.AddColumn('Supplier GST No', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//6
        TempExcelBuffer.AddColumn('Vendor Bill No', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//7
        TempExcelBuffer.AddColumn('Taxable Amount', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//8
        TempExcelBuffer.AddColumn('GST Rate', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//9
        TempExcelBuffer.AddColumn('SGST', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//10
        TempExcelBuffer.AddColumn('CGST', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//11
        TempExcelBuffer.AddColumn('IGST', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//12
        TempExcelBuffer.AddColumn('Registration type', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//13
        TempExcelBuffer.AddColumn('HSN', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//14
        TempExcelBuffer.AddColumn('Expenses Type', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//15
        TempExcelBuffer.AddColumn('Entry By (Emp. Code)', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//16



    end;

    local procedure MakeexcelBody()
    var
        FA: Record "Fixed Asset";
        GLAccount: Record "G/L Account";
    begin
        TempExcelBuffer.NewRow;

        TempExcelBuffer.AddColumn(State, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//1
        TempExcelBuffer.AddColumn("Detailed GST Ledger Entry"."Document No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//2
        TempExcelBuffer.AddColumn("Detailed GST Ledger Entry"."Posting Date", false, '', false, false, false, '', TempExcelBuffer."cell type"::Date);//3
        TempExcelBuffer.AddColumn("Detailed GST Ledger Entry"."Posting Date", false, '', false, false, false, '', TempExcelBuffer."cell type"::Date);//4
        TempExcelBuffer.AddColumn(recvendor.Name + ' ' + recvendor."Name 2", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//5
        // TempExcelBuffer.AddColumn("Detailed GST Ledger Entry"."Buyer/Seller Reg. No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//6
        TempExcelBuffer.AddColumn("Detailed GST Ledger Entry"."External Document No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//7
        TempExcelBuffer.AddColumn("Detailed GST Ledger Entry"."GST Base Amount", false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//8
        TempExcelBuffer.AddColumn(GSTRate, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//9
        TempExcelBuffer.AddColumn(TotalSGST, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//10
        TempExcelBuffer.AddColumn(TotalCGST, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//11
        TempExcelBuffer.AddColumn(TotalIGST, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//12
        TempExcelBuffer.AddColumn("Detailed GST Ledger Entry"."GST Vendor Type", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//13
        TempExcelBuffer.AddColumn("Detailed GST Ledger Entry"."HSN/SAC Code", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//14
        case "Detailed GST Ledger Entry".Type of
            "Detailed GST Ledger Entry".Type::"G/L Account":
                begin
                    if (GLAccount.Get("Detailed GST Ledger Entry"."No.")) then
                        TempExcelBuffer.AddColumn("Detailed GST Ledger Entry"."No." + '- ' + GLAccount.Name, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//15
                end;
            "Detailed GST Ledger Entry".Type::"Fixed Asset":
                begin
                    if (FA.Get("Detailed GST Ledger Entry"."No.")) then
                        TempExcelBuffer.AddColumn("Detailed GST Ledger Entry"."No." + '- ' + FA.Description, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//15
                end;
        end;

        TempExcelBuffer.AddColumn(User, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//16

    end;





    var
        myInt: Integer;
        recvendor: Record Vendor;
        Vendor_Contact: Text;
        Branch: Code[20];
        FromDate: Date;
        ToDate: Date;
        Compinfo: Record "Company Information";
        ReportName: Label 'Unregistered Vendor Report';
        Document_Type: Text;
        DateFilterS: Text;
        TempExcelBuffer: Record "Excel Buffer" temporary;
        DetailedGSTLE: Record "Detailed GST Ledger Entry";
        GSTRate: Decimal;
        TotalCGST: Decimal;
        TotalIGST: Decimal;
        TotalSGST: Decimal;
        RecLocation: Record Location;
        RecState: Record State;
        StateCode: Code[10];
        State: Text;
        GSTLedger: Record "GST Ledger Entry";
        User: Code[50];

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
        TempExcelBuffer.CreateNewBook('RCM Payable');
        TempExcelBuffer.WriteSheet('Unregistered Vendor Report', CompanyName, UserId);
        TempExcelBuffer.CloseBook();
        TempExcelBuffer.SetFriendlyFilename('Unregistered Vendor Report');
        TempExcelBuffer.OpenExcel();
    end;

}