report 50000 "Month Budget Roll-Up"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;
    dataset
    {
        dataitem(Integer; Integer)
        {
            DataItemTableView = where(Number = const(1));
            trigger OnAfterGetRecord()
            begin
                CreateEntryForBudget();
            end;
        }
    }

    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    field(GLCode; GLCode)
                    {
                        ApplicationArea = all;
                        TableRelation = "G/L Account";
                    }
                    field(StartDate; StartDate) { ApplicationArea = all; }
                    field(EndDate; EndDate) { ApplicationArea = all; }
                }
            }
        }

        actions
        {
            area(processing)
            {
                action(LayoutName)
                {

                }
            }
        }
    }



    var
        myInt: Integer;
        GLBudget: Record "G/L Budget Entry";
        a: Page 120;
        GLCode: Code[20];
        UtilisedBudget: Decimal;
        RemainingBudget: Decimal;
        StartDate: Date;
        EndDate: Date;

    local procedure CreateEntryForBudget()
    var
        myInt: Integer;
        GlBudget2: Record "G/L Budget Entry";
        GlBudgetList: Page "G/L Budget Entries";
        RemaningAmt: Decimal;
        UtlizedAmt: Decimal;
        GlAmt: Decimal;
        GlNo: Code[20];
        EntryNo: Integer;
    begin
        // StartDate := CALCDATE('<-CM>', Today);
        // EndDate := CALCDATE('<CM>', Today);
        GLBudget.SetRange(Date, StartDate, EndDate);
        if GLCode <> '' then
            GLBudget.SetRange("G/L Account No.", GLCode);
        if GLBudget.Findset() then
            repeat
                if GlNo <> GlBudget."G/L Account No." then begin
                    GlNo := GlBudget."G/L Account No.";
                    GLBudget2.SetRange("G/L Account No.", GLBudget."G/L Account No.");
                    GlBudget2.SetRange(Date, StartDate, EndDate);
                    if GlBudget2.FindFirst() then
                        repeat
                            GlBudgetList.GetBudgetAmount(GLBudget2);
                            RemaningAmt := GlBudget2."Rem Amount";// GlBudgetList.GetRemanigAmount();
                        until GlBudget2.Next() = 0;

                    GlBudget2.Reset();
                    if GlBudget2.FindLast() then
                        EntryNo := GlBudget2."Entry No." + 1
                    else
                        EntryNo := 1;

                    GlBudget2.Init();
                    GLBudget2.Copy(GLBudget);
                    GlBudget2."Entry No." := EntryNo;
                    GlBudget2.Amount := -RemaningAmt;
                    GlBudget2.Date := EndDate;
                    GlBudget2.Insert();

                    GlBudget2.Init();
                    GLBudget2.Copy(GLBudget);
                    GlBudget2."Entry No." := EntryNo + 1;
                    GlBudget2.Amount := RemaningAmt;
                    GlBudget2.Date := EndDate + 1;
                    GlBudget2.Insert();
                end;
            until GLBudget.Next() = 0;
    end;





}