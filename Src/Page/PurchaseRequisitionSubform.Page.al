Page 50068 "Purchase Requisition Subform"
{
    AutoSplitKey = true;
    DelayedInsert = true;
    PageType = ListPart;
    SourceTable = "Purchase Requisition Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Type; Rec.Type)
                {
                    ApplicationArea = Basic;
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = Basic;

                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = Basic;
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    ApplicationArea = Basic;
                    trigger OnValidate()
                    var
                        Rec_GlBudEntry: Record "G/L Budget Entry";
                    begin

                    end;

                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ApplicationArea = all;
                }
                field("Shortcut Dimension 3 Code"; Rec."Shortcut Dimension 3 Code")
                {
                    ApplicationArea = all;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = Basic;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = Basic;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = Basic;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = Basic;

                }
                field("Direct Unit Cost"; Rec."Direct Unit Cost")
                {
                    ApplicationArea = Basic;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = Basic;
                }
                field(Reimbursable; Rec.Reimbursable)
                {
                    ApplicationArea = Basic;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = Basic;
                    Visible = true;
                    // trigger OnDrillDown()
                    // var
                    //     Vendor: Record Vendor;
                    // begin
                    //     Vendor.SetRange("No.", Rec."Vendor No.");
                    //     Page.RunModal(Page::"Vendor Card", Vendor);
                    // end;
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = all;

                }
                field("Quote No."; Rec."Quote No.")
                {
                    ApplicationArea = Basic;
                    Editable = false;
                    Visible = true;

                    trigger OnAssistEdit()
                    begin
                        PurHeader.Reset;
                        PurHeader.SetRange("No.", Rec."Quote No.");
                        if PurHeader.FindFirst then
                            Page.RunModal(Page::"Purchase Quote", PurHeader);
                    end;
                }

                field("Vendor No. 2"; Rec."Vendor No. 2")
                {
                    ApplicationArea = Basic;
                    trigger OnDrillDown()
                    var
                        Vendor: Record Vendor;
                    begin
                        Vendor.SetRange("No.", Rec."Vendor No. 2");
                        Page.RunModal(Page::"Vendor Card", Vendor);
                    end;
                }
                field("Quote No. 2"; Rec."Quote No. 2")
                {
                    ApplicationArea = Basic;
                    Editable = false;

                    trigger OnAssistEdit()
                    begin
                        PurHeader.Reset;
                        PurHeader.SetRange("No.", Rec."Quote No. 2");
                        if PurHeader.FindFirst then
                            Page.RunModal(Page::"Purchase Quote", PurHeader);
                    end;
                }
                field("Vendor No. 3"; Rec."Vendor No. 3")
                {
                    ApplicationArea = Basic;
                    trigger OnDrillDown()
                    var
                        Vendor: Record Vendor;
                    begin
                        Vendor.SetRange("No.", Rec."Vendor No. 3");
                        Page.RunModal(Page::"Vendor Card", Vendor);
                    end;
                }
                field("Quote No. 3"; Rec."Quote No. 3")
                {
                    ApplicationArea = Basic;
                    Editable = false;

                    trigger OnAssistEdit()
                    begin
                        PurHeader.Reset;
                        PurHeader.SetRange("No.", Rec."Quote No. 3");
                        if PurHeader.FindFirst then
                            Page.RunModal(Page::"Purchase Quote", PurHeader);
                    end;
                }
                field("Budget Name"; Rec."Budget Name") { ApplicationArea = all; }
                field("Contact 1"; Rec."Contact 1") { ApplicationArea = all; }
                field("Contact 2"; Rec."Contact 2") { ApplicationArea = all; }
                field("Contact 3"; Rec."Contact 3") { ApplicationArea = all; }
                field("Order No."; Rec."Order No.")
                {
                    ApplicationArea = Basic;
                    Editable = false;

                    trigger OnAssistEdit()
                    begin
                        PurHeader.Reset;
                        PurHeader.SetRange("No.", Rec."Order No.");
                        if PurHeader.FindFirst then
                            Page.RunModal(Page::"Purchase Order", PurHeader);
                    end;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Process)
            {
                Caption = 'Process';
                action("Create Quote")
                {
                    ApplicationArea = Basic;
                    Caption = 'Create Quote Vendor';
                    Image = Quote;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = true;

                    trigger OnAction()
                    begin
                        Clear(PurReqLine);
                        CurrPage.SetSelectionFilter(PurReqLine);
                        PurReqHeader.CreateDocumentForMultiVendor(Doctype::Quote, PurReqLine);
                        //PurReqHeader.CreateDocumentForMultiContact(Doctype::Quote, PurReqLine);
                        CurrPage.Update();
                    end;
                }
                action("Create Quote Contact")
                {
                    ApplicationArea = Basic;
                    Caption = 'Create Quote Contact';
                    Image = Quote;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = true;

                    trigger OnAction()
                    begin
                        Clear(PurReqLine);
                        CurrPage.SetSelectionFilter(PurReqLine);
                        //PurReqHeader.CreateDocumentForMultiVendor(Doctype::Quote, PurReqLine);
                        PurReqHeader.CreateDocumentForMultiContact(Doctype::Quote, PurReqLine);
                        CurrPage.Update();
                    end;
                }

                action("Create Order")
                {
                    ApplicationArea = Basic;
                    Caption = 'Create Order';
                    Image = "Order";
                    Promoted = true;
                    PromotedCategory = Process;
                    trigger OnAction()
                    var
                        DimValueRec: Record "Dimension Value";
                        PRL: Record "Purchase Requisition Line";
                    begin
                        PRL.Reset();
                        PRL.SetRange("Document No.", rec."Document No.");
                        if PRL.FindSet() then
                            repeat
                                DimValueRec.Reset();
                                DimValueRec.SetRange("Global Dimension No.", 1);
                                DimValueRec.SetRange(Code, PRL."Shortcut Dimension 1 Code");
                                if not DimValueRec.FindFirst() then
                                    Error('The Shortcut Dimension Code "%1" is not valid.', PRL."Shortcut Dimension 1 Code");

                                DimValueRec.SetRange("Global Dimension No.", 2);
                                DimValueRec.SetRange(Code, PRL."Shortcut Dimension 2 Code");
                                if not DimValueRec.FindFirst() then
                                    Error('The Shortcut Dimension Code "%1" is not valid.', PRL."Shortcut Dimension 2 Code");
                            until PRL.Next() = 0;
                        Clear(PurReqLine);
                        CurrPage.SetSelectionFilter(PurReqLine);
                        PurReqHeader.CreateDocument(Doctype::Order, PurReqLine);
                        CurrPage.Update();
                    end;
                }
            }
        }
    }

    var
        PurReqHeader: Record "Purchase Requisition Header";
        PurReqLine: Record "Purchase Requisition Line";
        DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order";
        PurHeader: Record "Purchase Header";
        ContactCard: Page "Contact Card";


}

