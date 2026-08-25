codeunit 50018 "Workflow Response Codeunit1"
{
    trigger OnRun()
    begin

    end;


    var
        PO: page "Requests to Approve";
        PO1: page "Workflow Templates";
        T: Record "Workflow Step";
        CodeWorkflowResponseHandling: Codeunit "Workflow Response Handling";
        ReleaseRequisitionRequestDocumentTxt: label 'Release the Requisition Request Document.';
        OpenRequisitionRequestDocumentTxt: label 'Open the Requisition Request Document.';
        WorkflowEventHandlingstn: Codeunit "Workflow Event Handling";

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnOpenDocument', '', true, true)]
    local procedure openDocument(RecRef: RecordRef; var Handled: Boolean)
    var
        recDocumentHeader: Record "Purchase Requisition Header";
    begin
        case RecRef.Number of
            Database::"Purchase Requisition Header":
                begin
                    RecRef.SetTable(recDocumentHeader);
                    if recDocumentHeader.Status = recDocumentHeader.Status::"Pending Approval" then begin
                        recDocumentHeader.Status := recDocumentHeader.Status::Open;
                        recDocumentHeader.Modify();
                        Commit();
                    end;
                end;
        end;
        handled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnReleaseDocument', '', true, true)]
    local procedure releaseDocument(RecRef: RecordRef; var Handled: Boolean)
    var
        recDocumentHeader: Record "Purchase Requisition Header";
        recDocumentHeaderRequestCompany: Record "Purchase Requisition Header";
    begin
        case RecRef.Number of
            database::"Purchase Requisition Header":
                begin
                    RecRef.SetTable(recDocumentHeader);
                    if recDocumentHeader.Status = recDocumentHeader.Status::"Pending Approval" then begin
                        recDocumentHeader.validate(recDocumentHeader.Status, recDocumentHeader.Status::Released);
                        //recDocumentHeader.Modify();
                        if recDocumentHeader."Budget Type" = recDocumentHeader."Budget Type"::"Over Budgeted" then
                            recDocumentHeader.OverBudget();
                        if (recDocumentHeader."Budget Type" = recDocumentHeader."Budget Type"::"Non Budgeted") or (recDocumentHeader."Budget Type" = recDocumentHeader."Budget Type"::"Non-budgeted Reimbursable") then
                            recDocumentHeader.NonBudget(); // This triggers your OverBudget function
                        recDocumentHeaderRequestCompany.Reset();
                        //recDocumentHeaderRequestCompany.SetRange("Document Type", recDocumentHeader."Document Type");
                        recDocumentHeaderRequestCompany.SetRange(recDocumentHeaderRequestCompany."No.", recDocumentHeader."No.");
                        IF recDocumentHeaderRequestCompany.FindFirst() then begin
                            recDocumentHeaderRequestCompany.Status := recDocumentHeaderRequestCompany.Status::Released;
                            recDocumentHeaderRequestCompany.Modify(true);
                        end;

                    end;
                end;
        end;
        Handled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnAddWorkflowResponsePredecessorsToLibrary', '', false, false)]
    local procedure OnAddWorkflowResponsePredecessorsToLibraryCall(ResponseFunctionName: Code[128])
    var
        WorkFlowResponseHandling: Codeunit 1521;
        WorkFlowEventHandlingCust: Codeunit 50017;
    begin
        case ResponseFunctionName of
            WorkFlowResponseHandling.SetStatusToPendingApprovalCode:
                WorkFlowResponseHandling.AddResponsePredecessor(WorkFlowResponseHandling.SetStatusToPendingApprovalCode, WorkFlowEventHandlingCust.RunWorkflowOnSendDocumentHeaderDocForApprovalCode);
            WorkFlowResponseHandling.SendApprovalRequestForApprovalCode:
                WorkFlowResponseHandling.AddResponsePredecessor(WorkFlowResponseHandling.SendApprovalRequestForApprovalCode, WorkFlowEventHandlingCust.RunWorkflowOnSendDocumentHeaderDocForApprovalCode);
            WorkFlowResponseHandling.CancelAllApprovalRequestsCode:
                WorkFlowResponseHandling.AddResponsePredecessor(WorkFlowResponseHandling.CancelAllApprovalRequestsCode, WorkFlowEventHandlingCust.RunWorkflowOnCancelDocumentHeaderApprovalRequestCode);
            WorkFlowResponseHandling.OpenDocumentCode:
                WorkFlowResponseHandling.AddResponsePredecessor(WorkFlowResponseHandling.OpenDocumentCode, WorkFlowEventHandlingCust.RunWorkflowOnCancelDocumentHeaderApprovalRequestCode);
        end;
    end;
}
