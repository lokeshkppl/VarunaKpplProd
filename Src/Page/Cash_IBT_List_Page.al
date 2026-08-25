page 50152 CashIBTlist
{
    PageType = List;
    Caption = 'Pending Inter Branch Cash';
    ApplicationArea = All;
    UsageCategory = Lists;
    // CardPageId = "Inter Branch Cash Transaction";
    SourceTable = CashIBTHeader;
    SourceTableView = where("Payment Released" = const(TRUE));

    layout
    {
        area(Content)
        {
            repeater("Transfer Details")
            {
                field("From Location Code"; Rec."From Location Code")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("To Location Code"; Rec."To Location Code")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Payment Released"; Rec."Payment Released")

                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Payment Recieved"; Rec."Payment Recieved")
                {
                    ApplicationArea = all;
                    trigger OnValidate()
                    var
                        MyRec: Record CashIBTHeader;
                        Location: Record Location;
                        GlEntry: Record "G/L Entry";
                        GlAccount: Record "G/L Account";
                        CashIBIT: Record CashIBTHeader;
                        CashIBTHeader: Record CashIBTHeader;
                    begin
                        rec.TestField(Reject, false);

                        rec.TestField(rec."Payment Released", true);

                        if not rec."Payment Recieved" then
                            Error('Payment already received for Amount %1', Rec.Amount);

                        MyRec.Reset();
                        MyRec.SetRange("Payment Released", true); // Optional filter
                        MyRec.SetRange("Payment Recieved", false);
                        MyRec.SetRange(Reject, false);
                        MyRec.SetFilter(SystemCreatedAt, '<%1', Rec.SystemCreatedAt);
                        if MyRec.FindFirst() then
                            Error('You can only select the earliest entry. An earlier line is already Available.');
                        Location.Get(Rec."From Location Code");
                        Location.TestField("Petty Cash G/L Account No.");
                        if GlAccount.Get(Location."Petty Cash G/L Account No.") then begin
                            GlEntry.Reset();
                            GlEntry.SetCurrentKey("G/L Account No.", "Global Dimension 1 Code");
                            GlEntry.SetRange("G/L Account No.", GlAccount."No.");
                            GlEntry.SetRange("Global Dimension 1 Code", Rec."From Location Code");
                            GlEntry.CalcSums(Amount);
                            CashIBIT.Reset();
                            CashIBIT.SetRange("From Location Code", Rec."From Location Code");
                            CashIBIT.SetFilter("Entry No.", '<>%1', Rec."Entry No.");
                            CashIBIT.SetRange("Payment Recieved", true);
                            CashIBIT.CalcSums(Amount);
                            if Rec.Amount > (GlEntry.Amount + CashIBIT.Amount) then
                                Error('GL Amount is less then current amount');
                        end;

                        CashIBTHeader.Reset();
                        CashIBTHeader.SetRange("Payment Released", true);
                        CashIBTHeader.SetRange("Payment Recieved", false);
                        CashIBTHeader.SetRange(Reject, false);
                        CashIBTHeader.SetRange("From Location Code", Rec."From Location Code");
                        CashIBTHeader.SetRange("To Location Code", Rec."To Location Code");
                        CashIBTHeader.SetFilter("Entry No.", '<>%1', Rec."Entry No.");
                        // Filter for both same and reverse combinations
                        if CashIBTHeader.FindSet() then
                            repeat
                                if ((CashIBTHeader."From Location Code" = Rec."From Location Code") and
                                    (CashIBTHeader."To Location Code" = Rec."To Location Code")) or
                                   ((CashIBTHeader."From Location Code" = Rec."To Location Code") and
                                    (CashIBTHeader."To Location Code" = Rec."From Location Code")) then begin
                                    Error(
                                        'An unposted IBT entry already exists between %1 and %2. Please post or reject the previous entry before creating a new one.',
                                        CashIBTHeader."From Location Code", CashIBTHeader."To Location Code");
                                end;
                            until CashIBTHeader.Next() = 0;
                    end;

                }
                field(Rejected; Rec.Reject)
                {
                    ApplicationArea = all;
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ApplicationArea = all;
                }
            }
        }

    }

    actions
    {
        area(Processing)
        {

            action(Post)
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                Image = Post;

                trigger OnAction()
                var
                    GenJnlLine: Record "Gen. Journal Line";
                    GenJnlTemplate: Record "Gen. Journal Template";
                    GenJnlBatch: Record "Gen. Journal Batch";
                    GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line";
                    GenJnlManagement: Codeunit "Gen. Jnl.-Post Batch";
                    SalesSetup: Record "Sales & Receivables Setup";
                    FromLocation: Record Location;
                    ToLocation: Record Location;
                    LineNo: Integer;
                    PostingDate: Date;
                    DocNo: Code[20];
                    JournalBatchName: Code[10];
                    JournalBatch: Record "Gen. Journal Batch";
                    NoSeriesMgt: Codeunit "No. Series";
                    SeriesCode: Code[20];

                begin

                    if Rec.Posted then
                        Error('This entry has already been posted.');

                    if Rec."Payment Recieved" = false then
                        Error('Please select the "Payment Received" checkbox before posting.');

                    if (Rec."From Location Code" = '') or (Rec."To Location Code" = '') or (Rec.Amount = 0) then
                        Error('From Location, To Location, and Amount fields must be filled.');

                    FromLocation.Get(Rec."From Location Code");
                    ToLocation.Get(Rec."To Location Code");

                    if (FromLocation."Petty Cash G/L Account No." = '') or (ToLocation."Petty Cash G/L Account No." = '') then
                        Error('Petty Cash G/L Account No. must be defined for both From and To locations.');

                    SalesSetup.Get();
                    JournalBatchName := 'IBT CASH';
                    PostingDate := Today;

                    if not GenJnlTemplate.Get('GENERAL') then
                        Error('General Journal Template not found.');

                    GenJnlLine.SetRange("Journal Template Name", 'GENERAL');
                    GenJnlLine.SetRange("Journal Batch Name", JournalBatchName);
                    GenJnlLine.DeleteAll();

                    LineNo := 10000;

                    // Fetch document number from batch no. series
                    if JournalBatch.Get('GENERAL', JournalBatchName) then
                        DocNo := NoSeriesMgt.GetNextNo(JournalBatch."No. Series", PostingDate, true);

                    // ----------------------
                    // Credit Entry - From Location
                    // ----------------------
                    GenJnlLine.Init();
                    GenJnlLine."Journal Template Name" := 'GENERAL';
                    GenJnlLine.Validate("Journal Batch Name", JournalBatchName);
                    GenJnlLine.Validate("Line No.", LineNo);
                    GenJnlLine.Validate("Posting Date", PostingDate);
                    GenJnlLine.Validate("Document No.", DocNo);
                    GenJnlLine."Account Type" := GenJnlLine."Account Type"::"G/L Account";
                    GenJnlLine."Source Code" := 'JOURNALV';
                    GenJnlLine.Validate("Account No.", FromLocation."Petty Cash G/L Account No.");
                    GenJnlLine.Validate("Location Code", Rec."From Location Code");
                    GenJnlLine.IBT := true;
                    GenJnlLine.Validate(Amount, -Rec.Amount);
                    GenJnlLine.Validate("Amount (LCY)", -Rec.Amount);
                    GenJnlLine.Insert();
                    GenJnlLine.Validate("Shortcut Dimension 1 Code", Rec."From Location Code");
                    // GenJnlLine.Validate("Division Code", FromLocation."Devision Code");
                    // GenJnlLine.Validate("Zone Code", FromLocation.Zone_ID);
                    GenJnlLine.Validate("Posting No. Series", JournalBatch."Posting No. Series");


                    // ----------------------
                    // Debit Entry - To Location
                    // ----------------------
                    LineNo += 10000;

                    GenJnlLine.Init();
                    GenJnlLine."Journal Template Name" := 'GENERAL';
                    GenJnlLine.Validate("Journal Batch Name", JournalBatchName);
                    GenJnlLine.Validate("Line No.", LineNo);
                    GenJnlLine.Validate("Posting Date", PostingDate);
                    GenJnlLine.Validate("Document No.", DocNo);
                    GenJnlLine."Account Type" := GenJnlLine."Account Type"::"G/L Account";
                    GenJnlLine."Source Code" := 'JOURNALV';
                    GenJnlLine.Validate("Account No.", ToLocation."Petty Cash G/L Account No.");
                    GenJnlLine.Validate("Location Code", Rec."To Location Code");
                    GenJnlLine.IBT := true;
                    GenJnlLine.Validate(Amount, Rec.Amount);
                    GenJnlLine.Validate("Amount (LCY)", Rec.Amount);
                    GenJnlLine.Insert();
                    // GenJnlLine.Validate("Division Code", ToLocation."Devision Code");
                    GenJnlLine.Validate("Shortcut Dimension 1 Code", Rec."From Location Code");
                    // GenJnlLine.Validate("Zone Code", ToLocation.Zone_ID);
                    GenJnlLine.Validate("Posting No. Series", JournalBatch."Posting No. Series");

                    // ----------------------
                    // Post Journal Entries
                    // ----------------------
                    // GenJnlLine.Reset();
                    // GenJnlLine.SetRange("Journal Template Name", 'GENERAL');
                    // GenJnlLine.SetRange("Journal Batch Name", JournalBatchName);

                    // if GenJnlLine.FindSet() then
                    //     repeat
                    //         GenJnlPostLine.RunWithCheck(GenJnlLine);
                    //     until GenJnlLine.Next() = 0;

                    // Mark as posted and refresh


                    Rec.Posted := true;
                    Rec.Modify();
                    Message('Cash IBT of %1 has been successfully posted from %2 to %3.', Rec.Amount, Rec."From Location Code", Rec."To Location Code");

                    Rec.Init();
                    CurrPage.Update(false);

                end;

            }




            action(Postold)
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                Image = Post;
                Visible = false;

                trigger OnAction()
                var
                    GenJnlLine: Record "Gen. Journal Line";
                    GenJnlTemplate: Record "Gen. Journal Template";
                    GenJnlBatch: Record "Gen. Journal Batch";
                    GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line";
                    GenJnlManagement: Codeunit "Gen. Jnl.-Post Batch";
                    SalesSetup: Record "Sales & Receivables Setup";
                    FromLocation: Record Location;
                    ToLocation: Record Location;
                    LineNo: Integer;
                    PostingDate: Date;
                    DocNo: Code[20];
                    JournalBatchName: Code[10];
                    JournalBatch: Record "Gen. Journal Batch";
                    NoSeriesMgt: Codeunit "No. Series";
                    SeriesCode: Code[20];

                begin
                    if rec.Posted then
                        Error('Line Already Posted');

                    // // Validate input
                    // if Rec."From Location Code" = '' or Rec."To Location Code" = '' or Rec.Amount = 0 then
                    //     Error('Please fill in From Location, To Location, and Amount.');
                    if Rec."Payment Recieved" = true then begin

                        // Get Petty Cash GLs
                        FromLocation.Get(Rec."From Location Code");
                        ToLocation.Get(Rec."To Location Code");

                        if (FromLocation."Petty Cash G/L Account No." = '') or (ToLocation."Petty Cash G/L Account No." = '') then
                            Error('Petty Cash GL No. must be defined for both locations.');

                        SalesSetup.Get();
                        JournalBatchName := 'IBT CASH';


                        if not GenJnlTemplate.Get('GENERAL') then
                            Error('GENERAL Journal Template not found.');

                        // if not GenJnlBatch.Get('GENERAL', JournalBatchName) then begin
                        //     GenJnlBatch.Init();
                        //     GenJnlBatch."Journal Template Name" := 'GENERAL';
                        //     GenJnlBatch.Name := JournalBatchName;
                        //     GenJnlBatch.Insert();
                        // end;

                        PostingDate := Today;
                        // DocNo := 'CashIBT' + Format(Rec."Entry No.");

                        GenJnlLine.SetRange("Journal Template Name", 'GENERAL');
                        GenJnlLine.SetRange("Journal Batch Name", JournalBatchName);
                        GenJnlLine.DeleteAll();


                        LineNo := 10000;

                        ////// // Credit - From Location /////////////////////
                        GenJnlLine.Init();
                        GenJnlLine."Journal Template Name" := 'GENERAL';

                        GenJnlLine.Validate("Journal Batch Name", JournalBatchName);


                        //>>Raja 
                        if JournalBatch.Get('GENERAL', JournalBatchName) then begin
                            SeriesCode := JournalBatch."No. Series"; // Get No. Series from the batch
                            DocNo := NoSeriesMgt.GetNextNo(SeriesCode, Today, true); // true = insert
                        end;
                        //<<Raja

                        GenJnlLine.Validate("Line No.", LineNo);

                        GenJnlLine.Validate("Posting Date", PostingDate);

                        GenJnlLine.Validate("Document No.", DocNo);
                        GenJnlLine."Account Type" := GenJnlLine."Account Type"::"G/L Account";
                        GenJnlLine."Source Code" := 'JOURNALV';
                        GenJnlLine.Validate("Account No.", FromLocation."Petty Cash G/L Account No.");

                        GenJnlLine.Validate("Location Code", Rec."From Location Code");
                        GenJnlLine.IBT := true;
                        GenJnlLine.Validate(Amount, -Rec.Amount);

                        GenJnlLine.Validate("Amount (LCY)", -Rec.Amount);
                        GenJnlLine.Validate("Division Code", FromLocation."Devision Code");
                        GenJnlLine.Validate("Zone Code", FromLocation.Zone_ID);
                        // GenJnlLine.Validate(Zone, ToLocation.Zone_ID);
                        // GenJnlLine.Validate(Division, ToLocation."Devision Code");

                        // GenJnlLine."Journal Batch Name" := JournalBatchName;
                        // GenJnlLine."Line No." := LineNo;
                        // GenJnlLine."Posting Date" := PostingDate;
                        // GenJnlLine."Document No." := DocNo;
                        // GenJnlLine."Account Type" := GenJnlLine."Account Type"::"G/L Account";
                        // GenJnlLine."Account No." := FromLocation."Petty Cash G/L Account No.";
                        // GenJnlLine."Location Code" := Rec."From Location Code";
                        // GenJnlLine."Bal. Account Type" := GenJnlLine."Bal. Account Type"::"G/L Account";
                        //  GenJnlLine."Bal. Account No." := ToLocation."Petty Cash G/L Account No.";

                        GenJnlLine.Insert();



                        /// //////// Debit - To Location//////////////////////////
                        LineNo += 10000;
                        GenJnlLine.Init();
                        GenJnlLine."Journal Template Name" := 'GENERAL';
                        GenJnlLine.Validate("Journal Batch Name", JournalBatchName);
                        GenJnlLine."Source Code" := 'JOURNALV';
                        GenJnlLine.Validate("Line No.", LineNo);

                        GenJnlLine.Validate("Posting Date", PostingDate);

                        GenJnlLine.Validate("Document No.", DocNo);
                        GenJnlLine."Account Type" := GenJnlLine."Account Type"::"G/L Account";

                        GenJnlLine.Validate("Account No.", ToLocation."Petty Cash G/L Account No.");

                        GenJnlLine.Validate("Location Code", Rec."To Location Code");
                        GenJnlLine.IBT := true;
                        GenJnlLine.Validate(Amount, Rec.Amount);

                        GenJnlLine.Validate("Amount (LCY)", Rec.Amount);
                        GenJnlLine.Validate("Division Code", ToLocation."Devision Code");
                        GenJnlLine.Validate("Zone Code", ToLocation.Zone_ID);
                        // GenJnlLine.Validate(Zone, ToLocation.Zone_ID);
                        // GenJnlLine.Validate(Division, ToLocation."Devision Code");
                        // //GenJnlLine."Bal. Account Type" := GenJnlLine."Bal. Account Type"::"G/L Account";
                        //  GenJnlLine."Bal. Account No." := FromLocation."Petty Cash G/L Account No.";
                        // GenJnlLine.Amount := Rec.Amount;
                        // GenJnlLine."Journal Batch Name" := JournalBatchName;
                        // GenJnlLine."Line No." := LineNo;
                        // GenJnlLine."Document No." := DocNo;
                        // GenJnlLine."Account No." := ToLocation."Petty Cash G/L Account No.";
                        // GenJnlLine."Location Code":= Rec."To Location Code";
                        // GenJnlLine."Amount (LCY)":= Rec.Amount;

                        // GenJnlLine.
                        GenJnlLine.Insert();


                        // // Post the journal lines
                        // GenJnlLine.Reset();
                        // GenJnlLine.SetRange("Journal Template Name", 'GENERAL');
                        // GenJnlLine.SetRange("Journal Batch Name", JournalBatchName);

                        // if GenJnlLine.FindSet() then
                        //     repeat
                        //         GenJnlPostLine.RunWithCheck(GenJnlLine);
                        //     until GenJnlLine.Next() = 0;



                        Message('Cash IBT of %1 posted between %2 and %3.', Rec.Amount, Rec."From Location Code", Rec."To Location Code");

                        // Clear current form for next entry
                        Rec.Init();
                        CurrPage.Update(false);

                        // Rec.posted := true;
                        // rec.Modify();

                    end else
                        Error('Please Select Payment Recieved Boolean First');
                end;

            }


            action(Reject)
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                Image = Reject;
                trigger OnAction()

                begin
                    Rec.TestField("Payment Recieved", true);

                    if not Confirm('Do You Want to Reject this Paymemt') then
                        exit;

                    rec.Reject := true;
                    rec."Payment Recieved" := false;
                    rec.Modify();
                end;
            }
        }

    }
}