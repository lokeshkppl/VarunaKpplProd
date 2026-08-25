pageextension 50208 "Purchase Order Pageext" extends "Purchase Order"
{
    layout
    {
        modify("Vendor Invoice No.")
        {
            Editable = IsFieldEditable;
        }
        modify("Order Date")
        {
            Visible = false;
        }
        modify("VAT Reporting Date")
        {
            Visible = false;
        }
        // Add changes to page layout here
        addafter("Buy-from Address 2")
        {
            field(Type; Rec.Type)
            {
                ApplicationArea = all;
            }
        }
        modify("Location Code")
        {
            trigger OnAfterValidate()
            begin

            end;
        }
        addafter("Buy-from Contact")
        {
            field("Vendor Contact"; Rec."Vendor Contact")
            {
                ApplicationArea = all;
            }
            field("Vendor Phone No."; Rec."Vendor Phone No.")
            {
                ApplicationArea = all;
                Editable = true;
            }
            field("Vendor E-Mail"; Rec."Vendor E-Mail")
            {
                ApplicationArea = all;
            }
            field("Driver Code"; Rec."Driver Code")
            {
                ApplicationArea = all;
            }
            field("Manual Driver Code"; Rec."Manual Driver Code")
            {
                ApplicationArea = all;
            }
        }
        addafter(Status)
        {
            field("Purchase Group"; Rec."Purchase Group")
            {
                ApplicationArea = all;
            }
            field("PR Customer No."; Rec."PR Customer No.")
            {
                ApplicationArea = all;
                Editable = false;
            }

            field("Requisition No."; Rec."Requisition No.")
            {
                ApplicationArea = all;
                Editable = false;
                trigger OnDrillDown()
                var
                    PurReq: Record "Purchase Requisition Header";
                begin
                    PurReq.SetRange("No.", Rec."Requisition No.");
                    if PurReq.FindFirst() then
                        Page.Run(Page::"Purchase Requisition", PurReq);
                end;
            }
            field("Bill Submission Date"; Rec."Bill Submission Date") { ApplicationArea = all; }
            field("Bill Submitted By"; Rec."Bill Submitted By") { ApplicationArea = all; }
            field("Bill Receiving Date"; Rec."Bill Receiving Date") { ApplicationArea = all; }
            field("Bill Received By"; Rec."Bill Received By") { ApplicationArea = all; }
            field("Tracking No."; Rec."Tracking No.") { ApplicationArea = all; }
            field("Payment Status"; Rec."Payment Status") { ApplicationArea = all; }
            field("Paid Amount"; Rec."Paid Amount") { ApplicationArea = all; }
            field("Invoice Posting Date"; Rec."Invoice Posting Date") { ApplicationArea = all; Editable = IsFieldEditable; }
            field("Created By"; Rec."Created By") { ApplicationArea = all; Caption = 'Created By'; }
            field("Modified By"; Rec."Modified By") { ApplicationArea = all; Caption = 'Modify By'; }
            field("Approved By"; Rec."Approved By") { ApplicationArea = all; }
        }
        addafter("Payment Reference")
        {
            field("E-Way Bill No."; Rec."E-Way Bill No.") { ApplicationArea = all; }
            field("E-Way Bill Date"; Rec."E-Way Bill Date") { ApplicationArea = all; }
            field("MSME No."; Rec."MSME No.") { ApplicationArea = all; }
            field(MSME; Rec.MSME) { ApplicationArea = all; }
        }
        addafter("Shortcut Dimension 2 Code")
        {
            field("Department Code"; Rec."Department Code")
            {
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        // Add changes to page actions here


        modify(SendApprovalRequest)
        {
            trigger OnAfterAction()
            var
                myInt: Integer;
            begin
                Rec."Approved By" := UserId;

            end;
        }
        modify(Release)
        {


            trigger OnBeforeAction()
            var
                PurLine: Record "Purchase Line";
                GlAccount: Record "G/L Account";
            begin
                PurLine.Reset();
                PurLine.SetRange("Document Type", Rec."Document Type");
                PurLine.SetRange("Document No.", Rec."No.");
                if PurLine.FindSet() then begin
                    repeat
                        if PurLine.Type = PurLine.Type::"G/L Account" then begin
                            GlAccount.Reset();
                            GlAccount.SetRange("No.", PurLine."No.");
                            if GlAccount.FindFirst() and GlAccount."Insurance Gl" then begin
                                PurLine.TestField("Insurance No.");
                                PurLine.TestField("Vehicle No.");
                            end;

                        end;

                    until PurLine.Next() = 0;
                end;

            end;

        }

        modify(Post)
        {
            trigger OnBeforeAction()
            var
                myInt: Integer;
                DocumentAttachment: Record "Document Attachment";
            begin
                //Rec.TestField("E-Way Bill No.");
                DocumentAttachment.SetRange("Document Type", DocumentAttachment."Document Type"::Order);
                DocumentAttachment.SetRange("Table ID", 38);
                DocumentAttachment.SetRange("No.", Rec."No.");
                if not DocumentAttachment.FindFirst() then
                    Error('Attachment does not exist');
            end;
        }
        addafter("Update Reference Invoice No.")
        {

            action("Get Purchase Requisition")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                trigger OnAction()
                var
                    Purchasereqline: Record "Purchase Requisition Line";
                    PurchHeader: Record "Purchase Header";
                    PurchLine: Record "Purchase Line";

                begin
                    PurchHeader := Rec;
                    if Rec."Buy-from Vendor No." = '' then
                        Error('Please specify the vendor before fetching requisition lines.');
                    Rec.GetPR();
                    CurrPage.Update();
                end;
            }
           
            action(Submit)
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = New;
                trigger OnAction()
                var
                    PurchaseHeader: Record "Purchase Header";
                begin
                    if Rec."Bill Submitted By" = '' then begin
                        Rec."Bill Submitted By" := UserId;
                        Rec."Bill Submission Date" := WorkDate();
                        PurchaseHeader.SetRange("Document Type", PurchaseHeader."Document Type"::Order);
                        PurchaseHeader.SetFilter("Tracking No.", '<>%1', 0);
                        if PurchaseHeader.FindLast() then
                            Rec."Tracking No." := PurchaseHeader."Tracking No." + 1
                        else
                            Rec."Tracking No." := 1;
                        Rec.Modify();
                        CurrPage.Update();
                    end;
                end;
            }
            action(Reject1)
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = New;
                Caption = 'Reject';
                trigger OnAction()
                var
                    PurchaseComment: Record "Purch. Comment Line";
                begin
                    PurchaseComment.SetRange("Document Type", Rec."Document Type");
                    PurchaseComment.SetRange("No.", Rec."No.");
                    if not PurchaseComment.FindFirst() then
                        Error('Comment is mandatory before reject the order');
                    Rec."Bill Submitted By" := '';
                    Rec."Bill Submission Date" := 0D;
                    Rec."Bill Receiving Date" := 0D;
                    Rec."Bill Received By" := '';
                    Rec.Modify();
                    CurrPage.Update();
                    Message('Rejected');
                end;
            }
            action(Received)
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = New;
                trigger OnAction()
                var
                    PurchaseHeader: Record "Purchase Header";
                begin
                    if Rec."Bill Received By" = '' then begin
                        Rec."Bill Received By" := UserId;
                        Rec."Bill Receiving Date" := WorkDate();
                        Rec.Modify();
                        CurrPage.Update();
                    end;

                end;
            }
            action("Print Purchase Order Report")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                trigger OnAction()
                var
                    PurHead: Record "Purchase Header";
                begin
                    PurHead.Reset();
                    PurHead.SetRange(PurHead."No.", Rec."No.");
                    Report.Run(50055, true, false, PurHead);
                end;
            }
        }

    }
    local procedure InsertRequisitionLines(PurchHeader: Record "Purchase Header")
    var
        PurchReqLine: Record "Purchase Requisition Line";
        PurchLine: Record "Purchase Line";
        PurchaseLineNo: Integer;
        PurLineLast: Record "Purchase Line";
    begin
        // Filter Requisition Lines for the current vendor and released status
        PurchReqLine.SetRange("Vendor No.", PurchHeader."Buy-from Vendor No.");
        PurchReqLine.SetRange(Status, PurchReqLine.Status::Released);

        if PurchReqLine.FindSet() then
            repeat
                // Initialize and populate the Purchase Line
                PurLineLast.Reset();
                PurLineLast.SetRange("Document Type", PurLineLast."Document Type"::Order);
                PurLineLast.SetRange("Document No.", Rec."No.");
                if PurLineLast.FindLast() then
                    PurchaseLineNo := PurLineLast."Line No." + 10000;


                PurchLine.Init();
                PurchLine."Document Type" := PurchLine."Document Type"::Order;
                PurchLine."Document No." := PurchHeader."No.";

                PurchLine."Line No." := PurchaseLineNo;
                PurchLine.Validate(Type, PurchReqLine.Type);
                PurchLine.Validate("Buy-from Vendor No.", PurchHeader."Buy-from Vendor No.");
                PurchLine.Validate("No.", PurchReqLine."No.");
                PurchLine.Validate(Description, PurchReqLine.Description);
                PurchLine.Validate("Quantity", PurchReqLine.Quantity);
                PurchLine.Validate("Unit of Measure Code", PurchReqLine."Unit of Measure Code");
                PurchLine.Validate("Direct Unit Cost", PurchReqLine."Direct Unit Cost");

                PurchLine.Insert(true); // Save the Purchase Line
            until PurchReqLine.Next() = 0;

        Message('Requisition lines have been added to the purchase order.');
    end;

    var
        IsFieldEditable: Boolean;

    trigger OnAfterGetRecord()
    begin
        if Rec.Status = Rec.Status::Released then
            CurrPage.Editable(false)
        else
            CurrPage.Editable(true);
        if Rec.Status in [Rec.Status::Released] then
            IsFieldEditable := true
        else
            IsFieldEditable := false;

    end;

    trigger OnOpenPage()
    begin
        // if Rec.Status = Rec.Status::Released then
        //     CurrPage.Editable(false)
        // else
        //     CurrPage.Editable(true);
        if Rec.Status in [Rec.Status::Released] then
            IsFieldEditable := true
        else
            IsFieldEditable := false;
    end;

    var
        myInt: Integer;

}