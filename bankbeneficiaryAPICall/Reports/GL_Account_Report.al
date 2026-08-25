report 70005 "GL Account Report"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    Caption = 'GL Account Report';
    ProcessingOnly = true;

    dataset
    {
        dataitem(GLEntry; "G/L Entry")
        {
            // DataItemLink = "G/L Account No." = field("No."), "Posting Date" = field("Date Filter");
            DataItemTableView = sorting("G/L Account No.", "Posting Date") where("Source Type" = const(Vendor));

            RequestFilterFields = "G/L Account No.";

            trigger OnPreDataItem()
            var
                localGLEntry: Record "G/L Entry";
                GLNo: Code[20];
            begin
                GLNo := GetFilter("G/L Account No.");
                if glno <> '' then
                    localGLEntry.SetRange("G/L Account No.", GLNo);
                localGLEntry.SetRange("Source Type", GLEntry."Source Type"::Vendor);
                localGLEntry.SetFilter("Posting Date", '<%1', FromDate);
                if localGLEntry.FindSet() then begin
                    localGLEntry.CalcSums(Amount);
                    OpeningAmt := localGLEntry.Amount;
                    RunningBal := OpeningAmt;
                    ExcelBuffer.DeleteAll();
                    MakeHeader();
                    // GLEntry.SetRange();
                end;
                GLEntry.SetRange("Posting Date", FromDate, ToDate);
            end;

            trigger OnAfterGetRecord()
            var
            // GLEntry: Record "G/L Entry";
            // GLNo: Code[20];
            a:Record "Gate Entry Line";
            begin
                // GLNo := GetFilter("G/L Account No.");
                // // GLEntry.SetRange("Source Type", GLEntry."Source Type"::Vendor);
                // GLEntry.SetRange("G/L Account No.", GLNo);
                // GLEntry.SetRange("Source Type", GLEntry."Source Type"::Vendor);
                // GLEntry.SetFilter("Posting Date", '<%1', FromDate);
                // if GLEntry.FindSet() then begin
                MakeExcelBody(GLEntry);
                // end;
            end;

            trigger OnPostDataItem()
            var
                GLEntry: Record "G/L Entry";
                GLNo: Code[20];

            begin
                ExcelBuffer.NewRow();
                ExcelBuffer.NewRow();
                ExcelBuffer.AddColumn('Total Transaction', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                       );
                ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
               );
                ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
             );
                ExcelBuffer.AddColumn(TotalDbAmt, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                );
                ExcelBuffer.AddColumn(TotalCrAmt, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                );
                ExcelBuffer.NewRow();
                ExcelBuffer.AddColumn('Total for A/C (Dr./Cr.)', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
                );
                ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                );
                ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                );
                ExcelBuffer.AddColumn(TotaltranSAMT, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
                );
                ExcelBuffer.NewRow();
                ExcelBuffer.AddColumn('Closing Balance', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
                );
                ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                );
                ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                );
                ExcelBuffer.AddColumn(RunningBal, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
                );



                // GLNo := GetFilter("G/L Account No.");
                // // GLEntry.SetRange("Source Type", GLEntry."Source Type"::Vendor);
                // GLEntry.SetRange("G/L Account No.", GLNo);
                // GLEntry.SetRange("Source Type", GLEntry."Source Type"::Vendor);
                // GLEntry.SetFilter("Posting Date", '<%1', FromDate);
                // if GLEntry.FindSet() then begin
                //     //  MakeExcelBody(GLEntry);
                //     TotalDbAmt += GLEntry."Debit Amount";
                //     TotalCrAmt += GLEntry."Credit Amount";
                //     TotaltranSAMT := Abs(TotalCrAmt) - TotalDbAmt;

                // end;
                ExcelBuffer.CreateNewBook('GL Account');
                ExcelBuffer.WriteSheet('GL Account', CompanyName, UserId);
                ExcelBuffer.CloseBook();
                ExcelBuffer.OpenExcel();
                ;
            end;

            // column(Balance; Balance)
            // {
            // }
        }
        // }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Options)
                {
                    field(FromDate; FromDate)
                    {
                        Caption = 'Date Filter';
                        ApplicationArea = All;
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
                // action(GenerateReport)
                // {
                //     ApplicationArea = All;
                //     Caption = 'Generate Report';
                //     Image = Excel;
                //     Promoted = true;
                //     PromotedCategory = Process;

                //     trigger OnAction()
                //     begin
                //         GenerateExcelReport();
                //     end;
                // }
            }
        }
    }

    var
        DateFilter: Text;
        OpeningAmt: Decimal;
        RunningBal: Decimal;
        TotalDbAmt: Decimal;
        TotalCrAmt: Decimal;
        TotaltranSAMT: Decimal;
        ClosingBal: Decimal;
        ExcelBuffer: Record "Excel Buffer";
        RowNo: Integer;
        FromDate: Date;
        ToDate: Date;
        narration: Text;
        RecPostedNarr: Record "Posted Narration";

    local procedure MakeHeader()
    var
        myInt: Integer;
    begin
        ExcelBuffer.AddColumn('Category', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
);
        ExcelBuffer.AddColumn('Date', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
        );
        ExcelBuffer.AddColumn('Particular', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
       );
        ExcelBuffer.AddColumn('Debit', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Number
       );
        ExcelBuffer.AddColumn('Credit', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Number
       );
        ExcelBuffer.AddColumn('Party', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
       );
        ExcelBuffer.AddColumn('Document No.', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
       );
        ExcelBuffer.AddColumn('THC no.', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
       );
        ExcelBuffer.AddColumn('THC Date', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
       );
        ExcelBuffer.AddColumn('From To', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
       );
        ExcelBuffer.AddColumn('Narration', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
       );
        ExcelBuffer.AddColumn('Cheque No.', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
       );
        ExcelBuffer.AddColumn('Cheque Date', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
       );
        ExcelBuffer.AddColumn('Transaction ID', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
       );
        ExcelBuffer.AddColumn('Transaction Date', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
       );
        ExcelBuffer.NewRow();
        ExcelBuffer.AddColumn('Opening Balance', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
             );
        ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
             );
        ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
             );
        ExcelBuffer.AddColumn(OpeningAmt, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
             );
        //     ExcelBuffer.NewRow();
        //     ExcelBuffer.AddColumn('Total Transaction', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
        //          );
        //     ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
        //    );
        //     ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
        //          );
        //     ExcelBuffer.AddColumn(TotalDbAmt, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
        //    );
        //     ExcelBuffer.AddColumn(TotalCrAmt, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
        //    );
        //     ExcelBuffer.NewRow();
        //     ExcelBuffer.AddColumn('Total for A/C (Dr./Cr.)', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
        //     );
        //     ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
        //     );
        //     ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
        //     );
        //     ExcelBuffer.AddColumn(TotaltranSAMT, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
        //     );
        //     ExcelBuffer.NewRow();
        //     ExcelBuffer.AddColumn('Closing Balance', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
        //     );
        //     ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
        //     );
        //     ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
        //     );
        //     ExcelBuffer.AddColumn(RunningBal, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number
        //     );
    end;

    local procedure MakeExcelBody(GLEntry: Record "G/L Entry")
    var
        myInt: Integer;
    begin
        ExcelBuffer.NewRow();
        TotalDbAmt += GLEntry."Debit Amount";
        TotalCrAmt += GLEntry."Credit Amount";
        TotaltranSAMT := Abs(TotalCrAmt) - TotalDbAmt;
        ExcelBuffer.AddColumn(GLEntry."Document Type", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
        );
        ExcelBuffer.AddColumn(GLEntry."Posting Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
        );
        ExcelBuffer.AddColumn(GLEntry."G/L Account Name", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
        );
        if GLEntry."Debit Amount" <> 0 then begin
            RunningBal := RunningBal - GLEntry."Debit Amount";
            ExcelBuffer.AddColumn(GLEntry."Debit Amount", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                  );
            ExcelBuffer.AddColumn(0, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
           );
        end
        else begin
            RunningBal := RunningBal + Abs(GLEntry."Credit Amount");
            ExcelBuffer.AddColumn(0, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                 );
            ExcelBuffer.AddColumn(GLEntry."Credit Amount", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                 );
        end;
        ExcelBuffer.AddColumn(GLEntry."Bal. Account Type", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
        );
        ExcelBuffer.AddColumn(GLEntry."External Document No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
        );
        ExcelBuffer.AddColumn('THC No.', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
        );
        ExcelBuffer.AddColumn('THC Date', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
                );
        ExcelBuffer.AddColumn('From-To', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
        );
        postednarration(GLEntry);

        ExcelBuffer.AddColumn(narration, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
        );
        ExcelBuffer.AddColumn('cheque No', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
        );
        ExcelBuffer.AddColumn('Cheque Date', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
        );
        ExcelBuffer.AddColumn('vendor Invoice no.', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
        );
        ExcelBuffer.AddColumn('vendor invoice Date', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
        );
        // ExcelBuffer.NewRow();
    end;

    local procedure postednarration(var GLEntry: Record "G/L Entry")
    var
        myInt: Integer;
    begin
        // RecPostedNarr.Reset();
        // RecPostedNarr.SetRange("Posting Date", GLEntry."Posting Date");
        // RecPostedNarr.SetRange("Document Type", GLEntry."Document Type");
        //RecPostedNarr.SetRange("Document No.",GLEntry."Document No.");
        RecPostedNarr.SetRange("Transaction No.", GLEntry."Transaction No.");
        RecPostedNarr.SetRange("Entry No.", GLEntry."Entry No.");
        if RecPostedNarr.FindSet() then begin
            narration := RecPostedNarr.Narration;
        end;

    end;
}