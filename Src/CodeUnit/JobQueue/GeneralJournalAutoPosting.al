codeunit 50003 "General Journal Auto Posting"
{
    trigger OnRun()
    begin
        Code();
    end;

    var
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";
        GenJnlLine: Record "Gen. Journal Line";


    local procedure Code()
    var
        myInt: Integer;
    begin
        GenJnlLine.Reset();
        GenJnlLine.SetRange("Journal Template Name", 'GENERAL');
        GenJnlLine.SetRange("Journal Batch Name", 'E-MIST');
        GenJnlLine.SetRange("Integrated Mst", true);
        if GenJnlLine.FindFirst() then
            repeat
                if not Post() then begin
                    GenJnlLine.Error := true;
                    if StrLen(GetLastErrorText) > 250 then
                        GenJnlLine."Error Message" := CopyStr(GetLastErrorText, 1, 250) else
                        GenJnlLine."Error Message" := GetLastErrorText;
                    GenJnlLine.Modify();
                end;
            until GenJnlLine.Next() = 0;
    end;


    [TryFunction]
    local procedure Post()
    var
        myInt: Integer;
    begin
        GenJnlPostBatch.Run(GenJnlLine);
    end;
}