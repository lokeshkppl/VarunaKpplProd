report 50202 "Budget Analysis Report Over"
{
    UsageCategory = ReportsAndAnalysis;
    Caption = 'Budget Analysis Report over Budget/ Non-Budget';
    ApplicationArea = All;
    ProcessingOnly = true;

    dataset
    {
        dataitem("G/L Budget Entry"; "G/L Budget Entry")
        {
            RequestFilterFields = "Budget Name", Date, "G/L Account No.", "Global Dimension 1 Code", "Global Dimension 2 Code";
            trigger OnAfterGetRecord()
            begin
                MakeexcelBody();
            end;
        }
    }

    var
        myInt: Integer;
        TempExcelBuffer: Record "Excel Buffer" temporary;
        Compinfo: Record "Company Information";
        ReportName: Label 'Budget Analysis Report Over Budget/ Non-Budget';

    local procedure MakeexcelBody()
    begin
        TempExcelBuffer.NewRow;

        TempExcelBuffer.AddColumn("G/L Budget Entry"."Budget Name", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//1
        TempExcelBuffer.AddColumn("G/L Budget Entry".Date, false, '', false, false, false, '', TempExcelBuffer."cell type"::Date);//2
        TempExcelBuffer.AddColumn("G/L Budget Entry"."G/L Account No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//3
        TempExcelBuffer.AddColumn("G/L Budget Entry".Description, false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//4
        TempExcelBuffer.AddColumn("G/L Budget Entry"."Global Dimension 1 Code", false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//5
        TempExcelBuffer.AddColumn("G/L Budget Entry"."Global Dimension 2 Code", false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//6

        TempExcelBuffer.AddColumn("G/L Budget Entry".Amount, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//7
        TempExcelBuffer.AddColumn("G/L Budget Entry"."Ut Amount", false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//8
        TempExcelBuffer.AddColumn("G/L Budget Entry"."Rem Amount", false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//9
        TempExcelBuffer.AddColumn("G/L Budget Entry"."Entry No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//10
        TempExcelBuffer.AddColumn("G/L Budget Entry".Status, false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//11

        TempExcelBuffer.AddColumn("G/L Budget Entry"."Purchase Group", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//12
        TempExcelBuffer.AddColumn("G/L Budget Entry"."Budget Approver ID", false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//13
        TempExcelBuffer.AddColumn("G/L Budget Entry"."Created By", false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//14    
        TempExcelBuffer.AddColumn('', false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//15



    end;



    local procedure MakeHeader()
    var
        myInt: Integer;
    begin
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn(CompanyName, false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn(Compinfo.Address + ' ' + Compinfo."Address 2", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn(Compinfo.city + ' ' + Compinfo."post Code", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);
        TempExcelBuffer.NewRow();

        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn(ReportName, false, '', true, false, false, '40', TempExcelBuffer."cell type"::Text);
        TempExcelBuffer.NewRow;
        TempExcelBuffer.NewRow();

        TempExcelBuffer.AddColumn('Budget Name', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//1
        TempExcelBuffer.AddColumn('Date', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//2
        TempExcelBuffer.AddColumn('G/L Account No.', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//3
        TempExcelBuffer.AddColumn('Description', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//4
        TempExcelBuffer.AddColumn('Project Code', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//5
        TempExcelBuffer.AddColumn('Month Code', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//6
        TempExcelBuffer.AddColumn('Amount', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//7
        TempExcelBuffer.AddColumn('Utilized Budget', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//8
        TempExcelBuffer.AddColumn('Remaining Budget', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//9
        TempExcelBuffer.AddColumn('Entry No.', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//10
        TempExcelBuffer.AddColumn('Status', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//11
        TempExcelBuffer.AddColumn('Purchase Group', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//12
        TempExcelBuffer.AddColumn('Budget Approver ID', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//13
        TempExcelBuffer.AddColumn('Created By', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//14
        TempExcelBuffer.AddColumn('Approval Comment', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//15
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
        TempExcelBuffer.CreateNewBook('Budget Analysis report over Budget/ Non-Budget');
        TempExcelBuffer.WriteSheet('Budget Analysis Report Over Budget/ Non-Budget', CompanyName, UserId);
        TempExcelBuffer.CloseBook();
        TempExcelBuffer.SetFriendlyFilename('Budget Analysis Report Over Budget/ Non-Budget');
        TempExcelBuffer.OpenExcel();
    end;
}