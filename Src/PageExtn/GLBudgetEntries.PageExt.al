pageextension 50207 "G/L Budget Entries PageExt" extends "G/L Budget Entries"
{
    layout
    {
        // Add changes to page layout here
        modify("Global Dimension 1 Code")
        {
            trigger OnAfterValidate()
            var
                Rec_Users: Record User;
            begin
                if Rec_Users.Get(Rec.SystemCreatedBy) then
                    Rec."Created By" := Rec_Users."Full Name";
                CurrPage.Update();
            end;
        }
        addafter(Amount)
        {
            field(UtilisedBudget; UtilisedBudget)
            {
                ApplicationArea = Basic;
                Caption = 'Utilized Budget';
                Style = Favorable;
                StyleExpr = true;
                Editable = false;
                trigger OnDrillDown()
                var
                    RecRemaningAmtGL: Record "Remaing Amount For GL";
                begin
                    RecRemaningAmtGL.SetRange("Gl No.", Rec."G/L Account No.");
                    RecRemaningAmtGL.SetRange("Shortcut Dimension Code 1", Rec."Global Dimension 1 Code");
                    RecRemaningAmtGL.SetRange("Shortcut Dimension Code 2", Rec."Global Dimension 2 Code");
                    RecRemaningAmtGL.SetRange("Shortcut Dimension Code 3", Rec."Budget Dimension 1 Code");
                    //   RecRemaningAmtGL.SetFilter("Posting Date", '<=%1', Rec.Date);
                    Page.Run(Page::"Remaning Amount", RecRemaningAmtGL);
                end;
            }
            field(RemainingBudget; RemainingBudget)
            {
                ApplicationArea = Basic;
                Caption = 'Remaining Budget';
                Style = StrongAccent;
                StyleExpr = true;
                Editable = false;

            }

        }
        addafter("Entry No.")
        {

            field(Status; Rec.Status)
            {
                ApplicationArea = Basic;
                Editable = false;
            }
            field("Purchase Group"; Rec."Purchase Group")
            {
                ApplicationArea = Basic;
            }
            field("Budget Approver ID"; Rec."Budget Approver ID")
            {
                ApplicationArea = Basic;

            }
            field("Version No."; Rec."Version No.")
            {
                ApplicationArea = Basic;
                Style = Unfavorable;
                StyleExpr = true;
                Visible = false;
            }
            field(SystemCreatedBy; Rec.SystemCreatedBy)
            {
                Visible = false;
            }
            field("Created By"; CreatedAT)
            {
                ApplicationArea = all;
            }
            field("Approval Comment"; Rec.GetApprovalComment)
            {
                ApplicationArea = all;
                Visible = true;
            }
            field("Non Budget"; Rec."Non Budget")
            {
                ApplicationArea = all;
                Visible = false;
            }
            field("Over Budget"; Rec."Over Budget")
            { }
        }
    }

    actions
    {
        // Add changes to page actions here
        addafter(Dimensions)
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
                    begin
                        Rec.TestField("Global Dimension 1 Code");
                        Rec.TestField("Global Dimension 2 Code");
                        Rec.TestField("Budget Dimension 1 Code");
                        Rec.TestField("Purchase Group");
                        // Rec.TestField("Budget Dimension 2 Code");
                        //Rec.TestField("Budget Dimension 3 Code");
                        //Rec.TestField("Budget Dimension 4 Code");

                        if Rec.Status = Rec.Status::Open then begin
                            if ApprovalsMgmtCust.CheckGlBudgetApprovalWorkflowEnable(Rec) then
                                ApprovalsMgmtCust.OnSendGLBudegtForApproval(Rec);
                            // CurrPage.Update(true);
                        end;
                    end;
                }
                action("Send Multiple Lines For Approval")
                {
                    ApplicationArea = Basic;
                    Caption = 'Send Multiple Lines For Approval';
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        lGLBudgetEntry: Record "G/L Budget Entry";
                    begin
                        //++08-03-2023
                        CurrPage.SetSelectionFilter(lGLBudgetEntry);

                        if lGLBudgetEntry.FindSet then
                            repeat
                                if ApprovalsMgmtCust.CheckGlBudgetApprovalWorkflowEnable(lGLBudgetEntry) then
                                    ApprovalsMgmtCust.OnSendGLBudegtForApproval(lGLBudgetEntry);
                            until lGLBudgetEntry.Next = 0;

                        // Message('Send for approval');
                        //--08-03-2023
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
                        ApprovalCommentLine.SetRange("Table ID", 96);
                        PAGE.RunModal(PAGE::"Approval Comments", ApprovalCommentLine);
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
                        ApprovalsMgmtCust.OnCancelGLBudegtForApproval(Rec);
                        Message('Cancel Approval');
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
                        CurrPage.Update(false);
                    end;
                }
            }
        }
    }



    trigger OnOpenPage()
    var
        Rec_Users: Record User;
        ApprovalEntry: Record "Approval Entry";
        PurReq: Record "Purchase Requisition Header";
        PurReqLine: Record "Purchase Requisition Line";
    begin
        // if Rec_Users.Get(Rec.SystemCreatedBy) then
        //     Rec."Created By" := Rec_Users."Full Name";
        // Rec.Modify();
        // if Rec_Users.Get(Rec.SystemModifiedBy) then begin
        //  Rec."Budget Approver ID" := Rec_Users."Full Name";
        // end;
        ApprovalEntry.SetRange("Record ID to Approve", Rec.RecordId);
        if ApprovalEntry.FindFirst() then
            OnApproveApprovalRequest(ApprovalEntry);
        // CurrPage.Update();
        if Rec."Non Budget" = true then begin
            PurReqLine.Reset;
            PurReqLine.SetRange("No.", Rec."G/L Account No.");
            PurReqLine.SetRange("Shortcut Dimension 1 Code", Rec."Global Dimension 1 Code");
            PurReqLine.SetRange("Shortcut Dimension 2 Code", Rec."Global Dimension 2 Code");
            PurReqLine.SetRange(Status, PurReqLine.Status::Released);
            // PurReqLine.SetRange(Reimbursable, PurReqLine.Reimbursable::No);
            if PurReqLine.FindFirst() then begin

                if PurReq.Get(PurReqLine."Document No.") and
                (PurReq."Shortcut Dimension 3 Code" = Rec."Budget Dimension 1 Code") then Begin
                    Rec."Budget Approver ID" := PurReq."Approval ID";
                    // Rec."Ut Amount" += lOtherReqLine.Amount;
                end;
            end;
        end;
    end;

    var
        CreatedAT: Text;

    trigger OnAfterGetRecord()
    var
        Rec_Users: Record User;
        ApprovalEntry: Record "Approval Entry";
        PurReq: Record "Purchase Requisition Header";
        PurReqLine: Record "Purchase Requisition Line";
    begin
        GetBudgetAmount(Rec);

        if Rec_Users.Get(Rec.SystemCreatedBy) then begin
            CreatedAT := Rec_Users."Full Name";
        end;
        ApprovalEntry.SetRange("Record ID to Approve", Rec.RecordId);
        if ApprovalEntry.FindFirst() then
            OnApproveApprovalRequest(ApprovalEntry);
        // CurrPage.Update();
        // if Rec_Users.Get(Rec.SystemModifiedBy) then begin
        //   Rec."Budget Approver ID" := Rec_Users."Full Name";
        // end;
        //GlBudgerApproval
        // OnApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordID);
        // OnApprovalEntriesExist := ApprovalsMgmt.HasApprovalEntries(Rec.RecordID);
        // CanCancelApprovalForRecords := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RecordID);
        // WorkFlowWebhookMgmt.GetCanRequestAndCanCancel(Rec.RecordID, CanRequestApprovalForFlow, CanCancelApprovalForFlow);
        if Rec."Non Budget" = true then begin
            PurReqLine.Reset;
            PurReqLine.SetRange("No.", Rec."G/L Account No.");
            PurReqLine.SetRange("Shortcut Dimension 1 Code", Rec."Global Dimension 1 Code");
            PurReqLine.SetRange("Shortcut Dimension 2 Code", Rec."Global Dimension 2 Code");
            PurReqLine.SetRange(Status, PurReqLine.Status::Released);
            // PurReqLine.SetRange(Reimbursable, PurReqLine.Reimbursable::No); // AB 260226 All places Remove this condition
            if PurReqLine.FindFirst() then begin

                if PurReq.Get(PurReqLine."Document No.") and
                (PurReq."Shortcut Dimension 3 Code" = Rec."Budget Dimension 1 Code") then Begin
                    Rec."Budget Approver ID" := PurReq."Approval ID";
                    // Rec."Ut Amount" += lOtherReqLine.Amount;
                end;
            end;
        end;
    end;

    procedure GetBudgetAmount(RecGlBudgetEntry: Record "G/L Budget Entry")
    var
        lGLEntry: Record "G/L Entry";
        lPurchLine: Record "Purchase Line";
        lOtherReqLine: Record "Purchase Requisition Line";
        lOtherReqHdr: Record "Purchase Requisition Header";
        lPurchHdr: Record "Purchase Header";
        lPO: Record "Purchase Header";
        pGLBudEntry: Record "G/L Budget Entry";
        GLEntryAmount: Decimal;
        GLAccount: Record "G/L Account";
    begin
        //++MDPL
        RemainingBudget := 0;
        Rec."Rem Amount" := 0;
        if GLAccount.Get(RecGlBudgetEntry."G/L Account No.") and not GLAccount."Exclude From Approval" then begin
            pGLBudEntry.SetRange("G/L Account No.", RecGlBudgetEntry."G/L Account No.");
            pGLBudEntry.SetRange("Global Dimension 1 Code", RecGlBudgetEntry."Global Dimension 1 Code");
            pGLBudEntry.SetRange("Global Dimension 2 Code", RecGlBudgetEntry."Global Dimension 2 Code");
            pGLBudEntry.SetRange("Budget Dimension 1 Code", RecGlBudgetEntry."Budget Dimension 1 Code");
            if pGLBudEntry.FindSet() then
                repeat
                    UtilisedBudget := 0;
                    Rec."Ut Amount" := 0;

                    lGLEntry.Reset;
                    lGLEntry.SetRange("G/L Account No.", pGLBudEntry."G/L Account No.");
                    //lGLEntry.SETRANGE("Posting Date",CALCDATE('<-CM>',pGLBudEntry.Date),CALCDATE('<CM>',pGLBudEntry.Date)); //Blocked 25-07-2023
                    lGLEntry.SetFilter("Posting Date", '>=%1', CalcDate('<-CM>', pGLBudEntry.Date)); //25-07-2023
                    lGLEntry.SetRange("Global Dimension 1 Code", pGLBudEntry."Global Dimension 1 Code");
                    //lGLEntry.SetRange("Global Dimension 2 Code", pGLBudEntry."Global Dimension 2 Code");
                    if lGLEntry.FindSet then
                        repeat
                            UtilisedBudget += (lGLEntry.Amount);
                        // Rec."Ut Amount" += (lGLEntry.Amount);
                        until lGLEntry.Next = 0;

                    lPurchLine.Reset;
                    lPurchLine.SetCurrentkey("Document Type", Type, "No.");
                    lPurchLine.SetFilter("Document Type", '=%1|%2|%3', lPurchLine."document type"::Order, lPurchLine."document type"::Quote, lPurchLine."document type"::Invoice);
                    lPurchLine.SetRange("No.", pGLBudEntry."G/L Account No.");
                    //lPurchLine.SETRANGE("Posting Date",CALCDATE('<-CM>',pGLBudEntry.Date),CALCDATE('<CM>',pGLBudEntry.Date));//07-08-2023
                    lPurchLine.SetRange("Shortcut Dimension 1 Code", pGLBudEntry."Global Dimension 1 Code");
                    lPurchLine.SetRange("Shortcut Dimension 2 Code", pGLBudEntry."Global Dimension 2 Code");
                    lPurchLine.SetRange("Shortcut Dimension 3 Code", pGLBudEntry."Budget Dimension 1 Code");
                    if lPurchLine.FindSet then
                        repeat
                            if lPurchHdr.Get(lPurchLine."Document Type", lPurchLine."Document No.") and (lPurchHdr.Status <> lPurchHdr.Status::Released) and (lPurchLine.Quantity <> lPurchLine."Quantity Received") and //15-08-2023
                           (lPurchHdr."Posting Date" > Dmy2date(1, 4, Date2dmy(WorkDate(), 3))) then //07-08-2023
                                UtilisedBudget += lPurchLine.Amount;
                        // Rec."Ut Amount" += lPurchLine.Amount;
                        until lPurchLine.Next = 0;

                    lOtherReqLine.Reset;
                    lOtherReqLine.SetRange("FA GL No", pGLBudEntry."G/L Account No.");
                    lOtherReqLine.SetRange("Shortcut Dimension 1 Code", pGLBudEntry."Global Dimension 1 Code");
                    lOtherReqLine.SetRange("Shortcut Dimension 2 Code", pGLBudEntry."Global Dimension 2 Code");
                    lOtherReqLine.SetRange(Status, lOtherReqLine.Status::Released);
                    // lOtherReqLine.SetRange(Reimbursable, lOtherReqLine.Reimbursable::No);
                    if lOtherReqLine.FindSet then begin
                        repeat
                            if lOtherReqHdr.Get(lOtherReqLine."Document No.") and
                            (lOtherReqHdr."Shortcut Dimension 3 Code" = pGLBudEntry."Budget Dimension 1 Code") then Begin
                                UtilisedBudget += lOtherReqLine.Amount;
                                // Rec."Ut Amount" += lOtherReqLine.Amount;
                            end;
                        until lOtherReqLine.Next = 0;
                    end;

                    GLEntryAmount += pGLBudEntry.Amount;
                // RemainingBudget += pGLBudEntry.Amount - UtilisedBudget;
                // Rec."Rem Amount" := RemainingBudget;
                until pGLBudEntry.Next() = 0;
            RemainingBudget := GLEntryAmount - UtilisedBudget;
            Rec."Ut Amount" := UtilisedBudget;

            Rec."Rem Amount" := GLEntryAmount - Rec."Ut Amount";
            //Rec.Modify();
        end;

        //--MDPL
    end;

    procedure GetUtilizeAmount(): Decimal
    var
        UtlizeAmt: Decimal;
    begin
        UtlizeAmt := UtilisedBudget;
        exit(UtlizeAmt);
    end;

    procedure GetRemanigAmount(): Decimal
    var
        RemaningAmt: Decimal;
    begin
        RemaningAmt := RemainingBudget;
        exit(RemaningAmt);
    end;

    procedure OnApproveApprovalRequest(var ApprovalEntry: Record "Approval Entry")
    var
        ApprovalEntryNew: Record "Approval Entry";
        RecRef: RecordRef;
        GlBudget: Record "G/L Budget Entry";
    begin
        if (ApprovalEntry.Status = ApprovalEntry.Status::Approved) AND (ApprovalEntry."Table ID" = 96) then begin
            ApprovalEntryNew.Reset();
            ApprovalEntryNew.SetCurrentKey("Entry No.");
            ApprovalEntryNew.SetRange("Table ID", ApprovalEntry."Table ID");
            ApprovalEntryNew.SetRange("Record ID to Approve", ApprovalEntry."Record ID to Approve");

            if ApprovalEntryNew.FindLast() then begin
                if ApprovalEntryNew.Status = ApprovalEntryNew.Status::Approved then begin
                    if RecRef.Get(ApprovalEntryNew."Record ID to Approve") then begin
                        // Assign RecRef to GlBudget correctly
                        if GlBudget.Get(ApprovalEntryNew."Record ID to Approve") then begin
                            GlBudget."Budget Approver ID" := ApprovalEntryNew."Approver ID";
                            GlBudget.Modify(true);
                        end;
                    end;
                end;
            end;
        end;
    end;

    procedure GetApprovalComment(): Text[250]
    begin
        exit(Rec.GetApprovalComment());
    end;

    var
        GLSetup: Record "General Ledger Setup";
        GLBudgetName: Record "G/L Budget Name";
        LowestModifiedEntryNo: Integer;
        "Global Dimension 1 CodeVisible": Boolean;
        "Global Dimension 2 CodeVisible": Boolean;
        "Budget Dimension 1 CodeVisible": Boolean;
        "Budget Dimension 2 CodeVisible": Boolean;
        "Budget Dimension 3 CodeVisible": Boolean;
        "Budget Dimension 4 CodeVisible": Boolean;
        "Global Dimension 1 CodeEnable": Boolean;
        "Global Dimension 2 CodeEnable": Boolean;
        "Budget Dimension 1 CodeEnable": Boolean;
        "Budget Dimension 2 CodeEnable": Boolean;
        "Budget Dimension 3 CodeEnable": Boolean;
        "Budget Dimension 4 CodeEnable": Boolean;
        IsEditable: Boolean;
        // AprvlWorkflowMgmt: Codeunit "Approval Workflow Management1";
        Type: Option Requisition,"Purchase Budget","G/L Budget";
        UtilisedBudget: Decimal;
        RemainingBudget: Decimal;
        //ApprovalMgmt: Codeunit GlEntriesWorkflow;
        Pur: Page "Purchase Order";

        //Approval WorkFlows
        ApprovalsMgmt: Codeunit 1535;
        ApprovalsMgmtCust: Codeunit 60014;
        WorkFlowWebhookMgmt: Codeunit 1543;
        OnApprovalEntriesExistForCurrUser: Boolean;
        OnApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecords: Boolean;
        CanCancelApprovalForFlow: Boolean;
        CanRequestApprovalForFlow: Boolean;
}