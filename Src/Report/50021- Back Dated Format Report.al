report 50021 "Back Dated Format Report"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;
    Caption = 'Back Dated Format Report';
    dataset
    {
        dataitem("G/L Entry"; "G/L Entry")
        {
            DataItemTableView = sorting("Posting Date", "Document No.");
            CalcFields = "Shortcut Dimension 3 Code";
            RequestFilterFields = "Posting Date", "Document No.", "User ID", "Shortcut Dimension 3 Code";

            trigger OnAfterGetRecord()
            var
                myInt: Integer;
            begin
                SysCre := 0D;
                Name := '';
                Entry_Type := '';

                SysCre := DT2Date(SystemCreatedAt);

                RecUser.Reset();
                RecUser.SetRange("User Name", "G/L Entry"."User ID");
                if RecUser.FindFirst() then begin
                    Name := RecUser."Full Name";
                end else begin
                    Name := ' ';
                end;


                RecGenJouTem.Reset();
                RecGenJouTem.SetRange(Name, "G/L Entry"."Journal Templ. Name");
                if RecGenJouTem.FindFirst() then begin
                    Entry_Type := RecGenJouTem.Description
                end else begin
                    Entry_Type := 'GENERAL';
                end;
                MakeexcelBody();
            end;
        }
    }







    var
        myInt: Integer;
        SysCre: Date;
        Compinfo: Record "Company Information";
        RecUser: Record User;
        Name: Text[100];
        TempExcelBuffer: Record "Excel Buffer" temporary;
        RecGenJouTem: Record "Gen. Journal Template";
        Entry_Type: Text[100];

    local procedure MakeHeader()
    var
        myInt: Integer;
    begin
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn(CompanyName, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn(Compinfo.Address + ' ' + Compinfo."Address 2", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//1
        TempExcelBuffer.NewRow();




        TempExcelBuffer.AddColumn('Voucherno', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//1
        TempExcelBuffer.AddColumn('Entryby', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//2
        TempExcelBuffer.AddColumn('Name', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//3
        TempExcelBuffer.AddColumn('Department', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//4
        TempExcelBuffer.AddColumn('Transdate', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//5
        TempExcelBuffer.AddColumn('Entrydt', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//6
        TempExcelBuffer.AddColumn('Value', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//7
        TempExcelBuffer.AddColumn('Entry Type', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//8

    end;


    local procedure MakeexcelBody()
    begin
        TempExcelBuffer.NewRow;

        TempExcelBuffer.AddColumn("G/L Entry"."Document No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//1
        TempExcelBuffer.AddColumn("G/L Entry"."User ID", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//2
        TempExcelBuffer.AddColumn(Name, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//3
        TempExcelBuffer.AddColumn("G/L Entry"."Shortcut Dimension 3 Code", false, '', false, false, false, '', TempExcelBuffer."cell type"::Date);//4
        TempExcelBuffer.AddColumn("G/L Entry"."Posting Date", false, '', false, false, false, '', TempExcelBuffer."cell type"::Date);//5
        TempExcelBuffer.AddColumn(SysCre, false, '', false, false, false, '', TempExcelBuffer."cell type"::Date);//6
        TempExcelBuffer.AddColumn("G/L Entry"."Debit Amount", false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::number);//7
        TempExcelBuffer.AddColumn(Entry_Type, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//8
    end;

    trigger OnPreReport()
    begin
        Compinfo.get();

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
        TempExcelBuffer.CreateNewBook('Back Dated Format');
        TempExcelBuffer.WriteSheet('Back Dated Format', CompanyName, UserId);
        TempExcelBuffer.CloseBook();
        TempExcelBuffer.SetFriendlyFilename('Back Dated Format');
        TempExcelBuffer.OpenExcel();
    end;

}