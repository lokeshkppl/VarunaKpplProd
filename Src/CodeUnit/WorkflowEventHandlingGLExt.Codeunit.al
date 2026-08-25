codeunit 60012 "Workflow Event Handling Ext"
{
    trigger OnRun()
    begin

    end;

    var
        WorkFlowManagement: Codeunit 1501;
        WorkFlowEventHandling: Codeunit 1520;
        GLBudgetSendForApprovalEventDescText: TextConst ENU = 'Approval of A GLBudget Docuemnt is Requested';
        GlBudgetApprovalRequestCancelEventDescText: TextConst ENU = 'Approval of A GLBudget Docuemnt is Canceled';
        GLBudgetTypeCondTxt: Label '<?xml version = "1.0" encoding="utf-8" standalone="yes"?><ReportParameters><DataItems><DataItem name="G/L Budget Entry">%1</DataItem></DataItems></ReportParameters>', Locked = true;
        workflowsetup: Codeunit "Workflow Setup";
        GLBudgetmWorkflowCategoryTxt: TextConst ENU = 'CAM';

        GLBudgetWorkflowCategoryDescTxt: TextConst ENU = 'GLBudget Document';

        GLBudgetApprovalWorkflowCodeTxt: TextConst ENU = 'GLBUD';

        GLBudgetApprovalWorkfowDescTxt: TextConst ENU = 'GLBudget Approval Workflow';
        GLBudgetDocReleasedEventDescTxt: Label 'A GLBudget is released.';

    procedure BuildGLBudgetEntryConditions(GLDocumentNo: Code[10]; Status: Option): Text
    var
        GLBudgetEntry: Record "G/L Budget Entry";
    begin
        GLBudgetEntry.SETRANGE(Status, Status);
        EXIT(STRSUBSTNO(GLBudgetTypeCondTxt, workflowsetup.Encode(GLBudgetEntry.GETVIEW(FALSE))));
    end;

    procedure CreateApprovalEntryNotificationGLBudgetEntry(ApprovalEntry: Record "Approval Entry"; WorkflowStepInstance: Record "Workflow Step Instance")
    var
        WorkflowStepArgument: Record "Workflow Step Argument";
        NotificationEntry: Record "Notification Entry";
        UserSetup: Record "User Setup";
    begin
        IF NOT WorkflowStepArgument.GET(WorkflowStepInstance.Argument) THEN
            EXIT;

        IF WorkflowStepArgument."Notification User ID" = '' THEN BEGIN
            IF NOT UserSetup.GET(ApprovalEntry."Sender ID") THEN
                EXIT;
            WorkflowStepArgument.VALIDATE("Notification User ID", ApprovalEntry."Sender ID");
        END;

        ApprovalEntry.RESET;
        NotificationEntry.CreateNotificationEntry(
          NotificationEntry.Type::Approval, WorkflowStepArgument."Notification User ID",
          ApprovalEntry, WorkflowStepArgument."Link Target Page", WorkflowStepArgument."Custom Link", ApprovalEntry."Sender ID");
    end;

    procedure CreateNotificationEntryCodeAfterFinalGLApproval(): Code[128]
    begin
        EXIT(UPPERCASE('CreateNotificationEntryforSender'));
    end;

    procedure CreateReqPageFieldGL(TableId: Integer; FieldId: Integer)
    var
        DynamicRequestPageField: Record "Dynamic Request Page Field";
    begin
        DynamicRequestPageField.INIT;
        DynamicRequestPageField.VALIDATE("Table ID", TableId);
        DynamicRequestPageField.VALIDATE("Field ID", FieldId);
        DynamicRequestPageField.INSERT;

    end;

    local procedure InsertGlBudgetApprovalWorkFlowDetails(var WorkFlow: Record 1501)
    var
        WorkFlowsetupArgument: Record 1523;
        BlankDateformula: DateFormula;
        WorkFlowEventhandlingCust: Codeunit 60012;
        WorkFlowresponseHandling: Codeunit 1521;
        GlBudgetEntry: Record "G/L Budget Entry";
        ApprovalEntry: Record "Approval Entry";
    begin
        InsertTableRelation(DATABASE::"G/L Budget Entry", GlBudgetEntry.FieldNo(SystemId),
        DATABASE::"Approval Entry", ApprovalEntry.FieldNo("Record ID to Approve"));

        workflowsetup.InitWorkflowStepArgument(WorkFlowsetupArgument,
                 WorkFlowsetupArgument."Approver Type"::Approver, WorkFlowsetupArgument."Approver Limit Type"::"Approver Chain",
                 0, '', BlankDateFormula, TRUE);
        WorkflowSetup.InsertDocApprovalWorkflowSteps(WorkFlow,
     BuilGLBudgetTypeconditions(GlBudgetEntry.Status::Open),
     RunWorkFlowOnSendGLBudgetForApprovalcode,
        BuilGLBudgetTypeconditions(GlBudgetEntry.Status::"Pending Approval"),
        RunWorkFlowOnCancelGLBudgetApprovalcode,
        WorkFlowsetupArgument, true);

    end;

    local procedure InsertGlBudgetApprovalWorkflowTemplate()
    var
        WorkFlow: Record 1501;
    begin
        WorkflowSetup.InsertWorkflowTemplate(WorkFlow, GLBudgetApprovalWorkflowCodeTxt, GLBudgetApprovalWorkfowDescTxt, GLBudgetmWorkflowCategoryTxt);
        InsertGlBudgetApprovalWorkFlowDetails(WorkFlow);
        WorkflowSetup.MarkWorkflowAsTemplate(WorkFlow);
    end;

    procedure InsertGLBudgetEntryDetailReqPageFields()
    var
        GLBudgetEntry: Record "G/L Budget Entry";
    begin
        InsertReqPageFieldGL(DATABASE::"G/L Budget Entry", GLBudgetEntry.FIELDNO("Entry No."));
        InsertReqPageFieldGL(DATABASE::"G/L Budget Entry", GLBudgetEntry.FIELDNO(Status));

    end;

    procedure InsertReqPageFieldGL(TableId: Integer; FieldId: Integer)
    var
        DynamicRequestPageField: Record "Dynamic Request Page Field";
    begin
        IF NOT DynamicRequestPageField.GET(TableId, FieldId) THEN
            CreateReqPageFieldGL(TableId, FieldId);
    end;

    procedure InsertSupplyProfileGL(VAR InventoryProfile: Record "Inventory Profile"; ToDate: Date)
    begin
        IF InventoryProfile.IsSupply THEN BEGIN
            IF InventoryProfile."Due Date" > ToDate THEN
                InventoryProfile."Planning Flexibility" := InventoryProfile."Planning Flexibility"::None;
            InventoryProfile.INSERT;
        END ELSE
            IF InventoryProfile."Due Date" <= ToDate THEN BEGIN
                InventoryProfile.ChangeSign;
                InventoryProfile."Planning Flexibility" := InventoryProfile."Planning Flexibility"::None;
                InventoryProfile.INSERT;
            END;
    end;

    local procedure BuilGLBudgetTypeconditions(Status: Integer): Text;
    var
        GlBudgetEntry: Record "G/L Budget Entry";
    begin
        GlBudgetEntry.SetRange(Status, Status);
        exit(StrSubstNo(GLBudgetTypeCondTxt, WorkflowSetup.Encode(GlBudgetEntry.GetView(false))));
    end;

    procedure InsertTableRelation(TableId: Integer; FieldId: Integer; RelatedTableId: Integer; RelatedFieldId: Integer)
    var
        WorkflowTableRelation: Record "Workflow - Table Relation";
    begin
        if WorkflowTableRelation.Get(TableId, FieldId, RelatedTableId, RelatedFieldId) then
            exit;
        WorkflowTableRelation.Init();
        WorkflowTableRelation."Table ID" := TableId;
        WorkflowTableRelation."Field ID" := FieldId;
        WorkflowTableRelation."Related Table ID" := RelatedTableId;
        WorkflowTableRelation."Related Field ID" := RelatedFieldId;
        WorkflowTableRelation.Insert();
    end;

    procedure RunWorkflowOnAfterReleaseGLBudgetEntryDoc(VAR GLBudgetEntry: Record "G/L Budget Entry")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleaseGLBudgetEntryDocCode, GLBudgetEntry);
    end;

    procedure RunWorkflowOnAfterReleaseGLBudgetEntryDocCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleasGLBudgetEntryDoc'));
    end;

    // procedure RunWorkflowOnCancelGLBudgetEntryApprovalRequestCode(): Code[128]
    // begin
    //     EXIT(UPPERCASE('RunWorkflowOnCancelGLBudgetEntryApprovalRequest'));
    // end;

    // procedure RunWorkflowOnSendGLBudgetEntryDocForApprovalCode(): Code[128]
    // begin
    //     EXIT(UPPERCASE('RunWorkflowOnSendGLBudgetEntryDocForApproval'));
    // end;

    procedure SendApprovedNotificationReqGL(Variant: Variant; WorkflowStepInstance: Record "Workflow Step Instance")
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        RecRef: RecordRef;
    begin
        RecRef.GETTABLE(Variant);
        ApprovalEntry.SETCURRENTKEY("Table ID", "Document Type", "Document No.", "Sequence No.");
        ApprovalEntry.SETRANGE("Table ID", RecRef.NUMBER);
        ApprovalEntry.SETRANGE("Record ID to Approve", RecRef.RECORDID);
        ApprovalEntry.SETFILTER(Status, '%1', ApprovalEntry.Status::Approved);
        ApprovalEntry.SETRANGE("Workflow Step Instance ID", WorkflowStepInstance.ID);
        IF ApprovalEntry.FINDSET(TRUE) THEN
            // REPEAT
            //ApprovalEntry.VALIDATE(Status,ApprovalEntry.Status::Approved);
            //ApprovalEntry.MODIFY(TRUE);
            CreateApprovalEntryNotificationGLBudgetEntry(ApprovalEntry, WorkflowStepInstance);
    end;

    local procedure IsSufficientGLBudgetEntryApprover(UserSetup: Record "User Setup"; DocumentType: Option; ApprovalAmountLCY: Decimal): Boolean
    var
    //PurchaseHeader: Record "Purchase Header";
    begin
        if UserSetup."User ID" = UserSetup."Approver ID" then
            exit(true);
        // if UserSetup."Unlimited Purch. Req. Appr." or
        //    ((ApprovalAmountLCY <= UserSetup."Purch. Req. Amt Approval Limit") and (UserSetup."Purch. Req. Amt Approval Limit" <> 0))
        // then
        //    exit(true);
        //exit(false);
    end;

    local procedure RunWorkFlowOnSendGlBudgetForApproval(var GlBudget: Record "G/L Budget Entry")
    var
        myInt: Integer;
    begin
        WorkFlowManagement.HandleEvent(RunWorkFlowOnSendGLBudgetForApprovalcode, GlBudget);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Setup", 'OnAddWorkflowCategoriesToLibrary', '', true, true)]
    local procedure OnAddWorkflowCategoriesToLibrary()
    var
        myInt: Integer;
    begin
        WorkflowSetup.InsertWorkflowCategory(GLBudgetmWorkflowCategoryTxt, GLBudgetWorkflowCategoryDescTxt);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"WorkFlow Event Handling", 'OnAddWorkFlowEventPredecessorsToLibrary', '', true, true)]
    local procedure OnAddWorkFlowEventPredecessorsToLibrary(EventFunctionName: Code[128])
    var
        myInt: Integer;
    begin
        case EventFunctionName of
            RunWorkFlowOnCancelGLBudgetApprovalcode:
                WorkFlowEventHandling.AddEventPredecessor(RunWorkFlowOnCancelGLBudgetApprovalcode, RunWorkFlowOnSendGLBudgetForApprovalcode);
            WorkFlowEventHandling.RunWorkflowOnApproveApprovalRequestCode:
                WorkFlowEventHandling.AddEventPredecessor(WorkFlowEventHandling.RunWorkflowOnApproveApprovalRequestCode, RunWorkFlowOnSendGLBudgetForApprovalcode);
            workflowEventHandling.RunWorkflowOnRejectApprovalRequestCode:
                workflowEventHandling.AddEventPredecessor(workflowEventHandling.RunWorkflowOnRejectApprovalRequestCode, RunWorkFlowOnSendGLBudgetForApprovalcode);
            workflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode:
                workflowEventHandling.AddEventPredecessor(workflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode, RunWorkFlowOnSendGLBudgetForApprovalcode);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"WorkFlow Event Handling", 'OnAddWorkFlowEventsToLibrary', '', true, true)]
    local procedure OnAddWorkFlowEventsToLibrary()
    var
        myInt: Integer;
    begin
        WorkFlowEventHandling.AddEventToLibrary(RunWorkFlowOnSendGLBudgetForApprovalcode, Database::"G/L Budget Entry", GLBudgetSendForApprovalEventDescText, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(RunWorkFlowOnCancelGLBudgetApprovalcode, Database::"G/L Budget Entry", GlBudgetApprovalRequestCancelEventDescText, 0, false);
        workflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleaseGLBudgetEntryDocCode, DATABASE::"G/L Budget Entry", GLBudgetDocReleasedEventDescTxt, 0, FALSE);
    end;
    //code for CU 1521 (Workflow Response Handling)
    [EventSubscriber(ObjectType::Codeunit, codeunit::"Workflow Response Handling", 'OnAddWorkflowResponsesToLibrary', '', false, false)]
    procedure OnAddWorkflowResponsesToLibrary()
    var
        workflowResponseHandling: Codeunit "Workflow Response Handling";
        CreateNotifEntrysenderTxt: Label 'Create a notification for sender.';
    begin
        workflowResponseHandling.AddResponseToLibrary(CreateNotificationEntryCodeAfterFinalGLApproval, 0, CreateNotifEntrysenderTxt, 'GROUP 4');
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Workflow Setup", 'OnAfterInitWorkflowTemplates', '', false, false)]
    local procedure OnAfterInitWorkflowTemplates()
    var
        WorkflowRec: Record Workflow;
    begin
        WorkflowRec.SetRange(Template, true);
        WorkflowRec.SetRange(Category, GLBudgetmWorkflowCategoryTxt);
        if WorkflowRec.IsEmpty then
            OnInsertWorkflowTemplates();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnAfterIsSufficientApprover', '', false, false)]
    procedure OnAfterIsSufficientApprover(UserSetup: Record "User Setup"; ApprovalEntryArgument: Record "Approval Entry"; var IsSufficient: Boolean)
    begin
        case ApprovalEntryArgument."Table ID" of
            DATABASE::"G/L Budget Entry":
                IsSufficient := IsSufficientGLBudgetEntryApprover(UserSetup, 6, ApprovalEntryArgument."Amount (LCY)");
        end;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Document Attachment Factbox", 'OnBeforeDrillDown', '', false, false)]
    procedure OnBeforeDrillDown(DocumentAttachment: Record "Document Attachment"; VAR RecRef: RecordRef)
    var
        GLBudgetEntry: Record "G/L Budget Entry";
    begin
        case DocumentAttachment."Table ID" of
            DATABASE::"G/L Budget Entry":
                begin
                    RecRef.OPEN(DATABASE::"G/L Budget Entry");
                    IF GLBudgetEntry.GET(DocumentAttachment."No.") THEN
                        RecRef.GETTABLE(GLBudgetEntry);
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnExecuteWorkflowResponse', '', false, false)]
    procedure OnExecuteWorkflowResponse(VAR ResponseExecuted: Boolean; VAR Variant: Variant; xVariant: Variant; ResponseWorkflowStepInstance: Record "Workflow Step Instance")
    var
        WorkflowResponse: Record "Workflow Response";
    begin
        IF WorkflowResponse.GET(ResponseWorkflowStepInstance."Function Name") THEN
            CASE WorkflowResponse."Function Name" OF
                CreateNotificationEntryCodeAfterFinalGLApproval:
                    begin
                        SendApprovedNotificationReqGL(Variant, ResponseWorkflowStepInstance);
                        ResponseExecuted := true;
                    End;
            end;
    end; //Code for CU 1510(Notification Management)

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Notification Management", 'OnGetDocumentTypeAndNumber', '', false, false)]
    procedure OnGetDocumentTypeAndNumber(VAR RecRef: RecordRef; VAR DocumentType: Text; VAR DocumentNo: Text; VAR IsHandled: Boolean);
    var
        FieldRef: FieldRef;
        Reqtext: Label 'GLBudgetEntry';
    begin
        CASE RecRef.NUMBER OF
            DATABASE::"G/L Budget Entry":
                BEGIN

                    DocumentType := Reqtext;
                    FieldRef := RecRef.FIELD(1);
                    DocumentNo := FORMAT(FieldRef.VALUE);
                    IsHandled := true;
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Workflow Setup", 'OnInsertWorkflowTemplates', '', false, false)]
    procedure OnInsertWorkflowTemplates()
    begin
        InsertGlBudgetApprovalWorkflowTemplate;
    end;
    //Code for CU 1535(Approvals mgmt.)
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnPopulateApprovalEntryArgument', '', false, false)]
    procedure OnPopulateApprovalEntryArgument(var RecRef: RecordRef; var ApprovalEntryArgument: Record "Approval Entry"; WorkflowStepInstance: Record "Workflow Step Instance")
    var
        GlBudget: Record "G/L Budget Entry";
    begin
        case RecRef.Number of
            DATABASE::"G/L Budget Entry":
                begin
                    RecRef.SetTable(GlBudget);
                    ApprovalEntryArgument."Document No." := GlBudget."Purchase Group";
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnSetStatusToPendingApproval', '', false, false)]
    procedure OnSetStatusToPendingApproval(RecRef: RecordRef; var Variant: Variant; var IsHandled: Boolean)
    var
        GlBudget: Record "G/L Budget Entry";
    begin
        case RecRef.Number of
            DATABASE::"G/L Budget Entry":
                begin
                    RecRef.SetTable(GlBudget);
                    GlBudget.Validate(Status, GlBudget.Status::"Pending Approval");
                    GlBudget.Modify();
                    IsHandled := true;
                    Variant := GlBudget;
                    IsHandled := true;
                end;
        end;
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approval Mgmt GlBudget", 'OnCancelGLBudegtForApproval', '', false, false)]
    local procedure OnCancelGLBudegtForApproval(var GlBudget: Record "G/L Budget Entry")
    var
        myInt: Integer;
    begin
        WorkFlowManagement.HandleEvent(RunWorkFlowOnCancelGLBudgetApprovalcode, GlBudget);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approval Mgmt GlBudget", 'OnSendGLBudegtForApproval', '', false, false)]
    local procedure OnSendGLBudegtForApproval(var GlBudget: Record "G/L Budget Entry")
    var
        myInt: Integer;
    begin
        WorkFlowManagement.HandleEvent(RunWorkFlowOnSendGLBudgetForApprovalcode, GlBudget);
    end;

    procedure RunWorkFlowOnSendGLBudgetForApprovalcode(): Code[128]
    var
        myInt: Integer;
    begin
        exit(UPPERCASE('RunWorkflowOnSendGlBudgetForApproval'));
    end;

    procedure RunWorkFlowOnCancelGLBudgetApprovalcode(): Code[128]
    var
        myInt: Integer;
    begin
        exit(UPPERCASE('RunWorkflowOnCancelGlBudgetApproval'));
    end;






}