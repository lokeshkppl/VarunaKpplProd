codeunit 70052 "Bulk Post Paymnet"
{
    trigger OnRun()
    begin
        BulkPost();
    end;


    procedure BulkPost()
    var
        GenJnlLine: Record "Gen. Journal Line";
        HasError: Boolean;
    begin
        GenJnlLine.Reset();
        GenJnlLine.SetFilter("Journal Template Name", '%1|%2', 'BANKPYMTV', 'VENDBANK');
        GenJnlLine.SetRange(Select, true);
        GenJnlLine.SetRange(Requested, true);
        if GenJnlLine.FindSet() then
            repeat
                GenJnlLine.Error := false;
                GenJnlLine."Error Message" := '';
                if (GenJnlLine."Bal. Account Type" = GenJnlLine."Bal. Account Type"::"Bank Account") then
                    if (GenJnlLine."UTR No." = '') and
                       (GenJnlLine."StgCheque NO." = '') and
                       (GenJnlLine."Cheque No." = '') then begin
                        GenJnlLine.Error := true;
                        GenJnlLine."Error Message" :=
                          StrSubstNo(
                        'Please enter either UTR No., StgCheque No., or Cheque No. for Document No. %1.',
                        GenJnlLine."Document No.");

                        HasError := true;
                    end;
                GenJnlLine.Modify();
            until GenJnlLine.Next() = 0;

        // if HasError then
        // Error('Some documents failed validation. Please review Error and Error Message fields.');

        GenJnlLine.Reset();
        GenJnlLine.SetFilter("Journal Template Name", '%1|%2', 'BANKPYMTV', 'VENDBANK');
        GenJnlLine.SetRange(Select, true);
        GenJnlLine.SetRange(Requested, true);
        GenJnlLine.SetRange(Error, false);
        if GenJnlLine.FindFirst() then begin
            Codeunit.Run(Codeunit::"Gen. Jnl.-Post", GenJnlLine);

        end;

        if HasError then begin
            Commit();
            Error('Validation failed. Please review the Error and Error Message fields.');
        end;
    end;


    var
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";
        GenJnlLine: Record "Gen. Journal Line";

    // local procedure Code()
    // var
    //     myInt: Integer;
    // begin
    //     GenJnlLine.Reset();
    //     GenJnlLine.SetFilter("Journal Template Name", '%1|%2', 'BANKPYMTV', 'VENDBANK');
    //     GenJnlLine.SetRange(Select, true);
    //     GenJnlLine.SetRange(Requested, true);
    //     if GenJnlLine.Findset() then
    //         repeat
    //             if not BulkPost() then
    //                 Error(GetLastErrorText);
    //             if StrLen(GetLastErrorText) > 250 then
    //                 GenJnlLine."Error Message" := CopyStr(GetLastErrorText, 1, 250) else
    //                 GenJnlLine."Error Message" := GetLastErrorText;
    //             GenJnlLine.Modify();
    //             //end;
    //         until GenJnlLine.Next() = 0;
    // end;

}