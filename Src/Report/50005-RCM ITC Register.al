report 50005 "RCM ITC Register"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;
    dataset
    {
        dataitem("Detailed GST Ledger Entry"; "Detailed GST Ledger Entry")
        {
            DataItemTableView = sorting("Posting Date") where("Source Type" = const("Source Type"::Vendor), "GST Vendor Type" = const("GST Vendor Type"::Unregistered), "GST Amount" = filter(> 0));

            PrintOnlyIfDetail = true;
            RequestFilterFields = "Posting Date", "Document No.", "Source No.";
            column(CompName; Compinfo.Name) { }
            column(CompPic; Compinfo.Picture) { }
            column(CompAdd; Compinfo.Address + ' ' + Compinfo."Address 2") { }
            column(Location_Code; "Location Code") { }
            column(Location__Reg__No_; "Location  Reg. No.") { }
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

            column(User; User) { }
            column(SystemCreatedAt; SystemCreatedAt) { }


            trigger OnPreDataItem()
            begin

            end;

            trigger OnAfterGetRecord()
            begin

                Clear(State);
                Clear(StateCode);
                Clear(User);
                Clear(SOurcE);

                if recvendor.get("Source No.") then;
                reCV.Reset();
                reCV.SetRange("No.", "Detailed GST Ledger Entry"."Source No.");
                if reCV.FindFirst() then begin
                    recGM.Reset();
                    recGM.SetRange("Gen ID", reCV."Vendor Type Id");
                    if recGM.FindFirst() then begin
                        SOurcE := recGM."Code Description";
                    end;
                end;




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
        TempExcelBuffer.AddColumn('Bill No.', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//2
        TempExcelBuffer.AddColumn('Bill Date', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//3
        TempExcelBuffer.AddColumn('Vendor Bill Date', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//4
        TempExcelBuffer.AddColumn('Source', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//5

        TempExcelBuffer.AddColumn('Vendor Name', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//7
        TempExcelBuffer.AddColumn('Our GST No', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//7.1
        TempExcelBuffer.AddColumn('Supplier GST No', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//8
        TempExcelBuffer.AddColumn('Bill Type', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//9
        TempExcelBuffer.AddColumn('Vendor Bill No', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//10
        TempExcelBuffer.AddColumn('Taxable Amount', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//11
        TempExcelBuffer.AddColumn('UNS004 A/c', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//12
        TempExcelBuffer.AddColumn('Voucher No', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//13
        TempExcelBuffer.AddColumn('Registration type', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//14
        TempExcelBuffer.AddColumn('HSN', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//15
        TempExcelBuffer.AddColumn('Expenses Type', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//16
        TempExcelBuffer.AddColumn('Entry By (Emp. Code)', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//17
        TempExcelBuffer.AddColumn('Entrydt (Date)', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//18


    end;

    local procedure MakeexcelBody()
    var
        PIL: Record "Purch. Inv. Line";
        PCL: Record "Purch. Cr. Memo Line";
    begin
        TempExcelBuffer.NewRow;

        TempExcelBuffer.AddColumn(State, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//1
        TempExcelBuffer.AddColumn("Detailed GST Ledger Entry"."Document No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//2
        TempExcelBuffer.AddColumn("Detailed GST Ledger Entry"."Posting Date", false, '', false, false, false, '', TempExcelBuffer."cell type"::Date);//3
        TempExcelBuffer.AddColumn("Detailed GST Ledger Entry"."Posting Date", false, '', false, false, false, '', TempExcelBuffer."cell type"::Date);//4
        TempExcelBuffer.AddColumn('Vendor', false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//5

        TempExcelBuffer.AddColumn(recvendor.Name + ' ' + recvendor."Name 2", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//7
        TempExcelBuffer.AddColumn("Detailed GST Ledger Entry"."Location  Reg. No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//7.1
        TempExcelBuffer.AddColumn("Detailed GST Ledger Entry"."Buyer/Seller Reg. No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//8

        TempExcelBuffer.AddColumn("Detailed GST Ledger Entry".Type, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//9
        TempExcelBuffer.AddColumn("Detailed GST Ledger Entry"."External Document No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//10
        TempExcelBuffer.AddColumn("Detailed GST Ledger Entry"."GST Base Amount", false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//11
        TempExcelBuffer.AddColumn('', false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//12
        TempExcelBuffer.AddColumn("Detailed GST Ledger Entry"."Document No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//13
        TempExcelBuffer.AddColumn("Detailed GST Ledger Entry"."GST Vendor Type", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//14

        TempExcelBuffer.AddColumn("Detailed GST Ledger Entry"."HSN/SAC Code", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//15

        PIL.SetRange("Document No.", "Detailed GST Ledger Entry"."Document No.");
        PIL.SetRange("Line No.", "Detailed GST Ledger Entry"."Document Line No.");
        if PIL.FindFirst() then
            TempExcelBuffer.AddColumn(PIL."No." + '- ' + PIL.Description, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text)//16
        else begin
            pcl.SetRange("Document No.", "Detailed GST Ledger Entry"."Document No.");
            pcl.SetRange("Line No.", "Detailed GST Ledger Entry"."Document Line No.");
            if PCL.FindFirst() then
                TempExcelBuffer.AddColumn(PCL."No." + '- ' + PCL.Description, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text)//16
        end;

        TempExcelBuffer.AddColumn(User, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//17
        TempExcelBuffer.AddColumn("Detailed GST Ledger Entry".SystemCreatedAt, false, '', false, false, false, '', TempExcelBuffer."cell type"::Date);//18

    end;





    var
        myInt: Integer;
        recvendor: Record Vendor;
        reCV: Record Vendor;
        Vendor_Contact: Text;
        Branch: Code[20];
        FromDate: Date;
        ToDate: Date;
        Compinfo: Record "Company Information";
        ReportName: Label 'RCM ITC Register Report';
        Document_Type: Text;
        DateFilterS: Text;
        TempExcelBuffer: Record "Excel Buffer" temporary;
        DetailedGSTLE: Record "Detailed GST Ledger Entry";
        GSTRate: Decimal;
        TotalCGST: Decimal;
        TotalIGST: Decimal;
        TotalSGST: Decimal;
        recGM: Record "General Master";
        SOurcE: Text;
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
        TempExcelBuffer.CreateNewBook('RCM ITC Register');
        TempExcelBuffer.WriteSheet('RCM ITC Register', CompanyName, UserId);
        TempExcelBuffer.CloseBook();
        TempExcelBuffer.SetFriendlyFilename('RCM ITC Register');
        TempExcelBuffer.OpenExcel();
    end;

}