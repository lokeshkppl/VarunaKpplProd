report 50012 "Employee Deactivate"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;
    Caption = 'Employee Deactivate VIL';
    //DefaultRenderingLayout = LayoutName;

    dataset
    {
        dataitem("Employee Master"; 50030)
        {

            // RequestFilterFields = "Employee Code", "Location Type";

            trigger OnPreDataItem()
            // var
            //     EmpCode1: Code[20];
            //     EmpRec1: Record "Employee Master";
            //     LocType1: text;
            begin
                // EmpCode1 := EmpCode;
                // // EmpCode := GetFilter("Employee Code");
                // LocType1 := LocType;
                // if EmpCode1 <> '' then begin
                //     EmpRec1.SetRange("Employee Code", EmpCode1);
                //     EmpRec1.SetRange("Location Type", LocType1);
                //     if EmpRec1.FindSet() then begin
                //         MakeHeader();
                //     end;
                // end;
                if EmpCode <> '' then
                    SetRange("Employee ID", EmpCode);
                if LocType <> '' then
                    SetRange("Location Type", LocType);
                SetRange("Emp Created", true);
            end;

            trigger OnAfterGetRecord()
            var
                myInt: Integer;
            begin
                SrNo += 1;
                MakeExcelBody("Employee Master");

            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group(Filter)
                {
                    field("Employee Code"; EmpCode)
                    {
                        ApplicationArea = all;
                        TableRelation = "Employee Master"."Employee Code";

                    }
                    // field("Location Type"; LocType)
                    // {
                    //     ApplicationArea = all;
                    //     TableRelation = "Employee Master"."Location Type";

                    // }
                }
            }
        }


    }



    var
        ExcelBuffer: Record "Excel Buffer" temporary;
        EmpCode: Code[20];
        SrNo: Integer;
        LocType: Text;


    trigger OnPreReport()
    begin
        ExcelBuffer.Reset();
        ExcelBuffer.DELETEALL();

        MakeHeader();
    end;

    trigger OnPostReport()
    begin
        CreateExcelBook();
    end;

    Local procedure CreateExcelBook();
    begin
        ExcelBuffer.CreateNewBook('Employee Deactivate VIL');
        ExcelBuffer.WriteSheet('Employee Deactivate VIL', CompanyName, UserId);
        ExcelBuffer.CloseBook();
        ExcelBuffer.SetFriendlyFilename('Employee Deactivate VIL');
        ExcelBuffer.OpenExcel();
    end;

    local procedure MakeHeader()
    var
        myInt: Integer;
    begin
        ExcelBuffer.AddColumn('Sr. No', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Internal ID', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
        );
        ExcelBuffer.AddColumn('User ID', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
        );
        ExcelBuffer.AddColumn('Name', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
        );
        ExcelBuffer.AddColumn('Location', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
        );
        ExcelBuffer.AddColumn('Active Flag', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
        );
        ExcelBuffer.AddColumn('User Type', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
        );
        ExcelBuffer.AddColumn('Gender', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
        );
        ExcelBuffer.AddColumn('Date of Birth', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
       );
        ExcelBuffer.AddColumn('Date of Joining', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
       );
        ExcelBuffer.AddColumn('Date of Exit', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text
        );

    end;

    local procedure MakeExcelBody(EmpRec: Record Stg_Vil_Employee_Master)
    var
        myInt: Integer;
    begin
        ExcelBuffer.NewRow();

        ExcelBuffer.AddColumn(SrNo, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
        );
        ExcelBuffer.AddColumn(EmpRec."User Unique ID", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
       );
        ExcelBuffer.AddColumn(EmpRec."Employee ID", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
      );
        ExcelBuffer.AddColumn(EmpRec."Full Name", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
       );
        //   ExcelBuffer.AddColumn(EmpRec."Employee Name", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
        //  );
        ExcelBuffer.AddColumn(EmpRec."Location Type", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
       );
        ExcelBuffer.AddColumn(EmpRec.Active, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
       );
        ExcelBuffer.AddColumn(EmpRec."Admin Deactivation Type", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
       );
        ExcelBuffer.AddColumn(EmpRec.Gender, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text
        );
        ExcelBuffer.AddColumn(EmpRec."Date of Birth", false, '', false, false, false, '', ExcelBuffer."Cell Type"::date
        );
        ExcelBuffer.AddColumn(EmpRec."Date of Joining", false, '', false, false, false, '', ExcelBuffer."Cell Type"::date
        );
        ExcelBuffer.AddColumn(EmpRec."Date of Exit", false, '', false, false, false, '', ExcelBuffer."Cell Type"::date
        );





    end;

}