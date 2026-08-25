Page 50067 "Purchase Requisition"
{
    PageType = Document;
    SourceTable = "Purchase Requisition Header";
    ApplicationArea = ALL;
    //UsageCategory = Lists;

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = IsEditable;
                field("No."; Rec."No.")
                {
                    ApplicationArea = Basic;
                    Editable = false;
                    Enabled = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = Basic;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = Basic;
                }
                field("Purchase Group"; Rec."Purchase Group")
                {
                    ApplicationArea = Basic;
                }
                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = Basic;
                }
                field("Request For"; Rec."Request For")
                {
                    ApplicationArea = Basic;
                }
                field("Approval ID"; Rec."Approval ID")
                {
                    ApplicationArea = Basic;
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = Basic;
                }
                field("Receipt Date"; Rec."Receipt Date")
                {
                    ApplicationArea = Basic;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = Basic;
                }
                field("Order Created On"; Rec."Order Created On")
                {
                    ApplicationArea = Basic;
                }
                field("Quote Created On"; Rec."Quote Created On")
                {
                    ApplicationArea = Basic;
                }
                field(Control1000000012; Rec.Status)
                {
                    ApplicationArea = Basic;
                    Editable = false;
                }
                field(Priority; Rec.Priority)
                {
                    ApplicationArea = Basic;
                }
                field("Requisition Type"; Rec."Requisition Type")
                {
                    ApplicationArea = Basic;
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = Basic;
                }
                field("Remarks 2"; Rec."Remarks 2")
                {
                    ApplicationArea = Basic;
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    ApplicationArea = Basic;
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ApplicationArea = Basic;
                }
                field("Shortcut Dimension 3 Code"; Rec."Shortcut Dimension 3 Code")
                {
                    ApplicationArea = Basic;
                }
                field("Shortcut Dimension 4 Code"; Rec."Shortcut Dimension 4 Code")
                {
                    ApplicationArea = Basic;
                }
                field(Divison; Rec.Divison) { ApplicationArea = all; }
                field(Zone; Rec.Zone) { ApplicationArea = all; }
                field("Budget Type"; Rec."Budget Type")
                {
                    ApplicationArea = Basic;
                }
                field("Total Amount"; Rec."Total Amount")
                {
                    ApplicationArea = Basic;
                    Style = Favorable;
                    StyleExpr = true;
                }

            }

            part(Control1000000021; "Purchase Requisition Subform")
            {
                Caption = 'Lines';
                SubPageLink = "Document No." = field("No.");
                Editable = IsEditable;
            }
        }
    }

    actions
    {
        area(processing)
        {

            group(Approval)
            {
                Caption = 'Approval';
                action("Send For Approval")
                {
                    ApplicationArea = Basic;
                    Caption = 'Send For Approval';
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        lPurReqLine: Record "Purchase Requisition Line";
                        PurReqLine: Record "Purchase Requisition Line";
                        PurReLine: Record "Purchase Requisition Line";
                        Glbudget: Record "G/L Budget Entry";
                        GlbudgetEntryList: page "G/L Budget Entries";
                        RemaningAmt: Decimal;
                        GLAccountNo: Code[20];
                        FixedAsset: Record "Fixed Asset";
                        FAPostingGrop: Record "FA Posting Group";
                    begin
                        if Rec."Budget Type" = Rec."Budget Type"::"Non Budgeted" then begin
                            PurReLine.Reset();
                            PurReLine.SetRange("Document No.", Rec."No.");
                            if PurReLine.FindFirst() then
                                if PurReLine.Type = PurReLine.Type::"G/L Account" then
                                    PurReLine.TestField("Budget Name");
                        end;
                        // IF (Rec."Budget Type" = Rec."Budget Type"::Budgeted) THEN BEGIN

                        //     Glbudget.RESET();
                        //     Glbudget.SETRANGE("G/L Account No.", lPurReqLine."No.");
                        //     Glbudget.SETRANGE("Global Dimension 1 Code", Rec."Shortcut Dimension 1 Code");
                        //     Glbudget.SETRANGE("Global Dimension 2 Code", Rec."Shortcut Dimension 2 Code");
                        //     Glbudget.SETRANGE("Budget Dimension 1 Code", Rec."Shortcut Dimension 3 Code");
                        //     // Glbudget.SETRANGE("Purchase Group", Rec."Purchase Group");
                        //     Glbudget.SETRANGE(Date, CALCDATE('<-CM>', Rec."Document Date"), CALCDATE('<CM>', Rec."Document Date"));
                        //     IF NOT Glbudget.FINDFIRST() THEN
                        //         ERROR('Budget not defiend');
                        // END;

                        Rec.TestField("Shortcut Dimension 1 Code");
                        Rec.TestField("Shortcut Dimension 2 Code");
                        Rec.TestField("Shortcut Dimension 3 Code");
                        Rec.TestField("Shortcut Dimension 4 Code");
                        Rec.TestField(Divison);
                        Rec.TestField(Zone);
                        //++12-04-2023
                        lPurReqLine.Reset;
                        lPurReqLine.SetRange("Document No.", Rec."No.");
                        lPurReqLine.SetRange(Reimbursable, lPurReqLine.Reimbursable::" ");
                        if lPurReqLine.FindFirst then
                            Error('Please fill Reimbursable value Yes or No on Line No. %1 %2', lPurReqLine."No.", lPurReqLine."Line No.");

                        //--12-04-2023
                        //if not (Rec."Budget Type" = Rec."Budget Type"::"Non Budgeted") then begin
                        //  Rec.CheckBudget(Rec);
                        // end; //02-03-2023

                        // Rec.TestField(Status, Status::Open); //02-03-2023
                        if Rec."Budget Type" = Rec."Budget Type"::"Non-budgeted Reimbursable" then begin
                            PurReqLine.SetRange("Document No.", Rec."No.");
                            if PurReqLine.FindSet() then
                                repeat
                                    PurReqLine.TestField(PurReqLine."Customer No.");
                                until PurReqLine.Next() = 0;
                        end;

                        lPurReqLine.Reset;
                        lPurReqLine.SetRange("Document No.", Rec."No.");
                        if lPurReqLine.FindFirst then
                            repeat
                                GLAccountNo := '';
                                case lPurReqLine.Type of
                                    lPurReqLine.Type::"G/L Account":
                                        GLAccountNo := lPurReqLine."No.";
                                    lPurReqLine.Type::"Fixed Asset":
                                        begin
                                            FixedAsset.Get(lPurReqLine."No.");
                                            FAPostingGrop.Get(FixedAsset."FA Posting Group");
                                            GLAccountNo := FAPostingGrop."Acquisition Cost Account";
                                        end;
                                end;
                                IF (Rec."Budget Type" <> Rec."Budget Type"::"Non Budgeted") AND (Rec."Budget Type" <> Rec."Budget Type"::"Non-budgeted Reimbursable") THEN BEGIN
                                    Glbudget.RESET();
                                    Glbudget.SETRANGE("G/L Account No.", GLAccountNo);
                                    Glbudget.SETRANGE("Global Dimension 1 Code", Rec."Shortcut Dimension 1 Code");
                                    Glbudget.SETRANGE("Global Dimension 2 Code", Rec."Shortcut Dimension 2 Code");
                                    Glbudget.SETRANGE("Budget Dimension 1 Code", Rec."Shortcut Dimension 3 Code");
                                    // Glbudget.SETRANGE("Purchase Group", Rec."Purchase Group");
                                    Glbudget.SETRANGE(Date, CALCDATE('<-CM>', Rec."Document Date"), CALCDATE('<CM>', Rec."Document Date"));
                                    IF NOT Glbudget.FINDFIRST() THEN
                                        ERROR('Budget not defiend');
                                END;
                                IF lPurReqLine.Reimbursable = lPurReqLine.Reimbursable::Yes THEN
                                    lPurReqLine.TESTFIELD("Customer No.");
                                IF Rec."Budget Type" = Rec."Budget Type"::Budgeted THEN BEGIN
                                    Glbudget.SETRANGE("G/L Account No.", GLAccountNo);
                                    Glbudget.SETRANGE("Global Dimension 1 Code", Rec."Shortcut Dimension 1 Code");
                                    Glbudget.SETRANGE("Global Dimension 2 Code", Rec."Shortcut Dimension 2 Code");
                                    Glbudget.SETRANGE("Budget Dimension 1 Code", Rec."Shortcut Dimension 3 Code");
                                    // Glbudget.SETRANGE("Purchase Group", Rec."Purchase Group");
                                    Glbudget.SETRANGE(Date, CALCDATE('<-CM>', Rec."Document Date"), CALCDATE('<CM>', Rec."Document Date"));
                                    IF Glbudget.FINDFIRST() THEN BEGIN
                                        GlbudgetEntryList.GetBudgetAmount(Glbudget);
                                        IF GlbudgetEntryList.GetRemanigAmount() < lPurReqLine.Amount THEN
                                            ERROR('Budget Exceed');
                                    END;
                                END;
                                IF Rec."Budget Type" = Rec."Budget Type"::"Over Budgeted" THEN BEGIN
                                    Glbudget.Reset();
                                    Glbudget.SETRANGE("G/L Account No.", GLAccountNo);
                                    Glbudget.SETRANGE("Global Dimension 1 Code", Rec."Shortcut Dimension 1 Code");
                                    Glbudget.SETRANGE("Global Dimension 2 Code", Rec."Shortcut Dimension 2 Code");
                                    Glbudget.SETRANGE("Budget Dimension 1 Code", Rec."Shortcut Dimension 3 Code");
                                    Glbudget.SetRange("Budget Name", lPurReqLine."Budget Name");
                                    // Glbudget.SETRANGE("Purchase Group", Rec."Purchase Group");
                                    // Glbudget.SETRANGE(Date, CALCDATE('<-CM>', Rec."Document Date"), CALCDATE('<CM>', Rec."Document Date"));
                                    IF Glbudget.FINDFIRST() THEN BEGIN
                                        GlbudgetEntryList.GetBudgetAmount(Glbudget);
                                        RemaningAmt := GlbudgetEntryList.GetRemanigAmount();
                                        IF GlbudgetEntryList.GetRemanigAmount() > lPurReqLine.Amount THEN
                                            ERROR('Budget alreday have amount do not need to create over budget');
                                    END;
                                END;
                            until lPurReqLine.Next() = 0;

                        //For Over Budet Amount


                        if Rec.Status = Rec.Status::Open then begin
                            if ApprovalMgmt.CheckDocumentHeaderApprovalsWorkflowEnabled(Rec) then
                                ApprovalMgmt.OnSendDocumentHeaderDocForApproval(Rec);
                        end;
                        if Rec.Status = Rec.Status::Open then
                            InsertGLBudgetPreEntry();


                        //Approval
                        CurrPage.Update(true);
                        if Rec.Status = Rec.Status::Released then begin
                            OverBudget;
                        end else
                            exit;
                    end;
                }
                action("Cancel Approval")
                {
                    ApplicationArea = Basic;
                    Caption = 'Cancel Approval';
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        ApprovalMgmt.OnCancelDocumentHeaderApprovalRequest(Rec);
                        DeleteGLBudgetEnrty;
                        Message('Cancel Approval');
                    end;
                }
                action("View Approval Comments")
                {
                    Caption = 'View Approval Comments';
                    ApplicationArea = All;
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;
                    trigger OnAction()
                    var
                        ApprovalCommentLine: Record "Approval Comment Line";
                    begin
                        ApprovalCommentLine.Reset();
                        // ApprovalCommentLine.SetRange("Document No.", Rec."No.");
                        ApprovalCommentLine.SetRange("Record ID to Approve", Rec.RecordId);
                        //ApprovalCommentLine.SetRange("User ID", Rec."Approver ID");
                        ApprovalCommentLine.SetRange("Table ID", 50053);
                        PAGE.RunModal(PAGE::"Approval Comments", ApprovalCommentLine);
                    end;
                }
            }
            group(Status)
            {
                Caption = 'Status';
                action(Release)
                {
                    ApplicationArea = Basic;
                    Caption = 'Release';
                    Image = ReleaseDoc;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        PurReLine: Record "Purchase Requisition Line";
                    begin
                        //++08-04-2023
                        if UserSetup.Get(UserId) then
                            UserSetup.TestField("Req Budget Approval Admin", true);
                        //--08-04-2023
                        Rec.TestField("Shortcut Dimension 1 Code");
                        //Rec.TestField("Shortcut Dimension 2 Code");
                        if Rec.Status = Rec.Status::"Pending Approval" then
                            Error('You can not Relase when status is Pending For Approval');
                        //->Workflow
                        // if ApprovalMgmt.IsDocumentHeaderApprovalsWorkflowEnabled(Rec) then
                        Error(PurchPrePostCheckErr, Rec."No.");
                        //->Workflow

                        IF Rec.Status = Rec.Status::"Pending Approval" THEN//KPPL-S-2401108
                            ERROR(Text002);//KPPL-S-2401108

                        Rec.Status := Rec.Status::Released;
                        Rec.MODIFY;
                        InsertGLBudgetPreEntry();
                    end;
                }
                action(ReOpen)
                {
                    ApplicationArea = Basic;
                    Caption = 'ReOpen';
                    Image = ReOpen;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        Rec.Status := Rec.Status::Open;
                        Rec.Modify;
                        // CurrPage.Update(false);
                        DeleteGLBudgetEnrty;
                    end;
                }
            }
        }
        area(reporting)
        {
            group(Reports)
            {
                Caption = 'Reports';
                action("Quotation Comparision")
                {
                    ApplicationArea = Basic;
                    Caption = 'Quotation Comparision';
                    Image = CompareCost;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        lPurReqHeader: Record "Purchase Requisition Header";
                    begin
                        lPurReqHeader.Reset;
                        lPurReqHeader.SetRange("No.", Rec."No.");
                        if lPurReqHeader.FindFirst then
                            Report.RunModal(50056, true, false, lPurReqHeader);
                    end;
                }
            }
        }

    }
    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        // Rec."Document Type" := Rec."Document Type"::"Purchase Request";

        UpdateControls;
    end;

    trigger OnAfterGetCurrRecord()
    begin
        if Rec.Status = Rec.Status::Released then
            IsEditable := false
        else
            IsEditable := true;
    end;

    procedure UpdateControls()
    begin
        NoEditable := Rec.Status = Rec.Status::Open;
        RequestDepartmentEditable := Rec.Status = Rec.Status::Open;
        RequestDateEditable := Rec.Status = Rec.Status::Open;
        ExpectedDateEditable := Rec.Status = Rec.Status::Open;
        RequestedByEditable := Rec.Status = Rec.Status::Open;
        DetailedDescriptionEditable := Rec.Status = Rec.Status::Open;
        TestingRequestEditable := Rec.Status = Rec.Status::Open;
        PurposeEditable := Rec.Status = Rec.Status::Open;
        DocLineEditable := Rec.Status = Rec.Status::Open;
        // CompleteDateEditable := Rec."Complete Date" = 0D;
        PurchaserCommentEditable := Rec.Status = Rec.Status::Open;
        StaffCodeEditable := Rec.Status = Rec.Status::Open;
        StaffNameEditable := Rec.Status = Rec.Status::Open;
        CurrencyCodeEditable := Rec.Status = Rec.Status::Open;
    end;

    local procedure InsertGLBudgetPreEntry()
    var
        RecRemaningAmtGL: Record "Remaing Amount For GL";
        PurReqLine: Record "Purchase Requisition Line";
        GLAccount: Record "G/L Account";
        GLAccountNo: Code[20];
        FixedAsset: Record "Fixed Asset";
        FAPostingGrop: Record "FA Posting Group";
    begin
        PurReqLine.SetRange("Document No.", Rec."No.");
        // PurReqLine.SetRange(Type, PurReqLine.Type::"G/L Account");
        // PurReqLine.SetRange(Reimbursable, PurReqLine.Reimbursable::No);
        // PurReqLine.SetRange(Status, PurReqLine.Status::Open);
        if PurReqLine.FindFirst() then
            repeat
                case PurReqLine.Type of
                    PurReqLine.Type::"G/L Account":
                        GLAccountNo := PurReqLine."No.";
                    PurReqLine.Type::"Fixed Asset":
                        begin
                            FixedAsset.Get(PurReqLine."No.");
                            FAPostingGrop.Get(FixedAsset."FA Posting Group");
                            GLAccountNo := FAPostingGrop."Acquisition Cost Account";
                        end;
                end;

                if GLAccount.Get(GLAccountNo) and not GLAccount."Exclude From Approval" then begin
                    RecRemaningAmtGL.SetRange("Document Type", RecRemaningAmtGL."Document Type"::Requistion);
                    RecRemaningAmtGL.SetRange("Document No.", PurReqLine."Document No.");
                    RecRemaningAmtGL.SetRange("Line No.", PurReqLine."Line No.");
                    if not RecRemaningAmtGL.FindFirst() then begin
                        RecRemaningAmtGL.Init();
                        RecRemaningAmtGL."Document Type" := RecRemaningAmtGL."Document Type"::Requistion;
                        RecRemaningAmtGL."Document No." := PurReqLine."Document No.";
                        RecRemaningAmtGL."Line No." := PurReqLine."Line No.";
                        RecRemaningAmtGL."Gl No." := GLAccountNo;
                        RecRemaningAmtGL.Description := PurReqLine.Description;
                        RecRemaningAmtGL.Quantity := PurReqLine.Quantity;
                        RecRemaningAmtGL.Amount := PurReqLine.Amount;
                        RecRemaningAmtGL."Posting Date" := rec."Document Date";
                        RecRemaningAmtGL."Shortcut Dimension Code 1" := PurReqLine."Shortcut Dimension 1 Code";
                        RecRemaningAmtGL."Shortcut Dimension Code 2" := PurReqLine."Shortcut Dimension 2 Code";
                        RecRemaningAmtGL."Shortcut Dimension Code 3" := Rec."Shortcut Dimension 3 Code";
                        RecRemaningAmtGL."Budget Type" := Format(Rec."Budget Type");
                        RecRemaningAmtGL.Insert();
                    end
                    else begin
                        RecRemaningAmtGL."Gl No." := GLAccountNo;
                        RecRemaningAmtGL.Description := PurReqLine.Description;
                        RecRemaningAmtGL.Quantity := PurReqLine.Quantity;
                        RecRemaningAmtGL.Amount := PurReqLine.Amount;
                        RecRemaningAmtGL."Posting Date" := rec."Document Date";
                        RecRemaningAmtGL."Shortcut Dimension Code 1" := PurReqLine."Shortcut Dimension 1 Code";
                        RecRemaningAmtGL."Shortcut Dimension Code 2" := PurReqLine."Shortcut Dimension 2 Code";
                        RecRemaningAmtGL."Shortcut Dimension Code 3" := Rec."Shortcut Dimension 3 Code";
                        RecRemaningAmtGL."Budget Type" := Format(Rec."Budget Type");
                        RecRemaningAmtGL.Modify();
                    end;
                end;
            until PurReqLine.Next() = 0;
    end;

    procedure OverBudget()
    var
        //Over budegt 
        GLBudgetEntry: Record "G/L Budget Entry";
        NewBudgetEntry: Record "G/L Budget Entry";
        PurchaseReqLine: Record "Purchase Requisition Line";
        OverdueAmount: Decimal;
        BudgetAmount: Decimal;
        AppliedAmount: Decimal;
        IsBudgetFound: Boolean;
        LastEntryNo: Integer;
        GLBudgetEntryLE: Record "G/L Budget Entry";
        GlbudgetEntryList: page "G/L Budget Entries";
        GLAccountNo: Code[20];
        FixedAsset: Record "Fixed Asset";
        FAPostingGrop: Record "FA Posting Group";
    begin
        PurchaseReqLine.Reset;
        PurchaseReqLine.SetRange("Document No.", Rec."No.");
        if PurchaseReqLine.FindFirst then
            repeat
                if Rec."Budget Type" = Rec."Budget Type"::"Over Budgeted" then begin
                    Clear(GLAccountNo);
                    case PurchaseReqLine.Type of
                        PurchaseReqLine.Type::"G/L Account":
                            GLAccountNo := PurchaseReqLine."No.";
                        PurchaseReqLine.Type::"Fixed Asset":
                            begin
                                FixedAsset.Get(PurchaseReqLine."No.");
                                FAPostingGrop.Get(FixedAsset."FA Posting Group");
                                GLAccountNo := FAPostingGrop."Acquisition Cost Account";
                            end;
                    end;

                    GLBudgetEntryLE.Reset();
                    if GLBudgetEntryLE.FindLast() then
                        LastEntryNo := GLBudgetEntryLE."Entry No."
                    else
                        LastEntryNo := 0;
                    GLBudgetEntry.Reset();
                    GLBudgetEntry.SetRange("G/L Account No.", GLAccountNo);
                    GLBudgetEntry.SetRange("Global Dimension 1 Code", Rec."Shortcut Dimension 1 Code");
                    GLBudgetEntry.SetRange("Global Dimension 2 Code", Rec."Shortcut Dimension 2 Code");
                    GLBudgetEntry.SetRange("Budget Dimension 1 Code", Rec."Shortcut Dimension 3 Code");
                    GLBudgetEntry.SetRange(Date, CALCDATE('<-CM>', Rec."Document Date"), CALCDATE('<CM>', Rec."Document Date"));
                    if GLBudgetEntry.FindFirst() then begin
                        GlbudgetEntryList.GetBudgetAmount(GLBudgetEntry);
                        if GlbudgetEntryList.GetRemanigAmount() < PurchaseReqLine.Amount then begin
                            // Insert Overbudget Entry
                            NewBudgetEntry.Init();
                            NewBudgetEntry."Entry No." := LastEntryNo + 1; // Only assign manually if AutoIncrement is NOT enabled
                            NewBudgetEntry.Validate("Budget Name", GLBudgetEntry."Budget Name");
                            NewBudgetEntry.Validate("Global Dimension 1 Code", PurchaseReqLine."Shortcut Dimension 1 Code");
                            NewBudgetEntry.Validate("Global Dimension 2 Code", PurchaseReqLine."Shortcut Dimension 2 Code");
                            NewBudgetEntry.Validate("Budget Dimension 1 Code", Rec."Shortcut Dimension 3 Code");
                            NewBudgetEntry.Validate("G/L Account No.", GLAccountNo);
                            NewBudgetEntry.Validate("Purchase Group", GLBudgetEntry."Purchase Group");
                            NewBudgetEntry."Date" := Rec."Document Date"; // Current date
                            NewBudgetEntry.Description := GLBudgetEntry.Description;
                            NewBudgetEntry."Created By" := GLBudgetEntry."Created By";
                            NewBudgetEntry."Budget Approver ID" := GLBudgetEntry."Budget Approver ID";
                            NewBudgetEntry.Amount := PurchaseReqLine.Amount - GlbudgetEntryList.GetRemanigAmount();
                            //NewBudgetEntry.Amount := PurchaseReqLine.Amount - (GLBudgetEntry.Amount - GlbudgetEntryList.GetUtilizeAmount());
                            NewBudgetEntry."Status" := NewBudgetEntry."Status"::Released; // Set status to Released                                                                      // Insert the New Entry
                            NewBudgetEntry.Insert();
                            Message('Overbudget amount of %1 has been recorded with Released status.', NewBudgetEntry.Amount);
                        end;
                    end;
                end;
            until PurchaseReqLine.Next() = 0;
    end;

    local procedure DeleteGLBudgetEnrty()
    var
        myInt: Integer;
        RecRemaningAmtGL: Record "Remaing Amount For GL";
        PurReqLine: Record "Purchase Requisition Line";
    begin
        PurReqLine.SetRange("Document No.", Rec."No.");
        PurReqLine.SetRange(Type, PurReqLine.Type::"G/L Account");
        if PurReqLine.FindSet() then
            repeat
                RecRemaningAmtGL.SetRange("Document Type", RecRemaningAmtGL."Document Type"::Requistion);
                RecRemaningAmtGL.SetRange("Document No.", PurReqLine."Document No.");
                RecRemaningAmtGL.SetRange("Line No.", PurReqLine."Line No.");
                RecRemaningAmtGL.DeleteAll();
            until PurReqLine.Next() = 0;
    end;

    procedure OnApproveApprovalRequest(var ApprovalEntry: Record "Approval Entry")
    var
        ApprovalEntryNew: Record "Approval Entry";
        RecRef: RecordRef;
        Purreq: Record "Purchase Requisition Header";
    begin
        if (ApprovalEntry.Status = ApprovalEntry.Status::Approved) AND (ApprovalEntry."Table ID" = 50053) then begin
            ApprovalEntryNew.Reset();
            ApprovalEntryNew.SetCurrentKey("Entry No.");
            ApprovalEntryNew.SetRange("Table ID", ApprovalEntry."Table ID");
            ApprovalEntryNew.SetRange("Record ID to Approve", ApprovalEntry."Record ID to Approve");

            if ApprovalEntryNew.FindLast() then begin
                if ApprovalEntryNew.Status = ApprovalEntryNew.Status::Approved then begin
                    if RecRef.Get(ApprovalEntryNew."Record ID to Approve") then begin
                        // Assign RecRef to GlBudget correctly
                        if Purreq.Get(ApprovalEntryNew."Record ID to Approve") then begin
                            Purreq."Approval ID" := ApprovalEntryNew."Approver ID";
                            Purreq.Modify(true);
                        end;
                    end;
                end;
            end;
        end;
    end;

    trigger OnOpenPage()
    var
        Rec_Users: Record User;
        ApprovalEntry: Record "Approval Entry";
    begin

        ApprovalEntry.SetRange("Record ID to Approve", Rec.RecordId);
        if ApprovalEntry.FindFirst() then
            OnApproveApprovalRequest(ApprovalEntry);
        //CurrPage.Update();
    end;

    trigger OnAfterGetRecord()
    var
        Rec_Users: Record User;
        ApprovalEntry: Record "Approval Entry";
    begin

        ApprovalEntry.SetRange("Record ID to Approve", Rec.RecordId);
        ApprovalEntry.SetRange("Table ID", 50053);
        if ApprovalEntry.FindFirst() then
            OnApproveApprovalRequest(ApprovalEntry);
        Commit();
    end;

    var
        DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order";
        // AprvlWorkflowMgmt: Codeunit "Approval Workflow Management1";
        Type: Option Requisition,"Purchase Budget","G/L Budget";
        UserSetup: Record "User Setup";
        ApprovalMgmt: Codeunit DocmentWorkflow;
        App: page "Requests to Approve";
        IsEditable: Boolean;
        CompleteDateEditable: Boolean;
        NoEditable: Boolean;
        RequestDepartmentEditable: Boolean;
        RequestDateEditable: Boolean;
        ExpectedDateEditable: Boolean;
        RequestedByEditable: Boolean;
        DetailedDescriptionEditable: Boolean;
        TestingRequestEditable: Boolean;
        PurposeEditable: Boolean;
        DocLineEditable: Boolean;
        PurchaserCommentEditable: Boolean;
        StaffCodeEditable: Boolean;
        StaffNameEditable: Boolean;
        CurrencyCodeEditable: Boolean;
        Text002: Label 'This document can only be released when the approval process is complete.';
        PurchPrePostCheckErr: Label 'Purchase %1 %2 must be approved and released before you can perform this action.', Comment = '%1=document type, %2=document no., e.g. Purchase Order 321 must be approved...';
        ApprovalEntries: Page "Requests to Approve";
}


