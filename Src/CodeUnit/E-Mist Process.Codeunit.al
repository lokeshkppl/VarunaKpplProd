codeunit 50151 "E-Mist"
{
    var
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";
        MonthCode: Text;
        Year: Integer;
        GLEntry: Record "G/L Entry";

    procedure CreateGenSupplierId(StagingHeader: Record "Staging_E-mist_Trans_Header")
    var
        StagingDetail: Record "Staging_E-mist_Trans_Detail";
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
        ValidationFailed: Boolean;
        CurrentDate, PostingDateThreshold : Date;
        LocationValidationDict: Dictionary of [Code[20], Code[20]]; // Stores unique location pairs
        Narration: Text;
    begin
        // Set Journal Template & Batch

        CurrentDate := WorkDate();
        PostingDateThreshold := CalcDate('-60D', CurrentDate);
        StagingHeader.Reset();
        Clear(LocationValidationDict);


        if StagingHeader."Location Code" = StagingHeader."Location Code (Recepient)" then begin
            ValidationFailed := false;  // Reset validation flag for each record
                                        // ✅ 1. Validate Posting Date

            GLEntry.SetCurrentKey("Document No.");
            GLEntry.Reset();
            GLEntry.SetRange("Document No.", StagingHeader."Document No.");
            if GLEntry.FindFirst() then begin
                LogError(StagingHeader, 'Posted Entry already exist');
                ValidationFailed := true;
            end;

            if StagingHeader."Posting Date" < PostingDateThreshold then begin
                LogError(StagingHeader, 'Posting Date is older than 60 days.');
                ValidationFailed := true;
            end;

            if StagingHeader."Branch Code" = '' then begin
                LogError(StagingHeader, 'Branch Code is required.');
                ValidationFailed := true;
            end;

            // ✅ 3. Validate Vendor Invoice No.
            if StagingHeader."Location Code" = '' then begin
                LogError(StagingHeader, 'Location Code is required.');
                ValidationFailed := true;
            end;
            // ✅ 3. Validate Vendor Invoice No.
            if StagingHeader."Location Code (Recepient)" = '' then begin
                LogError(StagingHeader, 'Location Code(Recepient) is required.');
                ValidationFailed := true;
            end;
            //✅ 3. Validate Vendor Invoice No.
            if StagingHeader."Location Code (Recepient)" <> StagingHeader."Location Code" then begin
                LogError(StagingHeader, 'Location Code(Recepient) Should same as Location code');
                ValidationFailed := true;
            end;

            if ValidationFailed then
                SkipCurrentRecord(StagingHeader)
            else begin
                GenJnlLine.Reset();
                GenJnlLine.SetRange("Journal Template Name", 'GENERAL');
                GenJnlLine.SetRange("Journal Batch Name", 'E-MIST');
                if GenJnlLine.FindLast() then
                    LineNo := GenJnlLine."Line No." + 10000
                else
                    LineNo := 10000;

                GenJnlTemplate := 'GENERAL';
                GenJnlBatchName := 'E-MIST';
                // 🔹 **Insert a Single General Journal Line**
                StagingDetail.Reset();
                StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");
                if StagingDetail.FindSet() then
                    repeat
                        Narration := '';
                        EmistSetup.Reset();
                        EmistSetup.SetRange(DocType, StagingDetail.DocumentType);
                        if not EmistSetup.FindFirst() then begin
                            LogError(StagingHeader, 'No G/L Account found');
                            ValidationFailed := true
                        end else
                            GlAccount := EmistSetup."G/L Accounts";
                        GlAccountDeb := EmistSetup."G/L Accounts Exp620";

                        // 🔹 **Insert Journal Line Per Staging Line**
                        GenJnlLine.Init();
                        GenJnlLine."Journal Template Name" := GenJnlTemplate;
                        GenJnlLine."Journal Batch Name" := GenJnlBatchName;
                        GenJnlLine."Line No." := LineNo;
                        GenJnlLine.Validate("Posting Date", StagingHeader."Posting Date");

                        GetMonthName(Date2DMY(GenJnlLine."Posting Date", 2));
                        Year := Date2DMY(GenJnlLine."Posting Date", 3);

                        GenJnlLine.Validate("Document Type", GenJnlLine."Document Type"::Payment);
                        GenJnlLine.Validate("Document No.", StagingHeader."Document No.");
                        GenJnlLine.Validate("Account Type", GenJnlLine."Account Type"::"G/L Account");
                        GenJnlLine.Validate("Account No.", GlAccountDeb);
                        GenJnlLine.Validate(Amount, StagingHeader.Amount); // Line-Level Amount
                        GenJnlLine.Validate("Bal. Account Type", GenJnlLine."Bal. Account Type"::"G/L Account");
                        GenJnlLine.Validate("Bal. Account No.", GlAccount);// Fixed G/L Account for IBT
                        GenJnlLine.Validate("Location Code", StagingHeader."Location Code");
                        GenJnlLine.Validate("Integrated Mst", true);
                        GenJnlLine.Insert();
                        GenJnlLine.Validate("Shortcut Dimension 1 Code", StagingHeader."Location Code");
                        GenJnlLine.Validate("Shortcut Dimension 2 Code", (MonthCode + '-' + Format(Year)));
                        // GenJnlLine.Validate("Vehicle No.", StagingHeader."Vehicle No.");
                        GenJnlLine.Modify();
                        Narration := 'Material Issue Ref.No. ' + GenJnlLine."Document No." + ' Vehicle No. ' + StagingHeader."Vehicle No.";
                        CreateNarration(Narration, GenJnlLine);
                        // GenJnlPostBatch.Run(GenJnlLine); // AB Auto Posting 180326
                        LineNo += 10000; // Increment Line No. for the next line
                    until StagingDetail.Next() = 0;

                StagingHeader."Doc Created" := true;
                StagingHeader."Doc No." := GenJnlLine."Document No.";
                StagingHeader.Modify();
            end;
        end;

    end;

    procedure CreateGenLocNSame(StagingHeader: Record "Staging_E-mist_Trans_Header")
    var
        StagingDetail: Record "Staging_E-mist_Trans_Detail";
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
        ValidationFailed: Boolean;
        CurrentDate, PostingDateThreshold : Date;
        Narration: Text;
    begin
        // Set Journal Template & Batch

        CurrentDate := WorkDate();
        PostingDateThreshold := CalcDate('-60D', CurrentDate);
        StagingHeader.Reset();
        if StagingHeader."Location Code" <> StagingHeader."Location Code (Recepient)" then begin
            ValidationFailed := false;
            GLEntry.SetCurrentKey("Document No.");
            GLEntry.Reset();
            GLEntry.SetRange("Document No.", StagingHeader."Document No.");
            if GLEntry.FindFirst() then begin
                LogError(StagingHeader, 'Posted Entry already exist');
                ValidationFailed := true;
            end;
            if StagingHeader."Posting Date" < PostingDateThreshold then begin
                LogError(StagingHeader, 'Posting Date is older than 60 days.');
                ValidationFailed := true;
            end;

            if StagingHeader."Location Code" = '' then begin
                LogError(StagingHeader, 'Location Code is required.');
                ValidationFailed := true;
            end;

            if StagingHeader."Location Code (Recepient)" = '' then begin
                LogError(StagingHeader, 'Location Code(Recepient) is required.');
                ValidationFailed := true;
            end;

            if StagingHeader."Location Code (Recepient)" = StagingHeader."Location Code" then begin
                LogError(StagingHeader, 'Location Code(Recepient) Should not be same as Location code');
                ValidationFailed := true;
            end;

            if ValidationFailed then
                SkipCurrentRecord(StagingHeader)
            else begin
                GenJnlLine.Reset();
                GenJnlLine.SetRange("Journal Template Name", 'GENERAL');
                GenJnlLine.SetRange("Journal Batch Name", 'E-MIST');
                if GenJnlLine.FindLast() then
                    LineNo := GenJnlLine."Line No." + 10000
                else
                    LineNo := 10000;

                GenJnlTemplate := 'GENERAL';
                GenJnlBatchName := 'E-MIST';
                // 🔹 **Insert a Single General Journal Line**
                StagingDetail.Reset();
                StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");
                if StagingDetail.FindSet() then
                    repeat
                        Clear(MonthCode);
                        Clear(Year);
                        EmistSetup.Reset();
                        EmistSetup.SetRange(DocType, StagingDetail.DocumentType);
                        EmistSetup.SetRange(ISIBTGL, true);
                        if not EmistSetup.FindFirst() then begin
                            LogError(StagingHeader, 'No G/L Account found');
                            ValidationFailed := true
                        end else
                            GlAccount := EmistSetup."G/L Accounts";
                        GlAccountDeb := EmistSetup."G/L Accounts Deb";


                        // 🔹 **Insert Journal Line Per Staging Line**
                        GenJnlLine.Init();
                        GenJnlLine."Journal Template Name" := GenJnlTemplate;
                        GenJnlLine."Journal Batch Name" := GenJnlBatchName;
                        GenJnlLine."Line No." := LineNo;
                        GenJnlLine.Validate("Posting Date", StagingHeader."Posting Date");

                        GetMonthName(Date2DMY(GenJnlLine."Posting Date", 2));
                        Year := Date2DMY(GenJnlLine."Posting Date", 3);

                        GenJnlLine.Validate("Document Type", GenJnlLine."Document Type"::Payment);
                        GenJnlLine.Validate("Document No.", StagingHeader."Document No.");
                        GenJnlLine.Validate("Account Type", GenJnlLine."Account Type"::"G/L Account");
                        GenJnlLine.Validate("Account No.", GlAccountDeb);
                        GenJnlLine.Validate(Amount, StagingHeader.Amount); // Line-Level Amount
                        GenJnlLine.Validate("Bal. Account Type", GenJnlLine."Bal. Account Type"::"G/L Account");
                        GenJnlLine.Validate("Bal. Account No.", GlAccount);
                        GenJnlLine.Validate("Location Code", StagingHeader."Location Code");// Fixed G/L Account for IBT
                        GenJnlLine."Loc Rec" := StagingHeader."Location Code (Recepient)";
                        GenJnlLine.IsGen := true;
                        GenJnlLine.Validate("Integrated Mst", true);
                        GenJnlLine."Doc Type" := StagingDetail.DocumentType;
                        GenJnlLine.Insert();
                        GenJnlLine.Validate("Shortcut Dimension 1 Code", StagingHeader."Location Code");
                        GenJnlLine.Validate("Shortcut Dimension 2 Code", (MonthCode + '-' + Format(Year)));
                        GenJnlLine.Modify();
                        Narration := 'WHEN DEBIT ADVICE ACCEPTED - ' + StagingHeader."Doc No." + '(Mist Bill No.' + StagingHeader."Document No." + ')-Vehicle No.' + StagingHeader."Vehicle No.";
                        CreateNarration(Narration, GenJnlLine);
                        LineNo += 10000; // Increment Line No. for the next line
                    until StagingDetail.Next() = 0;

                StagingHeader."Doc Created" := true;
                StagingHeader."Doc No." := GenJnlLine."Document No.";
                StagingHeader.Modify();
            end;
        end;

    end;

    procedure CreateNarration(Narration: Text; GenJournalLine: Record "Gen. Journal Line")
    var
        myInt: Integer;
        GenJournalNarration: Record "Gen. Journal Narration";
        GenJournalNarration2: Record "Gen. Journal Narration";

    begin
        if Narration <> '' then begin
            GenJournalNarration2.SetRange("Journal Batch Name", GenJournalLine."Journal Batch Name");
            GenJournalNarration2.SetRange("Journal Template Name", GenJournalLine."Journal Template Name");
            GenJournalNarration2.SetRange("Document No.", GenJournalLine."Document No.");
            GenJournalNarration2.SetRange("Gen. Journal Line No.", 0);
            if not GenJournalNarration2.FindFirst() then begin
                GenJournalNarration.Init();
                GenJournalNarration."Journal Template Name" := GenJournalLine."Journal Template Name";
                GenJournalNarration."Journal Batch Name" := GenJournalLine."Journal Batch Name";
                GenJournalNarration."Document No." := GenJournalLine."Document No.";
                GenJournalNarration."Gen. Journal Line No." := 0;
                GenJournalNarration.Narration := Narration;
                GenJournalNarration."Line No." := 10000;
                GenJournalNarration.Insert();
            end;
        end;
    end;

    procedure CreateGen620A(StagingHeader: Record "Staging_E-mist_Trans_Header")
    var
        StagingDetail: Record "Staging_E-mist_Trans_Detail";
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
        ValidationFailed: Boolean;
        CurrentDate, PostingDateThreshold : Date;
        Narration: Text;
    begin
        // Set Journal Template & Batch

        CurrentDate := WorkDate;
        PostingDateThreshold := CalcDate('-60D', CurrentDate);

        if StagingHeader."Location Code" <> StagingHeader."Location Code (Recepient)" then begin
            ValidationFailed := false;

            GLEntry.SetCurrentKey("Document No.");
            GLEntry.Reset();
            GLEntry.SetRange("Document No.", StagingHeader."Document No.");
            if GLEntry.FindFirst() then begin
                LogError(StagingHeader, 'Posted Entry already exist');
                ValidationFailed := true;
            end;

            if StagingHeader."Posting Date" < PostingDateThreshold then begin
                LogError(StagingHeader, 'Posting Date is older than 60 days.');
                ValidationFailed := true;
            end;

            if StagingHeader."Location Code" = '' then begin
                LogError(StagingHeader, 'Location Code is required.');
                ValidationFailed := true;
            end;
            // ✅ 3. Validate Vendor Invoice No.
            if StagingHeader."Location Code (Recepient)" = '' then begin
                LogError(StagingHeader, 'Location Code(Recepient) is required.');
                ValidationFailed := true;
            end;
            // ✅ 3. Validate Vendor Invoice No.
            if StagingHeader."Location Code (Recepient)" = StagingHeader."Location Code" then begin
                LogError(StagingHeader, 'Location Code(Recepient) Should not be same as Location code');
                ValidationFailed := true;
            end;

            if ValidationFailed then
                SkipCurrentRecord(StagingHeader)
            else begin
                GenJnlLine.Reset();
                GenJnlLine.SetRange("Journal Template Name", 'GENERAL');
                GenJnlLine.SetRange("Journal Batch Name", 'E-MIST');
                if GenJnlLine.FindLast() then
                    LineNo := GenJnlLine."Line No." + 10000
                else
                    LineNo := 10000;

                GenJnlTemplate := 'GENERAL';
                GenJnlBatchName := 'E-MIST';
                // 🔹 **Insert a Single General Journal Line**
                StagingDetail.Reset();
                StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");
                if StagingDetail.FindSet() then
                    repeat
                        Clear(MonthCode);
                        Clear(Year);
                        EmistSetup.Reset();
                        EmistSetup.SetRange(DocType, StagingDetail.DocumentType);
                        EmistSetup.SetRange(ISIBTGL, true);
                        if not EmistSetup.FindFirst() then begin
                            LogError(StagingHeader, 'No G/L Account found');
                            ValidationFailed := true
                        end else
                            GlAccount := EmistSetup."G/L Accounts";
                        GlAccountDeb := EmistSetup."G/L Accounts Deb";
                        // 🔹 **Insert Journal Line Per Staging Line**
                        GenJnlLine.Init();
                        GenJnlLine."Journal Template Name" := GenJnlTemplate;
                        GenJnlLine."Journal Batch Name" := GenJnlBatchName;
                        GenJnlLine."Line No." := LineNo;
                        GenJnlLine.Validate("Posting Date", StagingHeader."Posting Date");
                        GetMonthName(Date2DMY(GenJnlLine."Posting Date", 2));
                        Year := Date2DMY(GenJnlLine."Posting Date", 3);

                        GenJnlLine.Validate("Document Type", GenJnlLine."Document Type"::Payment);
                        GenJnlLine.Validate("Document No.", StagingHeader."Document No.");
                        GenJnlLine.Validate("Account Type", GenJnlLine."Account Type"::"G/L Account");
                        GenJnlLine.Validate("Account No.", GlAccountDeb);
                        GenJnlLine.Validate(Amount, StagingHeader.Amount); // StagingDetail.GSTBaseAmount //AB 150725
                        GenJnlLine.Validate("Bal. Account Type", GenJnlLine."Bal. Account Type"::"G/L Account");
                        GenJnlLine.Validate("Bal. Account No.", GlAccount);
                        GenJnlLine.Validate("Location Code", StagingHeader."Location Code");// Fixed G/L Account for IBT
                        GenJnlLine."Loc Rec" := StagingHeader."Location Code (Recepient)";
                        GenJnlLine.IsGen := true;
                        GenJnlLine.Validate("Integrated Mst", true);
                        GenJnlLine."Doc Type" := StagingDetail.DocumentType;
                        GenJnlLine.Insert();
                        GenJnlLine.Validate("Shortcut Dimension 1 Code", StagingHeader."Location Code");
                        GenJnlLine.Validate("Shortcut Dimension 2 Code", (MonthCode + '-' + Format(Year)));
                        // GenJnlLine.Validate("Vehicle No.", StagingHeader."Vehicle No.");
                        GenJnlLine.Modify();
                        LineNo += 10000; // Increment Line No. for the next line
                    until StagingDetail.Next() = 0;

                StagingHeader."Doc Created" := true;
                StagingHeader."Doc No." := GenJnlLine."Document No.";
                StagingHeader.Modify();
            end;
        end;
        // until StagingHeader.Next() = 0;

    end;

    procedure CreateGenTyreIssue(StagingHeader: Record "Staging_E-mist_Trans_Header")
    var
        StagingDetail: Record "Staging_E-mist_Trans_Detail";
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
        ValidationFailed: Boolean;
        CurrentDate, PostingDateThreshold : Date;
        Narration: Text;
    begin
        // Set Journal Template & Batch

        CurrentDate := WorkDate;
        PostingDateThreshold := CalcDate('-60D', CurrentDate);

        if StagingHeader."Location Code (Recepient)" <> StagingHeader."Location Code" then begin
            ValidationFailed := false;
            // ✅ 1. Validate Posting Date
            GLEntry.SetCurrentKey("Document No.");
            GLEntry.Reset();
            GLEntry.SetRange("Document No.", StagingHeader."Document No.");
            if GLEntry.FindFirst() then begin
                LogError(StagingHeader, 'Posted Entry already exist');
                ValidationFailed := true;
            end;

            if StagingHeader."Posting Date" < PostingDateThreshold then begin
                LogError(StagingHeader, 'Posting Date is older than 60 days.');
                ValidationFailed := true;
            end;

            if StagingHeader."Location Code" = '' then begin
                LogError(StagingHeader, 'Location Code is required.');
                ValidationFailed := true;
            end;
            // ✅ 3. Validate Vendor Invoice No.
            if StagingHeader."Location Code (Recepient)" = '' then begin
                LogError(StagingHeader, 'Location Code(Recepient) is required.');
                ValidationFailed := true;
            end;
            // ✅ 3. Validate Vendor Invoice No.
            if StagingHeader."Location Code (Recepient)" = StagingHeader."Location Code" then begin
                LogError(StagingHeader, 'Location Code(Recepient) Should not be same as Location code');
                ValidationFailed := true;
            end;

            if ValidationFailed then
                SkipCurrentRecord(StagingHeader)
            else begin
                GenJnlLine.Reset();
                GenJnlLine.SetRange("Journal Template Name", 'GENERAL');
                GenJnlLine.SetRange("Journal Batch Name", 'E-MIST');
                if GenJnlLine.FindLast() then
                    LineNo := GenJnlLine."Line No." + 10000
                else
                    LineNo := 10000;

                GenJnlTemplate := 'GENERAL';
                GenJnlBatchName := 'E-MIST';
                // 🔹 **Insert a Single General Journal Line**
                StagingDetail.Reset();
                StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");
                if StagingDetail.FindSet() then
                    repeat
                        Clear(MonthCode);
                        Clear(Year);
                        Narration := '';
                        EmistSetup.Reset();
                        EmistSetup.SetRange(DocType, StagingDetail.DocumentType);
                        if not EmistSetup.FindFirst() then begin
                            LogError(StagingHeader, 'No G/L Account found');
                            ValidationFailed := true
                        end else
                            GlAccount := EmistSetup."G/L Accounts";
                        GlAccountDeb := EmistSetup."G/L Accounts Deb";
                        // 🔹 **Insert Journal Line Per Staging Line**
                        GenJnlLine.Init();
                        GenJnlLine."Journal Template Name" := GenJnlTemplate;
                        GenJnlLine."Journal Batch Name" := GenJnlBatchName;
                        GenJnlLine."Line No." := LineNo;
                        GenJnlLine.Validate("Posting Date", StagingHeader."Posting Date");
                        GetMonthName(Date2DMY(GenJnlLine."Posting Date", 2));
                        Year := Date2DMY(GenJnlLine."Posting Date", 3);
                        GenJnlLine.Validate("Document Type", GenJnlLine."Document Type"::Payment);
                        GenJnlLine.Validate("Document No.", StagingHeader."Document No.");
                        GenJnlLine.Validate("Account Type", GenJnlLine."Account Type"::"G/L Account");
                        GenJnlLine.Validate("Account No.", GlAccountDeb);
                        GenJnlLine.Validate(Amount, StagingHeader.Amount); // Line-Level Amount
                        GenJnlLine.Validate("Bal. Account Type", GenJnlLine."Bal. Account Type"::"G/L Account");
                        GenJnlLine.Validate("Bal. Account No.", GlAccount);
                        GenJnlLine.Validate("Location Code", StagingHeader."Location Code");// Fixed G/L Account for IBT
                        GenJnlLine.IsGen := true;
                        GenJnlLine.Validate("Integrated Mst", true);
                        GenJnlLine."Doc Type" := StagingDetail.DocumentType;
                        GenJnlLine.Insert();
                        GenJnlLine.Validate("Shortcut Dimension 1 Code", StagingHeader."Location Code");
                        GenJnlLine.Validate("Shortcut Dimension 2 Code", (MonthCode + '-' + Format(Year)));
                        //GenJnlLine.Validate("Vehicle No.", StagingHeader."Vehicle No.");
                        GenJnlLine.Modify();
                        // WHEN DEBIT ADVICE ACCEPTED - FLTHYD / AD / 2502563(Mist Bill No.HYDTIS-T-133206) - Vehicle No.NL01AG0180
                        Narration := 'WHEN DEBIT ADVICE ACCEPTED - ' + GenJnlLine."Document No." + '(Mist Bill No.' + StagingHeader."Apply to Doc No." + ') - Vehicle No.' + StagingHeader."Vehicle No.";
                        CreateNarration(Narration, GenJnlLine);
                        LineNo += 10000; // Increment Line No. for the next line
                    until StagingDetail.Next() = 0;

                StagingHeader."Doc Created" := true;
                StagingHeader."Doc No." := GenJnlLine."Document No.";
                StagingHeader.Modify();
            end;
        end;
        // until StagingHeader.Next() = 0;
    end;

    procedure CreateGenTyreIssue588(StagingHeader: Record "Staging_E-mist_Trans_Header")
    var
        StagingDetail: Record "Staging_E-mist_Trans_Detail";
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
        ValidationFailed: Boolean;
        CurrentDate, PostingDateThreshold : Date;
        Narration: Text;
    begin
        // Set Journal Template & Batch

        CurrentDate := WorkDate;
        PostingDateThreshold := CalcDate('-60D', CurrentDate);

        if StagingHeader."Location Code (Recepient)" = StagingHeader."Location Code" then begin
            ValidationFailed := false;

            GLEntry.SetCurrentKey("Document No.");
            GLEntry.Reset();
            GLEntry.SetRange("Document No.", StagingHeader."Document No.");
            if GLEntry.FindFirst() then begin
                LogError(StagingHeader, 'Posted Entry already exist');
                ValidationFailed := true;
            end;

            // ✅ 1. Validate Posting Date
            if StagingHeader."Posting Date" < PostingDateThreshold then begin
                LogError(StagingHeader, 'Posting Date is older than 60 days.');
                ValidationFailed := true;
            end;
            if StagingHeader."Location Code" = '' then begin
                LogError(StagingHeader, 'Location Code is required.');
                ValidationFailed := true;
            end;
            // ✅ 3. Validate Vendor Invoice No.
            if StagingHeader."Location Code (Recepient)" = '' then begin
                LogError(StagingHeader, 'Location Code(Recepient) is required.');
                ValidationFailed := true;
            end;
            // ✅ 3. Validate Vendor Invoice No.
            if StagingHeader."Location Code (Recepient)" <> StagingHeader."Location Code" then begin
                LogError(StagingHeader, 'Location Code(Recepient) Should be same as Location code');
                ValidationFailed := true;
            end;

            if ValidationFailed then
                SkipCurrentRecord(StagingHeader)
            else begin
                GenJnlLine.Reset();
                GenJnlLine.SetRange("Journal Template Name", 'GENERAL');
                GenJnlLine.SetRange("Journal Batch Name", 'E-MIST');
                if GenJnlLine.FindLast() then
                    LineNo := GenJnlLine."Line No." + 10000
                else
                    LineNo := 10000;

                GenJnlTemplate := 'GENERAL';
                GenJnlBatchName := 'E-MIST';
                // 🔹 **Insert a Single General Journal Line**
                StagingDetail.Reset();
                StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");
                if StagingDetail.FindSet() then
                    repeat
                        Clear(MonthCode);
                        Clear(Year);
                        Clear(Narration);
                        EmistSetup.Reset();
                        EmistSetup.SetRange(DocType, StagingDetail.DocumentType);
                        if not EmistSetup.FindFirst() then begin
                            LogError(StagingHeader, 'No G/L Account found');
                            ValidationFailed := true
                        end else
                            GlAccount := EmistSetup."G/L Accounts";
                        GlAccountDeb := EmistSetup."G/L Accounts Exp588";
                        // 🔹 **Insert Journal Line Per Staging Line**
                        GenJnlLine.Init();
                        GenJnlLine."Journal Template Name" := GenJnlTemplate;
                        GenJnlLine."Journal Batch Name" := GenJnlBatchName;
                        GenJnlLine."Line No." := LineNo;
                        GenJnlLine.Validate("Posting Date", StagingHeader."Posting Date");

                        GetMonthName(Date2DMY(GenJnlLine."Posting Date", 2));
                        Year := Date2DMY(GenJnlLine."Posting Date", 3);

                        GenJnlLine.Validate("Document Type", GenJnlLine."Document Type"::Payment);
                        GenJnlLine.Validate("Document No.", StagingHeader."Document No.");
                        GenJnlLine.Validate("Account Type", GenJnlLine."Account Type"::"G/L Account");
                        GenJnlLine.Validate("Account No.", GlAccountDeb);
                        GenJnlLine.Validate(Amount, StagingHeader.Amount); // StagingDetail.GSTBaseAmount // AB 150725
                        GenJnlLine.Validate("Bal. Account Type", GenJnlLine."Bal. Account Type"::"G/L Account");
                        GenJnlLine.Validate("Bal. Account No.", GlAccount);
                        GenJnlLine.Validate("Location Code", StagingHeader."Location Code");// Fixed G/L Account for IBT
                        GenJnlLine.IsGen := true;
                        GenJnlLine.Validate("Integrated Mst", true);
                        GenJnlLine.Insert();
                        GenJnlLine.Validate("Shortcut Dimension 1 Code", StagingHeader."Location Code");
                        GenJnlLine.Validate("Shortcut Dimension 2 Code", (MonthCode + '-' + Format(Year)));
                        //GenJnlLine.Validate("Vehicle No.", StagingHeader."Vehicle No.");
                        GenJnlLine.Modify();
                        Narration := 'Material Issue Ref. No.' + GenJnlLine."Document No." + ' Vehicle No. ' + StagingHeader."Vehicle No.";
                        CreateNarration(Narration, GenJnlLine);
                        LineNo += 10000; // Increment Line No. for the next line
                    until StagingDetail.Next() = 0;

                StagingHeader."Doc Created" := true;
                StagingHeader."Doc No." := GenJnlLine."Document No.";
                StagingHeader.Modify();
            end;
        end;
    end;

    procedure CreateGenBatteryIssue(StagingHeader: Record "Staging_E-mist_Trans_Header")
    var
        StagingDetail: Record "Staging_E-mist_Trans_Detail";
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
        ValidationFailed: Boolean;
        CurrentDate, PostingDateThreshold : Date;
        Narration: Text;
    begin
        // Set Journal Template & Batch

        CurrentDate := WorkDate;
        PostingDateThreshold := CalcDate('-60D', CurrentDate);

        if StagingHeader."Location Code (Recepient)" <> StagingHeader."Location Code" then begin
            ValidationFailed := false;
            GLEntry.SetCurrentKey("Document No.");
            GLEntry.Reset();
            GLEntry.SetRange("Document No.", StagingHeader."Document No.");
            if GLEntry.FindFirst() then begin
                LogError(StagingHeader, 'Posted Entry already exist');
                ValidationFailed := true;
            end;

            // ✅ 1. Validate Posting Date
            if StagingHeader."Posting Date" < PostingDateThreshold then begin
                LogError(StagingHeader, 'Posting Date is older than 60 days.');
                ValidationFailed := true;
            end;

            if StagingHeader."Location Code" = '' then begin
                LogError(StagingHeader, 'Location Code is required.');
                ValidationFailed := true;
            end;
            // ✅ 3. Validate Vendor Invoice No.
            if StagingHeader."Location Code (Recepient)" = '' then begin
                LogError(StagingHeader, 'Location Code(Recepient) is required.');
                ValidationFailed := true;
            end;
            // ✅ 3. Validate Vendor Invoice No.
            if StagingHeader."Location Code (Recepient)" = StagingHeader."Location Code" then begin
                LogError(StagingHeader, 'Location Code(Recepient) Should not be same as Location code');
                ValidationFailed := true;
            end;

            if ValidationFailed then
                SkipCurrentRecord(StagingHeader)
            else begin
                GenJnlLine.Reset();
                GenJnlLine.SetRange("Journal Template Name", 'GENERAL');
                GenJnlLine.SetRange("Journal Batch Name", 'E-MIST');
                if GenJnlLine.FindLast() then
                    LineNo := GenJnlLine."Line No." + 10000
                else
                    LineNo := 10000;

                GenJnlTemplate := 'GENERAL';
                GenJnlBatchName := 'E-MIST';
                // 🔹 **Insert a Single General Journal Line**
                StagingDetail.Reset();
                StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");
                if StagingDetail.FindSet() then
                    repeat
                        Clear(MonthCode);
                        Clear(Year);
                        Clear(Narration);
                        EmistSetup.Reset();
                        EmistSetup.SetRange(DocType, StagingDetail.DocumentType);
                        EmistSetup.SetRange(ISIBTGL, true);
                        if not EmistSetup.FindFirst() then begin
                            LogError(StagingHeader, 'No G/L Account found');
                            ValidationFailed := true
                        end else
                            GlAccount := EmistSetup."G/L Accounts Deb";
                        GlAccountDeb := EmistSetup."G/L Accounts";
                        // 🔹 **Insert Journal Line Per Staging Line**
                        GenJnlLine.Init();
                        GenJnlLine."Journal Template Name" := GenJnlTemplate;
                        GenJnlLine."Journal Batch Name" := GenJnlBatchName;
                        GenJnlLine."Line No." := LineNo;
                        GenJnlLine.Validate("Posting Date", StagingHeader."Posting Date");

                        GetMonthName(Date2DMY(GenJnlLine."Posting Date", 2));
                        Year := Date2DMY(GenJnlLine."Posting Date", 3);

                        GenJnlLine.Validate("Document Type", GenJnlLine."Document Type"::Payment);
                        GenJnlLine.Validate("Document No.", StagingHeader."Document No.");
                        GenJnlLine.Validate("Account Type", GenJnlLine."Account Type"::"G/L Account");
                        GenJnlLine.Validate("Account No.", GlAccount);
                        GenJnlLine.Validate(Amount, StagingDetail.GSTBaseAmount); // Line-Level Amount
                        GenJnlLine.Validate("Bal. Account Type", GenJnlLine."Bal. Account Type"::"G/L Account");
                        GenJnlLine.Validate("Bal. Account No.", GlAccountDeb);
                        GenJnlLine.Validate("Location Code", StagingHeader."Location Code");// Fixed G/L Account for IBT
                        GenJnlLine.IsGen := true;
                        GenJnlLine.Validate("Integrated Mst", true);
                        GenJnlLine.Insert();
                        GenJnlLine.Validate("Shortcut Dimension 1 Code", StagingHeader."Location Code");
                        GenJnlLine.Validate("Shortcut Dimension 2 Code", (MonthCode + '-' + Format(Year)));
                        // GenJnlLine.Validate("Vehicle No.", StagingHeader."Vehicle No.");
                        GenJnlLine.Modify();
                        Narration := 'WHEN DEBIT ADVICE GENERATED - ' + GenJnlLine."Document No." + '(Mist Bill No. ' + StagingHeader."Apply to Doc No." + ') - Vehicle No. ' + StagingHeader."Vehicle No.";
                        CreateNarration(Narration, GenJnlLine);
                        LineNo += 10000; // Increment Line No. for the next line
                    until StagingDetail.Next() = 0;

                StagingHeader."Doc Created" := true;
                StagingHeader."Doc No." := GenJnlLine."Document No.";
                StagingHeader.Modify();
            end;

        end;

    end;

    procedure CreateGenBatteryIssue997(StagingHeader: Record "Staging_E-mist_Trans_Header")
    var
        StagingDetail: Record "Staging_E-mist_Trans_Detail";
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
        ValidationFailed: Boolean;
        CurrentDate, PostingDateThreshold : Date;
        Narration: Text;
    begin
        // Set Journal Template & Batch

        CurrentDate := WorkDate;
        PostingDateThreshold := CalcDate('-60D', CurrentDate);

        if StagingHeader."Location Code (Recepient)" = StagingHeader."Location Code" then begin
            ValidationFailed := false;
            GLEntry.SetCurrentKey("Document No.");
            GLEntry.Reset();
            GLEntry.SetRange("Document No.", StagingHeader."Document No.");
            if GLEntry.FindFirst() then begin
                LogError(StagingHeader, 'Posted Entry already exist');
                ValidationFailed := true;
            end;

            // ✅ 1. Validate Posting Date
            if StagingHeader."Posting Date" < PostingDateThreshold then begin
                LogError(StagingHeader, 'Posting Date is older than 60 days.');
                ValidationFailed := true;
            end;


            // ✅ 3. Validate Vendor Invoice No.
            if StagingHeader."Location Code" = '' then begin
                LogError(StagingHeader, 'Location Code is required.');
                ValidationFailed := true;
            end;
            // ✅ 3. Validate Vendor Invoice No.
            if StagingHeader."Location Code (Recepient)" = '' then begin
                LogError(StagingHeader, 'Location Code(Recepient) is required.');
                ValidationFailed := true;
            end;
            // ✅ 3. Validate Vendor Invoice No.
            if StagingHeader."Location Code (Recepient)" <> StagingHeader."Location Code" then begin
                LogError(StagingHeader, 'Location Code(Recepient) Should  be same as Location code');
                ValidationFailed := true;
            end;

            if ValidationFailed then
                SkipCurrentRecord(StagingHeader)
            else begin
                GenJnlLine.Reset();
                GenJnlLine.SetRange("Journal Template Name", 'GENERAL');
                GenJnlLine.SetRange("Journal Batch Name", 'E-MIST');
                if GenJnlLine.FindLast() then
                    LineNo := GenJnlLine."Line No." + 10000
                else
                    LineNo := 10000;

                GenJnlTemplate := 'GENERAL';
                GenJnlBatchName := 'E-MIST';
                // 🔹 **Insert a Single General Journal Line**
                StagingDetail.Reset();
                StagingDetail.SetRange(DocumentNo, StagingHeader."Document No.");
                if StagingDetail.FindSet() then
                    repeat
                        Clear(MonthCode);
                        Clear(Year);
                        Clear(Narration);
                        EmistSetup.Reset();
                        EmistSetup.SetRange(DocType, StagingDetail.DocumentType);
                        if not EmistSetup.FindFirst() then begin
                            LogError(StagingHeader, 'No G/L Account found');
                            ValidationFailed := true
                        end else
                            GlAccount := EmistSetup."G/L Accounts";
                        GlAccountDeb := EmistSetup."G/L Accounts Exp997";
                        // 🔹 **Insert Journal Line Per Staging Line**
                        GenJnlLine.Init();
                        GenJnlLine."Journal Template Name" := GenJnlTemplate;
                        GenJnlLine."Journal Batch Name" := GenJnlBatchName;
                        GenJnlLine."Line No." := LineNo;
                        GenJnlLine.Validate("Posting Date", StagingHeader."Posting Date");

                        GetMonthName(Date2DMY(GenJnlLine."Posting Date", 2));
                        Year := Date2DMY(GenJnlLine."Posting Date", 3);

                        GenJnlLine.Validate("Document Type", GenJnlLine."Document Type"::Payment);
                        GenJnlLine.Validate("Document No.", StagingHeader."Document No.");
                        GenJnlLine.Validate("Account Type", GenJnlLine."Account Type"::"G/L Account");
                        GenJnlLine.Validate("Account No.", GlAccountDeb);
                        GenJnlLine.Validate(Amount, StagingHeader.Amount); // StagingDetail.GSTBaseAmount // AB 150725
                        GenJnlLine.Validate("Bal. Account Type", GenJnlLine."Bal. Account Type"::"G/L Account");
                        GenJnlLine.Validate("Bal. Account No.", GlAccount);
                        GenJnlLine.Validate("Location Code", StagingHeader."Location Code");// Fixed G/L Account for IBT
                        GenJnlLine.Validate("Integrated Mst", true);
                        // GenJnlLine.Validate("Shortcut Dimension 2 Code", StagingHeader."Dimension 2");
                        GenJnlLine.Insert();
                        GenJnlLine.Validate("Shortcut Dimension 1 Code", StagingHeader."Location Code");
                        GenJnlLine.Validate("Shortcut Dimension 2 Code", (MonthCode + '-' + Format(Year)));
                        //   GenJnlLine.Validate("Vehicle No.", StagingHeader."Vehicle No.");
                        GenJnlLine.Modify();
                        Narration := 'Material Issue Ref. No.' + GenJnlLine."Document No." + ' Vehicle No.' + StagingHeader."Vehicle No.";
                        CreateNarration(Narration, GenJnlLine);
                        LineNo += 10000; // Increment Line No. for the next line
                    until StagingDetail.Next() = 0;

                StagingHeader."Doc Created" := true;
                StagingHeader."Doc No." := GenJnlLine."Document No.";
                StagingHeader.Modify();
            end;
        end;

    end;

    local procedure LogError(var
                                 StagingRecord: Record "Staging_E-mist_Trans_Header";
                                 ErrorMessage: Text)
    begin
        StagingRecord.Error := true;
        StagingRecord."Error Message" := ErrorMessage;
        StagingRecord.Modify();
        COMMIT;
    end;

    local procedure SkipCurrentRecord(var StagingRecord: Record "Staging_E-mist_Trans_Header")
    begin

        exit;
    end;

    procedure GetMonthName(IMonth: Integer)
    begin
        case IMonth of
            1:
                MonthCode := 'JAN';
            2:
                MonthCode := 'FEB';
            3:
                MonthCode := 'MAR';
            4:
                MonthCode := 'APR';
            5:
                MonthCode := 'MAY';
            6:
                MonthCode := 'JUN';
            7:
                MonthCode := 'AUG';
            8:
                MonthCode := 'AUG';
            9:
                MonthCode := 'SEP';
            10:
                MonthCode := 'OCT';
            11:
                MonthCode := 'NOV';
            12:
                MonthCode := 'DEC'
        end;
    end;


}