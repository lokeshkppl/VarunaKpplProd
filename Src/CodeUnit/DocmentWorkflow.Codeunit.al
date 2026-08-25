codeunit 50016 DocmentWorkflow
{
    trigger OnRun()
    begin

    end;

    var
        PurchaseRequisitionHeader: Record "Purchase Requisition Header";
        PRPrePostCheckErr: Label 'Purchase Request %1 must be approved and released before you can perform this action.', Comment = '%1=Purchase Request no., e.g. Purchase Request No. 321 must be approved...';

    procedure CheckDocumentHeaderApprovalsWorkflowEnabled(VAR DocumentHeader: Record "Purchase Requisition Header"): Boolean
    var
        NoWorkflowEnabledErr: Label 'No approval workflow for this record type is enabled.';
    begin
        IF NOT IsDocumentHeaderApprovalsWorkflowEnabled(DocumentHeader) THEN
            ERROR(NoWorkflowEnabledErr);
        EXIT(TRUE);

    end;

    procedure IsDocHeaderPendingApproval(var DocumentHeader: Record "Purchase Requisition Header"): Boolean
    begin
        if PurchaseRequisitionHeader.Status <> PurchaseRequisitionHeader.Status::Open then
            exit(false);

        exit(IsDocumentHeaderApprovalsWorkflowEnabled(PurchaseRequisitionHeader));
    end;

    procedure IsDocumentHeaderApprovalsWorkflowEnabled(VAR DocumentHeader: Record "Purchase Requisition Header"): Boolean
    var
        WorkflowEventHandling: Codeunit "Workflow Event Handling";
        ExtendedCodeunit: Codeunit WorkflowExtenedCodeunit1;
        WorkflowManagement: Codeunit "Workflow Management";
    begin
        EXIT(WorkflowManagement.CanExecuteWorkflow(DocumentHeader, ExtendedCodeunit.RunWorkflowOnSendDocumentHeaderDocForApprovalCode()));
    end;

    procedure PrePostApprovalCheckReq(var DocHeader: Record "Purchase Requisition Header"): Boolean
    begin
        if IsDocHeaderPendingApproval(PurchaseRequisitionHeader) then
            Error(PRPrePostCheckErr, DocHeader."No.");
        exit(true);
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelDocumentHeaderApprovalRequest(VAR PurchaseRequisitionHeader: Record "Purchase Requisition Header")
    begin

    end;

    [IntegrationEvent(false, false)]
    procedure OnSendDocumentHeaderDocForApproval(VAR PurchaseRequisitionHeader: Record "Purchase Requisition Header")
    begin
    end;
}
