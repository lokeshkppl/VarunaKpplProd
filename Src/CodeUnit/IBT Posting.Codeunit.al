codeunit 50120 "IBT Trans. Posting"
{
    procedure PostIBTTransaction(var IBTHeader: Record "IBT Trans Header")
    var
        IBTLine: Record "IBT Trans Line";
        GenJnlLine: Record "Gen. Journal Line";
        GenJnlBatch: Record "Gen. Journal Batch";
        GenJnlTemplate: Code[20];
        GenJnlBatchName: Code[20];
        LineNo: Integer;
        FixedIBTGLAccount: Code[20]; // Fixed G/L Account No. for IBT
        GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line";
        EmistSetup: Record "E-Mist Setup";
        GlAccount: Code[20];
        GlAccountDeb: Code[20];
        NoseriesMangement: Codeunit "No. Series";
        DocumentNo: Code[20];
    begin
        // Set Journal Template & Batch
        GenJnlTemplate := 'GENERAL';
        GenJnlBatchName := 'IBTPOST';
        FixedIBTGLAccount := '4112023';
        // Ensure Journal Batch exists
        GenJnlBatch.Reset();
        GenJnlBatch.SetRange("Journal Template Name", GenJnlTemplate);
        GenJnlBatch.SetRange(Name, GenJnlBatchName);
        if not GenJnlBatch.FindFirst() then
            Error('Journal Batch "%1" does not exist. Please create it first.', GenJnlBatchName);

        // Process each IBT Trans Header
        if IBTHeader."Posting Status" = IBTHeader."Posting Status"::Posted then
            Error('This IBT Transaction is already posted.');
        GenJnlLine.Reset();
        GenJnlLine.SetRange("Journal Template Name", GenJnlTemplate);
        GenJnlLine.SetRange("Journal Batch Name", GenJnlBatchName);
        if GenJnlLine.FindLast() then
            LineNo := GenJnlLine."Line No." + 10000
        else
            LineNo := 10000;
        GenJnlBatch.TestField("No. Series");
        DocumentNo := NoseriesMangement.GetNextNo(GenJnlBatch."No. Series", WorkDate(), true);
        IBTLine.Reset();
        IBTLine.SetRange("Dcument No.", IBTHeader."Dcument No.");
        if IBTLine.FindSet() then begin
            // LineNo := 10000;
            repeat
                EmistSetup.Reset();
                EmistSetup.SetRange(DocType, IBTHeader."Doc Type");
                EmistSetup.SetRange(ISIBTGL, true);
                if not EmistSetup.FindFirst() then begin
                    exit
                end else
                    GlAccount := EmistSetup."G/L Accounts";
                GlAccountDeb := EmistSetup."G/L Accounts Exp620";
                // Insert Entry into General Journal Line
                GenJnlLine.Init();
                GenJnlLine."Journal Template Name" := GenJnlTemplate;
                GenJnlLine."Journal Batch Name" := GenJnlBatchName;
                GenJnlLine."Line No." := LineNo;
                GenJnlLine.Validate("Posting Date", IBTHeader."Posting Date");
                GenJnlLine.Validate("Document Type", GenJnlLine."Document Type"::" ");
                GenJnlLine.Validate("Document No.", DocumentNo);
                GenJnlLine.Validate("Account Type", GenJnlLine."Account Type"::"G/L Account"); // Adjust as per requirement
                GenJnlLine.Validate("Account No.", FixedIBTGLAccount); // Assuming Vendor No. is stored here
                GenJnlLine.Validate(Description, IBTLine."GL Account Name");
                IBTHeader.IsGen := true;
                GenJnlLine.Validate(Amount, IBTLine.Amount);// + IBTLine."IGST Amount" + IBTLine."CGST Amount" + IBTLine."SGST Amount";
                GenJnlLine.Validate("Bal. Account Type", GenJnlLine."Bal. Account Type"::"G/L Account");
                GenJnlLine.Validate("Bal. Account No.", IBTLine."GL Account No.");
                GenJnlLine.Validate("Location Code", IBTHeader."Transfer To");
                GenJnlLine.Validate("Shortcut Dimension 1 Code", IBTHeader."Project Code");
                GenJnlLine."External Document No." := IBTHeader."Dcument No.";
                //GenJnlLine.Validate("Shortcut Dimension 2 Code", IBTHeader."Transfer From");
                GenJnlLine.Insert();

                LineNo += 10000;
            until IBTLine.Next() = 0;
        end else
            Error('No lines found for IBT Document No. %1', IBTHeader."Dcument No.");

        // Mark IBT Trans Header as Posted
        IBTHeader."Posting Status" := IBTHeader."Posting Status"::Posted;
        IBTHeader.Modify();

        Message('IBT Transaction %1 posted successfully.', IBTHeader."Dcument No.");
    end;
}
