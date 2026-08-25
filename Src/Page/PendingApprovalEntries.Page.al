Page 50070 "Pending Approval Entries"
{
    PageType = List;
    SourceTable = "Approval Workflow Entries";
    ApplicationArea = ALL;
    UsageCategory = Lists;
    //SourceTableView = where(Status = const("Pending Approval"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = Basic;
                    Editable = false;
                    Enabled = false;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = Basic;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = Basic;
                }
                field("Budget Entry No."; Rec."Budget Entry No.")
                {
                    ApplicationArea = Basic;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = Basic;
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = Basic;
                }
                field("Assigned User ID"; Rec."Assigned User ID")
                {
                    ApplicationArea = Basic;
                }
                field("Assigned Date"; Rec."Assigned Date")
                {
                    ApplicationArea = Basic;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = Basic;
                }
                field("Approved By User ID"; Rec."Approved By User ID")
                {
                    ApplicationArea = Basic;
                }
                field("Approved On"; Rec."Approved On")
                {
                    ApplicationArea = Basic;
                }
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
                action(Approve)
                {
                    ApplicationArea = Basic;
                    Caption = 'Approve';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        if Rec.Status = Rec.Status::Open then
                            Error('You Can Not Approve Open Documents')
                        else
                            // AprvWorkflowMgmt.Approve(Rec.Type, Rec."Document No.", Rec."Budget Entry No.", Rec."Entry No.");
                            Message('Approved');
                    end;
                }
                action("Approve Selected")
                {
                    ApplicationArea = Basic;
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //++08-03-2023
                        CurrPage.SetSelectionFilter(ApprovalWorkflowEntries);

                        if ApprovalWorkflowEntries.FindSet then
                            repeat
                            //AprvWorkflowMgmt.Approve(ApprovalWorkflowEntries.Type, ApprovalWorkflowEntries."Document No.", ApprovalWorkflowEntries."Budget Entry No.", ApprovalWorkflowEntries."Entry No.");
                            until ApprovalWorkflowEntries.Next = 0;
                        Message('Selected entries are approved');
                        //--08-03-2023
                    end;
                }
                action(Reject)
                {
                    ApplicationArea = Basic;
                    Caption = 'Reject';
                    Image = Reject;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        if Rec.Status = Rec.Status::Released then
                            Error('You Cant Not Reject Approved Documents')
                        else
                            //AprvWorkflowMgmt.Reject(Rec.Type, Rec."Document No.", Rec."Budget Entry No.", Rec."Entry No.");
                        Message('Rejected');
                    end;
                }
                action("Open Document")
                {
                    ApplicationArea = Basic;
                    Caption = 'Open Document';
                    Image = Document;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if Rec.Type = Rec.Type::Requisition then begin
                            PurchaseRequisitionHeader.Reset;
                            PurchaseRequisitionHeader.SetRange("No.", Rec."Document No.");
                            if PurchaseRequisitionHeader.FindFirst then
                                Page.RunModal(Page::"Purchase Requisition", PurchaseRequisitionHeader);
                        end;

                        //++08-03-2023
                        if Rec.Type = Rec.Type::"G/L Budget" then begin
                            GLBudgetEntry.Reset;
                            GLBudgetEntry.SetRange("Entry No.", Rec."Budget Entry No.");
                            if GLBudgetEntry.FindFirst then
                                Page.RunModal(Page::"G/L Budget Entries", GLBudgetEntry);
                        end;

                        if Rec.Type = Rec.Type::"Purchase Budget" then begin
                            ItemBudgetEntry.Reset;
                            ItemBudgetEntry.SetRange("Entry No.", Rec."Budget Entry No.");
                            if ItemBudgetEntry.FindFirst then
                                Page.RunModal(Page::"Item Budget Entries", ItemBudgetEntry);
                        end;

                        //--08-03-2023
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        if UserSetup.Get(UserId) and not (UserSetup."Req Budget Approval Admin") then
            Rec.SetRange("Approved By User ID", UserId);
    end;

    var
        //AprvWorkflowMgmt: Codeunit "Approval Workflow Management1";
        UserSetup: Record "User Setup";
        PurchaseRequisitionHeader: Record "Purchase Requisition Header";
        GLBudgetEntry: Record "G/L Budget Entry";
        ItemBudgetEntry: Record "Item Budget Entry";
        ApprovalWorkflowEntries: Record "Approval Workflow Entries";
}

