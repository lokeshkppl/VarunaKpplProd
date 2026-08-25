codeunit 60014 "Approval Mgmt GlBudget"
{
    trigger OnRun()
    begin

    end;

    procedure CheckGlBudgetApprovalWorkflowEnable(var GlBudget: Record "G/L Budget Entry"): Boolean
    var
        myInt: Integer;
    begin
        if not IsGlBudetDocApprovalsWorkFlowEbable(GlBudget) then
            Error(NoWorkFlowEnabledErr);
        EXIT(TRUE);
    end;

    procedure IsGLBudegtPendingApproval(var GlBudget: Record "G/L Budget Entry"): Boolean
    begin
        if GlBudget.Status <> GlBudget.Status::Open then
            exit(false);

        exit(IsGlBudetDocApprovalsWorkFlowEbable(GlBudget));
    end;

    procedure IsGlBudetDocApprovalsWorkFlowEbable(var GlBudget: Record "G/L Budget Entry"): Boolean
    var
        myInt: Integer;
    begin

        exit(WorkFlowManagement.CanExecuteWorkflow(GlBudget, WorkFloweventHandlingCust.RunWorkFlowOnSendGLBudgetForApprovalcode));
    end;

    procedure PrePostApprovalCheckReq(var GlBudget: Record "G/L Budget Entry"): Boolean
    begin
        if IsGLBudegtPendingApproval(GlBudget) then
            Error(GlBudPostCheckErr, GlBudget."Entry No.");
        exit(true);
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendGLBudegtForApproval(var GlBudget: Record "G/L Budget Entry")
    var

    begin

    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelGLBudegtForApproval(var GlBudget: Record "G/L Budget Entry")
    var
    begin
    end;

    var
        WorkFlowManagement: Codeunit 1501;
        WorkFloweventHandlingCust: Codeunit 60012;
        NoWorkFlowEnabledErr: TextConst ENU = 'No Approval WorkFlow for this Record type is enabled';
        GlBudPostCheckErr: Label 'GLBudgetEntry %1 must be approved and released before you can perform this action.', Comment = '%1=GLBudgetEntry no., e.g. GLBudgetEntry 321 must be approved...';
}