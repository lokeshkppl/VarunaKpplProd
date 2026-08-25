report 50204 "MSME Report"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;

    dataset
    {
        dataitem(Vendor; Vendor)
        {
            RequestFilterFields = "No.";
            trigger OnAfterGetRecord()
            begin
                MakeexcelBody();
            end;
        }
    }

    var
        TempExcelBuffer: Record "Excel Buffer" temporary;
        Compinfo: Record "Company Information";
        ReportName: Label 'MSME Report';

    local procedure MakeexcelBody()
    begin
        TempExcelBuffer.NewRow;

        TempExcelBuffer.AddColumn(Vendor."No.", false, '', false, false, false, '', TempExcelBuffer."cell type"::Text);//1
        TempExcelBuffer.AddColumn(Vendor.Name, false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//2
        TempExcelBuffer.AddColumn(Vendor."MSME Registered", false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//3
        TempExcelBuffer.AddColumn(Vendor.regMSMED, false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//4
        TempExcelBuffer.AddColumn(Vendor.msme_wef, false, '', false, false, false, '', TempExcelBuffer."cell type"::text);//4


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

        TempExcelBuffer.AddColumn('Vendor No.', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//1
        TempExcelBuffer.AddColumn('Vendor Name', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//2
        TempExcelBuffer.AddColumn('MSME Reisgtrerd', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//3
        TempExcelBuffer.AddColumn('regMSMED', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//4
        TempExcelBuffer.AddColumn('MSMEWef', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//4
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
        TempExcelBuffer.CreateNewBook('MSME');
        TempExcelBuffer.WriteSheet('MSME', CompanyName, UserId);
        TempExcelBuffer.CloseBook();
        TempExcelBuffer.SetFriendlyFilename('MSME');
        TempExcelBuffer.OpenExcel();
    end;
}