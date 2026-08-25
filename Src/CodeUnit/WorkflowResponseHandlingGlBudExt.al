codeunit 60013 "Workflow Response Handling Ext"
{
    trigger OnRun()
    begin

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnOpenDocument', '', true, true)]
    local procedure OnOpenDocument(RecRef: RecordRef; Handled: Boolean)
    var
        GlBudget: Record "G/L Budget Entry";
    begin
        case RecRef.Number of
            DATABASE::"G/L Budget Entry":
                begin
                    RecRef.SetTable(GlBudget);
                    if GlBudget.Status = GlBudget.Status::"Pending Approval" then begin
                        GlBudget.Status := GlBudget.Status::Open;
                        GlBudget.Modify();
                        Commit();
                    end;
                end;
        end;
        handled := true;
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnReleaseDocument', '', true, true)]
    local procedure OnReleaseDocument(RecRef: RecordRef; var Handled: Boolean)
    var
        GlBudgetEntry: Record "G/L Budget Entry";
        recGlBudgetEntryCompany: Record "G/L Budget Entry";
    begin
        case RecRef.Number of
            DATABASE::"G/L Budget Entry":
                begin
                    RecRef.SetTable(GlBudgetEntry);
                    if GlBudgetEntry.Status = GlBudgetEntry.Status::"Pending Approval" then begin
                        GlBudgetEntry.validate(GlBudgetEntry.Status, GlBudgetEntry.Status::Released);
                        GlBudgetEntry.Modify();
                    end;
                end;
        end;
        Handled := true;
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnAddWorkflowResponsePredecessorsToLibrary', '', false, false)]
    local procedure OnAddWorkflowResponsePredecessorsToLibrary(ResponseFunctionName: Code[128])
    var
        WorkFlowResponseHandling: Codeunit 1521;
        WorkFlowEventHandlingCust: Codeunit 60012;
    begin
        case ResponseFunctionName of
            WorkFlowResponseHandling.SetStatusToPendingApprovalCode:
                WorkFlowResponseHandling.AddResponsePredecessor(WorkFlowResponseHandling.SetStatusToPendingApprovalCode, WorkFlowEventHandlingCust.RunWorkFlowOnSendGLBudgetForApprovalcode);
            WorkFlowResponseHandling.SendApprovalRequestForApprovalCode:
                WorkFlowResponseHandling.AddResponsePredecessor(WorkFlowResponseHandling.SendApprovalRequestForApprovalCode, WorkFlowEventHandlingCust.RunWorkFlowOnSendGLBudgetForApprovalcode);
            WorkFlowResponseHandling.CancelAllApprovalRequestsCode:
                WorkFlowResponseHandling.AddResponsePredecessor(WorkFlowResponseHandling.CancelAllApprovalRequestsCode, WorkFlowEventHandlingCust.RunWorkFlowOnCancelGLBudgetApprovalcode);
            WorkFlowResponseHandling.OpenDocumentCode:
                WorkFlowResponseHandling.AddResponsePredecessor(WorkFlowResponseHandling.OpenDocumentCode, WorkFlowEventHandlingCust.RunWorkFlowOnCancelGLBudgetApprovalcode);
        end;
    end;
}