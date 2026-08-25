codeunit 50017 WorkflowExtenedCodeunit1
{
    trigger OnRun()
    begin

    end;

    var
        workflowsetup: Codeunit "Workflow Setup";
        workflowEventHandling: Codeunit "Workflow Event Handling";
        WorkflowManagement: Codeunit "Workflow Management";
        BlankDateFormula: DateFormula;
        DocumentHeaderDocCategoryDescTxt: Label 'Purchase Requestion';
        DocumentHeaderApprWorkflowDescTxt: Label 'Purchase Requestion Approval Workflow';
        DocumentHeaderApprWorkflowCodeTxt: Label 'PurchRequestion';
        DocumentHeaderCondnTxt: Label '<?xml version="1.0" encoding="utf-8" standalone="yes"?><ReportParameters><DataItems><DataItem name="Purchase Requestion Header">%1</DataItem><DataItem name="Purchase Requestion Line">%2</DataItem></DataItems></ReportParameters>', Locked = true;
        DocumentHeaderDocCategoryTxt: Label 'REQDOC';
        DocumentHeaderDocSendForApprovalEventDescTxt: Label 'Approval of a Document Header is requested.';
        DocumentHeaderDocApprReqCancelledEventDescTxt: Label 'An approval request for a Document Header is canceled.';
        DocumentHeaderDocReleasedEventDescTxt: Label 'A Purchase Requestion is released.';

    procedure BuildDocumentHeaderConditions(DocumentNo: Code[10]; Status: Option): Text
    var
        PurchaseRequisitionHeader: Record "Purchase Requisition Header";
        PurchaseRequisitionLine: Record "Purchase Requisition Line";
    begin
        PurchaseRequisitionHeader.SETRANGE(Status, Status);
        EXIT(STRSUBSTNO(DocumentHeaderCondnTxt, workflowsetup.Encode(PurchaseRequisitionHeader.GETVIEW(FALSE)), workflowsetup.Encode(PurchaseRequisitionLine.GETVIEW(FALSE))));
    end;

    procedure CreateApprovalEntryNotificationDocumentHeader(ApprovalEntry: Record "Approval Entry"; WorkflowStepInstance: Record "Workflow Step Instance")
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

    procedure CreateNotificationEntryCodeAfterFinalApproval(): Code[128]
    begin
        EXIT(UPPERCASE('CreateNotificationEntryforSender'));
    end;

    procedure CreateReqPageField(TableId: Integer; FieldId: Integer)
    var
        DynamicRequestPageField: Record "Dynamic Request Page Field";
    begin
        DynamicRequestPageField.INIT;
        DynamicRequestPageField.VALIDATE("Table ID", TableId);
        DynamicRequestPageField.VALIDATE("Field ID", FieldId);
        DynamicRequestPageField.INSERT;

    end;

    procedure InsertDocumentHeaderApprovalWorkflowDetails(VAR Workflow: Record Workflow)
    var
        PurchaseRequisitionHeader: Record "Purchase Requisition Header";
        PurchaseRequisitionLine: Record "Purchase Requisition Line";
        WorkflowStepArgument: Record "Workflow Step Argument";
        WorkflowEventHandling: Codeunit "Workflow Event Handling";
    begin
        InsertTableRelation(DATABASE::"Purchase Requisition Header", PurchaseRequisitionHeader.FieldNo("No."),
         DATABASE::"Purchase Requisition Line", PurchaseRequisitionLine.FieldNo("Document No."));
        // InsertTableRelation(DATABASE::"Purchase Requisition Header", PurchaseRequisitionHeader.FieldNo("No."),
        //  DATABASE::"Purchase Requisition Line", PurchaseRequisitionLine.FieldNo("Document No."));

        workflowsetup.InitWorkflowStepArgument(WorkflowStepArgument,
          WorkflowStepArgument."Approver Type"::Approver, WorkflowStepArgument."Approver Limit Type"::"Approver Chain",
          0, '', BlankDateFormula, TRUE);

        workflowsetup.InsertDocApprovalWorkflowSteps(Workflow,

          BuildDocumentHeaderConditions(PurchaseRequisitionHeader."No.", PurchaseRequisitionHeader.Status::Open),
          RunWorkflowOnSendDocumentHeaderDocForApprovalCode,

          BuildDocumentHeaderConditions(PurchaseRequisitionHeader."No.", PurchaseRequisitionHeader.Status::"Pending Approval"),
          RunWorkflowOnCancelDocumentHeaderApprovalRequestCode,
          WorkflowStepArgument, TRUE);
    end;

    procedure InsertDocumentHeaderApprovalWorkflowTemplate()
    var
        Workflow: Record Workflow;
    begin
        workflowsetup.InsertWorkflowTemplate(Workflow, DocumentHeaderApprWorkflowCodeTxt, DocumentHeaderApprWorkflowDescTxt, DocumentHeaderDocCategoryTxt);
        InsertDocumentHeaderApprovalWorkflowDetails(Workflow);
        workflowsetup.MarkWorkflowAsTemplate(Workflow);
    end;

    //Code for CU 1522(Workflow Request Page Handling)
    procedure InsertDocumentHeaderDetailReqPageFields()
    var
        PurchaseRequisitionHeader: Record "Purchase Requisition Header";
    begin
        InsertReqPageField(DATABASE::"Purchase Requisition Header", PurchaseRequisitionHeader.FIELDNO("No."));
        // InsertReqPageField(DATABASE::"Document Header", DocumentHeader.FIELDNO("Posting Date"));
        InsertReqPageField(DATABASE::"Purchase Requisition Header", PurchaseRequisitionHeader.FIELDNO(Status));
        // InsertReqPageField(DATABASE::"Document Header", DocumentHeader.FIELDNO("Currency Code"));

    end;

    procedure InsertDocumentHeaderLineReqPageFields()
    var
        PurchaseRequisitionLine: Record "Purchase Requisition Line";
    begin
        InsertReqPageField(DATABASE::"Purchase Requisition Line", PurchaseRequisitionLine.FIELDNO("Document No."));
        InsertReqPageField(DATABASE::"Purchase Requisition Line", PurchaseRequisitionLine.FIELDNO("Line No."));

    end;

    procedure InsertReqPageField(TableId: Integer; FieldId: Integer)
    var
        DynamicRequestPageField: Record "Dynamic Request Page Field";
    begin
        IF NOT DynamicRequestPageField.GET(TableId, FieldId) THEN
            CreateReqPageField(TableId, FieldId);
    end;


    procedure InsertSupplyProfile(VAR InventoryProfile: Record "Inventory Profile"; ToDate: Date)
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

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::DocmentWorkflow, 'OnAfterReleaseDocumentHeaderDoc', '', false, false)]

    procedure RunWorkflowOnAfterReleaseDocumentHeaderDoc(VAR PurchaseRequisitionHeader: Record "Purchase Requisition Header")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleaseDocumentHeaderDocCode, PurchaseRequisitionHeader);
    end;

    procedure RunWorkflowOnAfterReleaseDocumentHeaderDocCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleasDocumentHeaderDoc'));
    end;

    procedure RunWorkflowOnCancelDocumentHeaderApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelDocumentHeaderApprovalRequest'));
    end;

    procedure RunWorkflowOnSendDocumentHeaderDocForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendDocumentHeaderDocForApproval'));
    end;

    procedure SendApprovedNotificationReq(Variant: Variant; WorkflowStepInstance: Record "Workflow Step Instance")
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
            CreateApprovalEntryNotificationDocumentHeader(ApprovalEntry, WorkflowStepInstance);
    end;

    local procedure IsSufficientDocumentHeaderApprover(UserSetup: Record "User Setup"; DocumentType: Option; ApprovalAmountLCY: Decimal): Boolean
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        if UserSetup."User ID" = UserSetup."Approver ID" then
            exit(true);
        // if UserSetup."Unlimited Purch. Req. Appr." or
        //    ((ApprovalAmountLCY <= UserSetup."Purch. Req. Amt Approval Limit") and (UserSetup."Purch. Req. Amt Approval Limit" <> 0))
        // then
        //    exit(true);
        //exit(false);
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Workflow Setup", 'OnAddWorkflowCategoriesToLibrary', '', false, false)]
    procedure OnAddWorkflowCategoriesToLibraryCall()
    begin
        workflowsetup.InsertWorkflowCategory(DocumentHeaderDocCategoryTxt, DocumentHeaderDocCategoryDescTxt);
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Workflow Event Handling", 'OnAddWorkflowEventPredecessorsToLibrary', '', false, false)]
    procedure OnAddWorkflowEventPredecessorsToLibraryCall(EventFunctionName: Code[128])
    begin
        case EventFunctionName of
            RunWorkflowOnCancelDocumentHeaderApprovalRequestCode:
                workflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelDocumentHeaderApprovalRequestCode, RunWorkflowOnSendDocumentHeaderDocForApprovalCode);
            workflowEventHandling.RunWorkflowOnApproveApprovalRequestCode:
                workflowEventHandling.AddEventPredecessor(workflowEventHandling.RunWorkflowOnApproveApprovalRequestCode, RunWorkflowOnSendDocumentHeaderDocForApprovalCode);
            workflowEventHandling.RunWorkflowOnRejectApprovalRequestCode:
                workflowEventHandling.AddEventPredecessor(workflowEventHandling.RunWorkflowOnRejectApprovalRequestCode, RunWorkflowOnSendDocumentHeaderDocForApprovalCode);
            workflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode:
                workflowEventHandling.AddEventPredecessor(workflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode, RunWorkflowOnSendDocumentHeaderDocForApprovalCode);
        End;
    End;
    //code for CU 1520 (Workflow Event Handling)

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Workflow Event Handling", 'OnAddWorkflowEventsToLibrary', '', false, false)]
    procedure OnAddWorkflowEventsToLibraryCall()
    begin
        workflowEventHandling.AddEventToLibrary(
          RunWorkflowOnSendDocumentHeaderDocForApprovalCode, DATABASE::"Purchase Requisition Header", DocumentHeaderDocSendForApprovalEventDescTxt, 0, FALSE);

        workflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelDocumentHeaderApprovalRequestCode, DATABASE::"Purchase Requisition Header",
          DocumentHeaderDocApprReqCancelledEventDescTxt, 0, FALSE);

        workflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleaseDocumentHeaderDocCode, DATABASE::"Purchase Requisition Header",
          DocumentHeaderDocReleasedEventDescTxt, 0, FALSE);

    End;

    //code for CU 1521 (Workflow Response Handling)
    [EventSubscriber(ObjectType::Codeunit, codeunit::"Workflow Response Handling", 'OnAddWorkflowResponsesToLibrary', '', false, false)]
    procedure OnAddWorkflowResponsesToLibraryCall()
    var
        workflowResponseHandling: Codeunit "Workflow Response Handling";
        CreateNotifEntrysenderTxt: Label 'Create a notification for sender.';
    begin
        workflowResponseHandling.AddResponseToLibrary(CreateNotificationEntryCodeAfterFinalApproval, 0, CreateNotifEntrysenderTxt, 'GROUP 3');
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Workflow Setup", 'OnAfterInitWorkflowTemplates', '', false, false)]
    local procedure OnAfterInitWorkflowTemplates()
    var
        WorkflowRec: Record Workflow;
    begin
        WorkflowRec.SetRange(Template, true);
        WorkflowRec.SetRange(Category, DocumentHeaderDocCategoryTxt);
        if WorkflowRec.IsEmpty then
            OnInsertWorkflowTemplatesCall();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnAfterIsSufficientApprover', '', false, false)]
    procedure OnAfterIsSufficientApproverCall(UserSetup: Record "User Setup"; ApprovalEntryArgument: Record "Approval Entry"; var IsSufficient: Boolean)
    begin
        case ApprovalEntryArgument."Table ID" of
            DATABASE::"Purchase Requisition Header":
                IsSufficient := IsSufficientDocumentHeaderApprover(UserSetup, 6, ApprovalEntryArgument."Amount (LCY)");
        end;
    end;



    [EventSubscriber(ObjectType::Page, Page::"Document Attachment Factbox", 'OnBeforeDrillDown', '', false, false)]
    procedure OnBeforeDrillDownCall(DocumentAttachment: Record "Document Attachment"; VAR RecRef: RecordRef)
    var
        docHeader: Record "Purchase Requisition Header";
    begin
        case DocumentAttachment."Table ID" of
            DATABASE::"Purchase Requisition Header":
                begin
                    RecRef.OPEN(DATABASE::"Purchase Requisition Header");
                    IF docHeader.GET(DocumentAttachment."No.") THEN
                        RecRef.GETTABLE(docHeader);
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnExecuteWorkflowResponse', '', false, false)]
    procedure OnExecuteWorkflowResponseCall(VAR ResponseExecuted: Boolean; VAR Variant: Variant; xVariant: Variant; ResponseWorkflowStepInstance: Record "Workflow Step Instance")
    var
        WorkflowResponse: Record "Workflow Response";
    begin
        IF WorkflowResponse.GET(ResponseWorkflowStepInstance."Function Name") THEN
            CASE WorkflowResponse."Function Name" OF
                CreateNotificationEntryCodeAfterFinalApproval:
                    begin
                        SendApprovedNotificationReq(Variant, ResponseWorkflowStepInstance);
                        ResponseExecuted := true;
                    End;
            end;
    end;

    //Code for CU 1510(Notification Management)
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Notification Management", 'OnGetDocumentTypeAndNumber', '', false, false)]
    procedure OnGetDocumentTypeAndNumberCall(VAR RecRef: RecordRef; VAR DocumentType: Text; VAR DocumentNo: Text; VAR IsHandled: Boolean);
    var
        FieldRef: FieldRef;
        Reqtext: Label 'DocumentHeader';
    begin
        CASE RecRef.NUMBER OF
            DATABASE::"Purchase Requisition Header":
                BEGIN

                    DocumentType := Reqtext;
                    FieldRef := RecRef.FIELD(1);
                    DocumentNo := FORMAT(FieldRef.VALUE);
                    IsHandled := true;
                end;
        end;
    end;

    //Code for CU 1502(workflow Setup)
    [EventSubscriber(ObjectType::Codeunit, codeunit::"Workflow Setup", 'OnInsertWorkflowTemplates', '', false, false)]
    procedure OnInsertWorkflowTemplatesCall()
    begin
        InsertDocumentHeaderApprovalWorkflowTemplate;
    end;
    //Code for CU 1535(Approvals mgmt.)
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnPopulateApprovalEntryArgument', '', false, false)]
    procedure OnPopulateApprovalEntryArgumentCall(VAR RecRef: RecordRef; VAR ApprovalEntryArgument: Record "Approval Entry"; WorkflowStepInstance: Record "Workflow Step Instance")
    var
        DocumentHeader: Record "Purchase Requisition Header";
    begin
        CASE RecRef.NUMBER OF
            DATABASE::"Purchase Requisition Header":
                BEGIN
                    RecRef.SETTABLE(DocumentHeader);
                    DocumentHeader.CalcFields("Total Amount");
                    ApprovalEntryArgument."Document No." := DocumentHeader."No.";
                    ApprovalEntryArgument.Amount := DocumentHeader."Total Amount";
                    // ApprovalEntryArgument."Currency Code" := DocumentHeader."Currency Code";
                    // ApprovalEntryArgument."Amount (LCY)" := DocumentHeader."Amount (LCY)";
                END;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnSetStatusToPendingApproval', '', false, false)]
    procedure OnSetStatusToPendingApprovalCall(RecRef: RecordRef; VAR Variant: Variant; VAR IsHandled: Boolean)
    var
        DocumentHeader: Record "Purchase Requisition Header";
    begin
        CASE RecRef.NUMBER OF
            DATABASE::"Purchase Requisition Header":
                BEGIN
                    RecRef.SETTABLE(DocumentHeader);
                    DocumentHeader.VALIDATE(Status, DocumentHeader.Status::"Pending Approval");
                    DocumentHeader.MODIFY(TRUE);
                    Variant := DocumentHeader;
                    IsHandled := true;
                END;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Inventory Profile", 'OnTransferToTrackingEntrySourceTypeElseCase', '', false, false)]
    procedure OnTransferToTrackingEntrySourceTypeElseCase(VAR InventoryProfile: Record "Inventory Profile"; VAR ReservationEntry: Record "Reservation Entry"; UseSecondaryFields: Boolean; VAR IsHandled: Boolean)
    begin
        case InventoryProfile."Source Type" of
            DATABASE::"Purchase Requisition Line":
                ReservationEntry.SetSource(DATABASE::"Purchase Requisition Line", InventoryProfile."Source Order Status", InventoryProfile."Source ID", InventoryProfile."Source Ref. No.", '', 0);
        end;
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::DocmentWorkflow, 'OnCancelDocumentHeaderApprovalRequest', '', false, false)]

    procedure RunWorkflowOnCancelDocumentHeaderApprovalRequest(VAR PurchaseRequisitionHeader: Record "Purchase Requisition Header")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelDocumentHeaderApprovalRequestCode, PurchaseRequisitionHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::DocmentWorkflow, 'OnSendDocumentHeaderDocForApproval', '', false, false)]
    procedure RunWorkflowOnSendDocumentHeaderDocForApproval(VAR PurchaseRequisitionHeader: Record "Purchase Requisition Header")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnSendDocumentHeaderDocForApprovalCode, PurchaseRequisitionHeader);
    end;
}
