pageextension 50001 RequestToApprovalEXT extends 654
{
    layout
    {
        // Add changes to page layout here
    }

    actions
    {
        // Add changes to page actions here
        modify(Approve)
        {
            trigger OnBeforeAction()
            var
                ApprovalCommentLine: Record "Approval Comment Line";
            begin
                if (Rec."Table ID" = 50053) or (Rec."Table ID" = 96) then begin
                    ApprovalCommentLine.SetRange("Table ID", Rec."Table ID");
                    ApprovalCommentLine.SetRange("Record ID to Approve", Rec."Record ID to Approve");
                    if not ApprovalCommentLine.FindFirst() then
                        Error('Comment is mandatory');
                end;
            end;

            trigger OnAfterAction()
            var
                myInt: Integer;
                PurchaseHeader: Record 38;
                PurchaseRequisition: Record "Purchase Requisition Header";
            begin
                if Rec."Table ID" = 38 then begin
                    if PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, Rec."Document No.") then begin
                        PurchaseHeader."Approved By" := UserId;

                        PurchaseHeader.Modify();
                    end;
                end;


                if Rec.Status = Rec.Status::Approved then begin
                    //OverBudget;
                end;
            end;
        }
    }

    var
        myInt: Integer;
}