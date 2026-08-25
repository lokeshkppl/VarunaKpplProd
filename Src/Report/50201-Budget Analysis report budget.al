report 50201 "Budget Analysis Report"
{
    UsageCategory = ReportsAndAnalysis;
    Caption = 'Budget Analysis Report/Utilization';
    ApplicationArea = All;
    ProcessingOnly = true;

    dataset
    {
        dataitem("Remaing Amount For GL"; "Remaing Amount For GL")
        {
            RequestFilterFields = "Gl No.";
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
        ReportName: Label 'Budget Analysis Report/Utilization';

    local procedure MakeexcelBody()
    begin
        TempExcelBuffer.NewRow;

        TempExcelBuffer.AddColumn("Remaing Amount For GL"."Document Type", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//1
        TempExcelBuffer.AddColumn("Remaing Amount For GL"."Document No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//2
        TempExcelBuffer.AddColumn("Remaing Amount For GL"."Gl No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//3
        TempExcelBuffer.AddColumn("Remaing Amount For GL".Description, false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//4
        TempExcelBuffer.AddColumn("Remaing Amount For GL".Quantity, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::number);//5
        TempExcelBuffer.AddColumn("Remaing Amount For GL".Amount, false, '', false, false, false, '0.00', TempExcelBuffer."cell type"::Number);//6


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



        TempExcelBuffer.AddColumn('Document Type', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//1
        TempExcelBuffer.AddColumn('Document No.', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//2
        TempExcelBuffer.AddColumn('GL No.', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//3
        TempExcelBuffer.AddColumn('Description', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//4
        TempExcelBuffer.AddColumn('Qty', FALSE, '', TRUE, FALSE, TRUE, '0.00', TempExcelBuffer."Cell Type"::Number);//5
        TempExcelBuffer.AddColumn('Amount', FALSE, '', TRUE, FALSE, TRUE, '0.00', TempExcelBuffer."Cell Type"::Number);//6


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
        TempExcelBuffer.CreateNewBook('Budget Analysis Report/Utilization');
        TempExcelBuffer.WriteSheet('Budget Analysis Report/Utilization', CompanyName, UserId);
        TempExcelBuffer.CloseBook();
        TempExcelBuffer.SetFriendlyFilename('Budget Analysis Report/Utilization');
        TempExcelBuffer.OpenExcel();
    end;
}