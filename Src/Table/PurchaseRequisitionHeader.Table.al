Table 50053 "Purchase Requisition Header"
{
    DrillDownPageID = "Purchase Requisitions";
    LookupPageID = "Purchase Requisitions";

    fields
    {
        field(1; "No."; Code[20])
        {
        }
        field(2; Description; Text[80])
        {

            trigger OnValidate()
            begin
                TestStatus;
            end;
        }
        field(3; "Description 2"; Text[80])
        {

            trigger OnValidate()
            begin
                TestStatus;
            end;
        }
        field(4; "Created By"; Code[50])
        {
            TableRelation = "User Setup";
            Editable = false;
            trigger OnValidate()
            begin
                TestStatus;
            end;
        }
        field(5; "Request For"; Code[50])
        {
            //TableRelation = "User Setup";

            trigger OnValidate()
            begin
                TestStatus;
            end;
        }
        field(6; "Approval ID"; Code[50])
        {
            // TableRelation = "Approval Workflow Setup"."User ID" where(Type = const(Requisition),
            //                                                            "Purchase Group" = field("Purchase Group"));

            trigger OnValidate()
            begin
                TestStatus;
            end;
        }
        field(7; "Document Date"; Date)
        {
            Editable = true;
            trigger OnValidate()
            begin
                //TestStatus;
            end;
        }
        field(8; "Receipt Date"; Date)
        {

            trigger OnValidate()
            var

            begin
                if "Receipt Date" < "Document Date" then // AB 250725
                    Error('Receipt date must be greater than document date');
                TestStatus;
            end;
        }
        field(9; "Order Created On"; Date)
        {
            Editable = false;
            trigger OnValidate()
            begin
                TestStatus;
            end;
        }
        field(10; "Quote Created On"; Date)
        {
            Editable = false;

            trigger OnValidate()
            begin
                TestStatus;
            end;
        }
        field(11; Status; Option)
        {
            OptionCaption = 'Open,Pending Approval,Released,Closed';
            OptionMembers = Open,"Pending Approval",Released,Closed;

        }
        field(12; Priority; Option)
        {
            OptionCaption = 'Low,Medium,High';
            OptionMembers = Low,Medium,High;

            trigger OnValidate()
            begin
                TestStatus;
            end;
        }
        field(13; "Requisition Type"; Option)
        {
            OptionCaption = ' ,Maintenance,Fixed Asset,Services';
            OptionMembers = " ",Maintenance,"Fixed Asset",Services;

            trigger OnValidate()
            begin
                TestStatus;
            end;
        }
        field(14; Remarks; Text[100])
        {

            trigger OnValidate()
            begin
                TestStatus;
            end;
        }
        field(15; "Remarks 2"; Text[100])
        {

            trigger OnValidate()
            begin
                TestStatus;
            end;
        }
        field(20; "Shortcut Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1),
                                                          Blocked = const(false));

            trigger OnValidate()
            begin
                TestStatus;
                PurReqLine.Reset();
                PurReqLine.SetRange("Document No.", Rec."No.");
                if PurReqLine.FindSet() then
                    PurReqLine.ModifyAll("Shortcut Dimension 1 Code", Rec."Shortcut Dimension 1 Code");
            end;
        }
        field(21; "Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2),
                                                          Blocked = const(false));

            trigger OnValidate()
            begin
                TestStatus;
                PurReqLine.Reset();
                PurReqLine.SetRange("Document No.", Rec."No.");
                if PurReqLine.FindSet() then
                    PurReqLine.ModifyAll("Shortcut Dimension 2 Code", Rec."Shortcut Dimension 2 Code");
            end;
        }
        field(22; "Shortcut Dimension 3 Code"; Code[20])
        {
            CaptionClass = '1,2,3';
            Caption = 'Shortcut Dimension 3 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3),
                                                          Blocked = const(false));

            trigger OnValidate()
            begin
                TestStatus;
                PurReqLine.Reset();
                PurReqLine.SetRange("Document No.", Rec."No.");
                if PurReqLine.FindSet() then
                    PurReqLine.ModifyAll("Shortcut Dimension 3 Code", Rec."Shortcut Dimension 3 Code");
            end;
        }
        field(23; "Shortcut Dimension 4 Code"; text[50])
        {
            CaptionClass = '1,2,4';
            Caption = 'Shortcut Dimension 4 Code';
            TableRelation = "Dimension Value".Name where("Global Dimension No." = const(4),
                                                          Blocked = const(false));
            ValidateTableRelation = false;
            trigger OnValidate()
            begin
                TestStatus;
            end;
        }
        field(24; "Purchase Group"; Code[20])
        {
            //TableRelation = "Purchase Group";
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3),
                                                          Blocked = const(false));
            trigger OnValidate() // AB 080125
            var
                ApprolWorkFLowSetup: Record 50051;
            begin
                Rec."Shortcut Dimension 3 Code" := Rec."Purchase Group";
            end;
        }
        field(30; "No. Series"; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(31; "Location Code"; Code[10])
        {
            TableRelation = Location;
            trigger OnValidate()
            var
                Rec_Loc: Record Location;
                Rec_DimensionValue: Record "Dimension Value";
                ConvertedInt: Integer;
                ConvertedIntBr: Integer;
            begin
                Rec_Loc.Reset();
                Rec_Loc.SetRange(Code, Rec."Location Code");
                if Rec_Loc.FindFirst() then begin
                    Rec_DimensionValue.Reset();
                    if Evaluate(ConvertedInt, Rec_Loc.Zone_ID) then
                        Rec_DimensionValue.SetRange("Staging Code", ConvertedInt);
                    Rec_DimensionValue.SetRange("Dimension Code", 'ZONE');
                    if Rec_DimensionValue.FindFirst() then
                        Rec.Zone := Rec_DimensionValue.Name;

                    Rec_DimensionValue.Reset();
                    if Evaluate(ConvertedIntBr, Rec_Loc."Devision Code") then
                        Rec_DimensionValue.SetRange("Staging Code", ConvertedIntBr);
                    Rec_DimensionValue.SetRange("Dimension Code", 'DIVISION');
                    if Rec_DimensionValue.FindFirst() then
                        Rec.Divison := Rec_DimensionValue.Name;
                end;
                Rec.Validate("Shortcut Dimension 1 Code", "Location Code");
            end;
        }
        field(32; "Budget Type"; Option)
        {
            OptionMembers = " ","Budgeted","Over Budgeted","Non Budgeted","Non-budgeted Reimbursable";
            // DataClassification = ToBeClassified;
            //Description = '02-03-2023';
            // trigger OnValidate()
            // var
            //     PurReqLine: Record "Purchase Requisition Line";
            // begin
            //     if "Budget Type" = "Budget Type"::"Non-budgeted Reimbursable" then begin
            //         PurReqLine.SetRange("Document No.", "No.");
            //         if PurReqLine.FindSet() then
            //             repeat
            //                 PurReqLine.TestField(PurReqLine."Customer No.");
            //             until PurReqLine.Next() = 0;

            //     end;
            // end;
        }
        field(33; "Total Amount"; Decimal)
        {
            CalcFormula = sum("Purchase Requisition Line".Amount where("Document No." = field("No.")));
            Description = '02-03-2023';
            Editable = false;
            FieldClass = FlowField;
        }
        field(34; "Divison"; Text[50])
        {
            TableRelation = "Dimension Value".Code where("Dimension Code" = const('DIVISION'),
                                                          Blocked = const(false));
            ValidateTableRelation = false;
            trigger OnValidate()
            begin
                TestStatus;
                if Rec.Divison <> '' then
                    if Rec.Divison <> xRec.Divison then
                        Error('Diviaon can not be change');
            end;
        }
        field(35; "Zone"; text[50])
        {
            TableRelation = "Dimension Value".Code where("Dimension Code" = const('ZONE'),
                                                          Blocked = const(false));
            ValidateTableRelation = false;
            trigger OnValidate()
            begin
                TestStatus;
                if Rec.Zone <> '' then
                    if Rec.Zone <> xRec.Zone then
                        Error('Zone can not be change')
            end;
        }
        // field(37; "Approval Comment"; Text[250])
        // {
        //     FieldClass = FlowField;
        //     CalcFormula = Lookup("Approval Comment Line"."Comment" WHERE("Document No." = field("No.")));
        // }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        Error('Purchase Requisiton %1 cannot be deleted', "No."); //06-03-2023
    end;

    trigger OnInsert()
    begin
        PurchSetup.Get;
        PurchSetup.TestField("Requisition Nos.");
        if "No." = '' then
            NoSeriesMgt.InitSeries(PurchSetup."Requisition Nos.", xRec."No. Series", WorkDate, "No.", "No. Series");
        "Document Date" := WorkDate();
        "Created By" := UserId;
    end;

    var
        PurchSetup: Record "Purchases & Payables Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        Text1001: label 'Do you want to create %1 from Requisition %2?';
        Text1002: label 'Quote %1 already created for Requistion Line No. %2';
        Text1003: label 'Order %1 already created for Requistion Line No. %2';
        Text1004: label 'Do you want to create %1 from Requisition %2 for %3?';
        PurReqLine: Record "Purchase Requisition Line";

    procedure CreateDocument(pDocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order"; var pPurReqLines: Record "Purchase Requisition Line")
    var
        DimSetIDP: Integer;
        lPurchHeaderorder: Record "Purchase Header";
        lPurchLine: Record "Purchase Line";
        lPurchSetup: Record "Purchases & Payables Setup";
        lNoSeriesMgt: Codeunit NoSeriesManagement;
        lPurchReqLine: Record "Purchase Requisition Line";
        lPurchReqHdrOrdr: Record "Purchase Requisition Header";
        lLineNo: Integer;
    begin
        if Confirm(Text1001, true, pDocumentType, Rec."No.") then begin

            lPurchSetup.Get;
            lPurchHeaderorder.Init;
            case pDocumentType of
                Pdocumenttype::Quote:
                    begin
                        lPurchHeaderorder.Validate("Document Type", lPurchHeaderorder."document type"::Quote);
                        lPurchHeaderorder.Validate("No.", lNoSeriesMgt.GetNextNo(lPurchSetup."Quote Nos.", WorkDate, true));
                    end;
                Pdocumenttype::Order:
                    begin
                        lPurchHeaderorder.Validate("Document Type", lPurchHeaderorder."document type"::Order);
                        lPurchHeaderorder.Validate("No.", lNoSeriesMgt.GetNextNo(lPurchSetup."Order Nos.", WorkDate, true));
                        // lPurchHeaderorder."Posting Date" := WorkDate; //14-03-2023

                    end;
            end;

            if pPurReqLines.FindFirst then begin
                if lPurchReqHdrOrdr.Get(pPurReqLines."Document No.") then begin
                    lPurchReqHdrOrdr.TestField(Status, lPurchReqHdrOrdr.Status::Released);
                    lPurchReqHdrOrdr.TestField("Shortcut Dimension 1 Code");
                    lPurchReqHdrOrdr.TestField("Shortcut Dimension 2 Code");
                end;
                lPurchHeaderorder.Validate("Buy-from Vendor No.", pPurReqLines."Vendor No.");
                lPurchHeaderorder.Validate("Document Date", lPurchReqHdrOrdr."Document Date");
                lPurchHeaderorder.Validate("Posting Date", WorkDate());
            end;
            // lPurchHeader.Validate("Document Date", WorkDate);
            lPurchHeaderorder.Validate("Location Code", lPurchReqHdrOrdr."Location Code");
            lPurchHeaderorder.Insert;
            // UpdatePurchaseHeaderDimensions(lPurchHeaderorder, DimSetIDP);

            // lPurchHeader.Modify;

            lPurchHeaderorder.Validate("Shortcut Dimension 1 Code", lPurchReqHdrOrdr."Shortcut Dimension 1 Code");
            lPurchHeaderorder.Validate("Shortcut Dimension 2 Code", lPurchReqHdrOrdr."Shortcut Dimension 2 Code");
            lPurchHeaderorder.Validate("Department Code", lPurchReqHdrOrdr."Shortcut Dimension 3 Code");
            lPurchHeaderorder."Requisition No." := pPurReqLines."Document No.";
            lPurchHeaderorder."Purchase Group" := lPurchReqHdrOrdr."Purchase Group";
            // lPurchReqHdrOrdr."Order Created On" := lPurchReqHdrOrdr."Document Date";
            // lPurchHeaderorder."Created By" := UserId; //17-03-2023
            // DimSetIDP := GetNewDimensionSetID(lPurchReqHdrOrdr."Shortcut Dimension 1 Code",
            //                        lPurchReqHdrOrdr."Shortcut Dimension 2 Code",
            //                        lPurchReqHdrOrdr."Shortcut Dimension 3 Code");
            // lPurchHeaderorder."Dimension Set ID" := DimSetIDP;

            lPurchHeaderorder.Modify;
            lPurchReqHdrOrdr."Order Created On" := WorkDate;
            lPurchReqHdrOrdr.Modify();
            lLineNo := 0;
            if pPurReqLines.FindSet(true) then
                repeat
                    lPurchLine.Init;
                    lPurchLine.Validate("Document Type", lPurchHeaderorder."Document Type");
                    lPurchLine.Validate("Document No.", lPurchHeaderorder."No.");
                    lPurchLine."Line No." := lLineNo + 10000;
                    lLineNo := lPurchLine."Line No.";
                    if pPurReqLines.Type = pPurReqLines.Type::"G/L Account" then
                        lPurchLine.Validate(Type, lPurchLine.Type::"G/L Account");
                        
                    if pPurReqLines.Type = pPurReqLines.Type::"Fixed Asset" then
                        lPurchLine.Validate(Type, lPurchLine.Type::"Fixed Asset");

                    lPurchLine.Validate("No.", pPurReqLines."No.");
                    lPurchLine.Description := pPurReqLines.Description; //17-03-2023
                    lPurchLine.Validate(Quantity, pPurReqLines.Quantity);
                    lPurchLine.Validate("Shortcut Dimension 1 Code", pPurReqLines."Shortcut Dimension 1 Code");
                    lPurchLine.Validate("Shortcut Dimension 2 Code", lPurchReqHdrOrdr."Shortcut Dimension 2 Code");
                    lPurchLine.Validate("Shortcut Dimension 3 Code", lPurchReqHdrOrdr."Shortcut Dimension 3 Code");
                    lPurchLine.Validate("Direct Unit Cost", pPurReqLines."Direct Unit Cost");
                    case pPurReqLines.Reimbursable of
                        pPurReqLines.Reimbursable::No:
                            lPurchLine.Reimbursable := lPurchLine.Reimbursable::No;
                        pPurReqLines.Reimbursable::Yes:
                            lPurchLine.Reimbursable := lPurchLine.Reimbursable::Yes;
                        pPurReqLines.Reimbursable::" ":
                            lPurchLine.Reimbursable := lPurchLine.Reimbursable::" ";
                    end;
                    lPurchLine.Insert;
                    if pDocumentType = Pdocumenttype::Quote then begin
                        if pPurReqLines."Quote No." <> '' then
                            Error(Text1002, pPurReqLines."Quote No.", pPurReqLines."Line No.");
                        pPurReqLines."Quote No." := lPurchHeaderorder."No.";
                    end;
                    if pDocumentType = Pdocumenttype::Order then begin
                        if pPurReqLines."Order No." <> '' then
                            Error(Text1003, pPurReqLines."Order No.", pPurReqLines."Line No.");
                        pPurReqLines."Order No." := lPurchHeaderorder."No.";
                    end;
                    pPurReqLines.Modify;
                    if pPurReqLines.Type = pPurReqLines.Type::"G/L Account" then
                        InsertDataPurchaseAmtGL(lPurchLine);
                until pPurReqLines.Next = 0;


        end;
        // DimSetIDP := GetNewDimensionSetID(lPurchReqHdrOrdr."Shortcut Dimension 1 Code",
        //                           lPurchReqHdrOrdr."Shortcut Dimension 2 Code",
        //                           lPurchReqHdrOrdr."Shortcut Dimension 3 Code");
        // lPurchHeaderorder."Dimension Set ID" := DimSetIDP;
        // lPurchHeaderorder.Modify;

    end;

    local procedure InsertDataPurchaseAmtGL(lPurchLine: Record "Purchase Line")
    var
        RecRemaningAmtGL: Record 50027;
        RecRemaningAmtGL2: Record 50027;
        PurchaseHeader: Record "Purchase Header";
        GLAccount: Record "G/L Account";
        PrReqHeader: Record "Purchase Requisition Header";
        GLAccountNo: Code[20];
        FixedAsset: Record "Fixed Asset";
        FAPostingGrop: Record "FA Posting Group";
    begin
        // if lPurchLine.Reimbursable = lPurchLine.Reimbursable::No then begin
        if PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, lPurchLine."Document No.") then;
        case PurReqLine.Type of
            PurReqLine.Type::"G/L Account":
                GLAccountNo := PurReqLine."No.";
            PurReqLine.Type::"Fixed Asset":
                begin
                    FixedAsset.Get(PurReqLine."No.");
                    FAPostingGrop.Get(FixedAsset."FA Posting Group");
                    GLAccountNo := FAPostingGrop."Acquisition Cost Account";
                end;
        end;

        if GLAccount.Get(GLAccountNo) and not GLAccount."Exclude From Approval" then begin
            RecRemaningAmtGL2.SetRange("Document No.", PurchaseHeader."Requisition No.");
            RecRemaningAmtGL2.SetRange("Document Type", RecRemaningAmtGL2."Document Type"::Requistion);
            if RecRemaningAmtGL2.FindSet() then
                RecRemaningAmtGL2.DeleteAll();
            if PrReqHeader.Get(PurchaseHeader."Requisition No.") then;
            // RecRemaningAmtGL2
            RecRemaningAmtGL.Init();
            RecRemaningAmtGL."Document Type" := RecRemaningAmtGL."Document Type"::Pre;
            RecRemaningAmtGL."Document No." := lPurchLine."Document No.";
            RecRemaningAmtGL."Line No." := lPurchLine."Line No.";
            RecRemaningAmtGL."Gl No." := GLAccountNo;
            RecRemaningAmtGL.Description := lPurchLine.Description;
            RecRemaningAmtGL.Quantity := lPurchLine.Quantity;
            RecRemaningAmtGL.Amount := lPurchLine.Amount;
            RecRemaningAmtGL."Posting Date" := lPurchLine."Posting Date";
            RecRemaningAmtGL."Shortcut Dimension Code 1" := lPurchLine."Shortcut Dimension 1 Code";
            RecRemaningAmtGL."Shortcut Dimension Code 2" := lPurchLine."Shortcut Dimension 2 Code";
            RecRemaningAmtGL."Shortcut Dimension Code 3" := lPurchLine."Shortcut Dimension 3 Code";
            RecRemaningAmtGL."Budget Type" := Format(PrReqHeader."Budget Type");
            RecRemaningAmtGL.Insert();
        end;
        // end;
    end;

    local procedure TestStatus()
    begin
        Rec.TestField(Status, Rec.Status::Open);
    end;


    procedure CheckBudget(pPurchReqHeader: Record "Purchase Requisition Header")
    var
        lPurchReqLine: Record "Purchase Requisition Line";
        lGLBudgetEntry: Record "G/L Budget Entry";
        lItemBudgetEntry: Record "Item Budget Entry";
        lFADepreciationBook: Record "FA Depreciation Book";
        lFAPostingGroup: Record "FA Posting Group";
        lFAGLAccount: Code[20];
        lGLAccount: Record "G/L Account";
        lGLBudgEntryAmt: Decimal;
    begin
        lPurchReqLine.Reset;
        lPurchReqLine.SetRange("Document No.", pPurchReqHeader."No.");
        if lPurchReqLine.FindSet then
            repeat
                case lPurchReqLine.Type of
                    // lPurchReqLine.Type::Item:
                    //     begin
                    //         lItemBudgetEntry.Reset;
                    //         lItemBudgetEntry.SetRange("Analysis Area", lItemBudgetEntry."analysis area"::Purchase);
                    //         lItemBudgetEntry.SetRange("Item No.", lPurchReqLine."No.");
                    //         lItemBudgetEntry.SetRange(Date, CalcDate('<-CM>', pPurchReqHeader."Document Date"), CalcDate('<CM>', pPurchReqHeader."Document Date"));
                    //         //lItemBudgetEntry.SETRANGE("Global Dimension 1 Code",pPurchReqHeader."Shortcut Dimension 1 Code");
                    //         lItemBudgetEntry.SetRange("Global Dimension 1 Code", lPurchReqLine."Shortcut Dimension 1 Code");
                    //         lItemBudgetEntry.SetRange("Global Dimension 2 Code", pPurchReqHeader."Shortcut Dimension 2 Code");
                    //         lItemBudgetEntry.SetRange(Status, lItemBudgetEntry.Status::Released);
                    //         if lItemBudgetEntry.FindFirst then begin
                    //             if lItemBudgetEntry."Cost Amount" < GetBudgetAmount(lPurchReqLine, pPurchReqHeader) then
                    //                 Error('The Budget Amount %1 is less then actual amount', lItemBudgetEntry."Cost Amount");
                    //         end else
                    //             Error('Budget is not in Approved Status');
                    //     end;
                    lPurchReqLine.Type::"G/L Account":
                        begin
                            lGLBudgEntryAmt := 0; //02-03-2023
                            lGLBudgetEntry.Reset;
                            lGLBudgetEntry.SetRange("G/L Account No.", lPurchReqLine."No.");
                            lGLBudgetEntry.SetRange(Date, CalcDate('<-CM>', pPurchReqHeader."Document Date"), CalcDate('<CM>', pPurchReqHeader."Document Date"));
                            //lGLBudgetEntry.SETRANGE("Global Dimension 1 Code",pPurchReqHeader."Shortcut Dimension 1 Code");
                            lGLBudgetEntry.SetRange("Global Dimension 1 Code", lPurchReqLine."Shortcut Dimension 1 Code");
                            lGLBudgetEntry.SetRange("Global Dimension 2 Code", pPurchReqHeader."Shortcut Dimension 2 Code");
                            lGLBudgetEntry.SetRange(Status, lGLBudgetEntry.Status::Released);
                            //IF lGLBudgetEntry.FINDFIRST THEN BEGIN
                            //  IF lGLBudgetEntry.Amount < GetBudgetAmount(lPurchReqLine,pPurchReqHeader) THEN
                            if lGLBudgetEntry.FindSet then begin //02-03-2023
                                repeat
                                    lGLBudgEntryAmt += lGLBudgetEntry.Amount;
                                until lGLBudgetEntry.Next = 0;
                                if lGLBudgEntryAmt < GetBudgetAmount(lPurchReqLine, pPurchReqHeader) then
                                    Error('The Budget Amount %1 is less then actual amount', lGLBudgetEntry.Amount);
                            end else begin
                                if lGLAccount.Get(lPurchReqLine."No.") and not (lGLAccount."Exclude From Approval") then
                                    Error('Budget is not in Approved Status');
                            end;
                        end;
                    lPurchReqLine.Type::"Fixed Asset":
                        begin
                            lFAGLAccount := '';
                            lFADepreciationBook.Reset;
                            lFADepreciationBook.SetRange("FA No.", lPurchReqLine."No.");
                            if lFADepreciationBook.FindFirst then begin
                                if lFAPostingGroup.Get(lFADepreciationBook."FA Posting Group") then
                                    lFAGLAccount := lFAPostingGroup."Acquisition Cost Account";
                            end;

                            lGLBudgetEntry.Reset;
                            lGLBudgetEntry.SetRange("G/L Account No.", lFAGLAccount);
                            lGLBudgetEntry.SetRange(Date, CalcDate('<-CM>', pPurchReqHeader."Document Date"), CalcDate('<CM>', pPurchReqHeader."Document Date"));
                            //lGLBudgetEntry.SETRANGE("Global Dimension 1 Code",pPurchReqHeader."Shortcut Dimension 1 Code");
                            lGLBudgetEntry.SetRange("Global Dimension 1 Code", lPurchReqLine."Shortcut Dimension 1 Code");
                            lGLBudgetEntry.SetRange("Global Dimension 2 Code", pPurchReqHeader."Shortcut Dimension 2 Code");
                            lGLBudgetEntry.SetRange(Status, lGLBudgetEntry.Status::Released);
                            if lGLBudgetEntry.FindFirst then begin
                                if lGLBudgetEntry.Amount < GetBudgetAmount(lPurchReqLine, pPurchReqHeader) then
                                    Error('The Budget Amount %1 is less then actual amount', lGLBudgetEntry.Amount);
                            end else begin
                                if lGLAccount.Get(lFAGLAccount) and not (lGLAccount."Exclude From Approval") then
                                    Error('Budget is not in Approved Status');
                            end;
                        end;
                end;
            until lPurchReqLine.Next = 0;
    end;

    local procedure GetBudgetAmount(pPurchReqLine: Record "Purchase Requisition Line"; pPurchReqHdr: Record "Purchase Requisition Header"): Decimal
    var
        lGLEntry: Record "G/L Entry";
        lItemLedgEntry: Record "Item Ledger Entry";
        lBudgetAmount: Decimal;
        lPurchLine: Record "Purchase Line";
        lPurchHdr: Record "Purchase Header";
        lOtherReqLine: Record "Purchase Requisition Line";
        lOtherReqHdr: Record "Purchase Requisition Header";
        lFADepreciationBook: Record "FA Depreciation Book";
        lFAPostingGroup: Record "FA Posting Group";
        lFAGLAccount: Code[20];
    begin
        lBudgetAmount := 0;
        case pPurchReqLine.Type of
            // pPurchReqLine.Type::Item:
            //     begin
            //         lItemLedgEntry.Reset;
            //         lItemLedgEntry.SetRange("Item No.", pPurchReqLine."No.");
            //         lItemLedgEntry.SetRange("Posting Date", CalcDate('<-CM>', pPurchReqHdr."Document Date"), CalcDate('<CM>', pPurchReqHdr."Document Date"));
            //         lItemLedgEntry.SetRange("Global Dimension 1 Code", pPurchReqLine."Shortcut Dimension 1 Code");
            //         lItemLedgEntry.SetRange("Global Dimension 2 Code", pPurchReqHdr."Shortcut Dimension 2 Code");
            //         lItemLedgEntry.SetAutocalcFields("Cost Amount (Actual)");
            //         if lItemLedgEntry.FindSet then
            //             repeat
            //                 lBudgetAmount += (lItemLedgEntry."Cost Amount (Actual)");
            //             until lItemLedgEntry.Next = 0;

            //         lBudgetAmount += pPurchReqLine.Amount;

            //         lPurchLine.Reset;
            //         lPurchLine.SetCurrentkey("Document Type", Type, "No.");
            //         lPurchLine.SetFilter("Document Type", '=%1|%2|%3', lPurchLine."document type"::Order, lPurchLine."document type"::Quote, lPurchLine."document type"::Invoice);
            //         lPurchLine.SetRange("No.", pPurchReqLine."No.");
            //         lPurchLine.SetRange("Posting Date", CalcDate('<-CM>', pPurchReqHdr."Document Date"), CalcDate('<CM>', pPurchReqHdr."Document Date"));
            //         lPurchLine.SetRange("Shortcut Dimension 2 Code", pPurchReqLine."Shortcut Dimension 1 Code");
            //         lPurchLine.SetRange("Shortcut Dimension 2 Code", pPurchReqHdr."Shortcut Dimension 2 Code");
            //         if lPurchLine.FindSet then
            //             repeat
            //                 if lPurchHdr.Get(lPurchLine."Document Type", lPurchLine."Document No.") and
            //                   (lPurchHdr.Status = lPurchHdr.Status::Released) then
            //                     lBudgetAmount += lPurchLine.Amount;
            //             until lPurchLine.Next = 0;

            //         lOtherReqLine.Reset;
            //         lOtherReqLine.SetFilter("Document No.", '<>%1', pPurchReqHdr."No.");
            //         lOtherReqLine.SetRange("No.", pPurchReqLine."No.");
            //         if lOtherReqLine.FindSet then
            //             repeat
            //                 if lOtherReqHdr.Get(lOtherReqLine."Document No.") and (lOtherReqHdr.Status = lOtherReqHdr.Status::Released) and
            //                   (lOtherReqLine."Shortcut Dimension 1 Code" = pPurchReqLine."Shortcut Dimension 1 Code") and
            //                   (lOtherReqHdr."Shortcut Dimension 2 Code" = pPurchReqHdr."Shortcut Dimension 2 Code") then
            //                     lBudgetAmount += lOtherReqLine.Amount;
            //             until lOtherReqLine.Next = 0;

            //     end;
            pPurchReqLine.Type::"G/L Account":
                begin
                    lGLEntry.Reset;
                    lGLEntry.SetRange("G/L Account No.", pPurchReqLine."No.");
                    lGLEntry.SetRange("Posting Date", CalcDate('<-CM>', pPurchReqHdr."Document Date"), CalcDate('<CM>', pPurchReqHdr."Document Date"));
                    //lGLEntry.SETFILTER("Document Type",'=%1|%2',lGLEntry."Document Type"::Invoice,lGLEntry."Document Type"::"Credit Memo"); //21-03-2023
                    lGLEntry.SetRange("Global Dimension 1 Code", pPurchReqLine."Shortcut Dimension 1 Code");
                    //   lGLEntry.SetRange("Global Dimension 2 Code", pPurchReqHdr."Shortcut Dimension 2 Code");
                    if lGLEntry.FindSet then
                        repeat
                            lBudgetAmount += (lGLEntry.Amount);
                        until lGLEntry.Next = 0;

                    lBudgetAmount += pPurchReqLine.Amount;

                    lPurchLine.Reset;
                    lPurchLine.SetCurrentkey("Document Type", Type, "No.");
                    lPurchLine.SetFilter("Document Type", '=%1|%2|%3', lPurchLine."document type"::Order, lPurchLine."document type"::Quote, lPurchLine."document type"::Invoice);
                    lPurchLine.SetRange("No.", pPurchReqLine."No.");
                    lPurchLine.SetRange("Posting Date", CalcDate('<-CM>', pPurchReqHdr."Document Date"), CalcDate('<CM>', pPurchReqHdr."Document Date"));
                    lPurchLine.SetRange("Shortcut Dimension 2 Code", pPurchReqLine."Shortcut Dimension 1 Code");
                    //lPurchLine.SetRange("Shortcut Dimension 2 Code", pPurchReqHdr."Shortcut Dimension 2 Code");
                    if lPurchLine.FindSet then
                        repeat
                            if lPurchHdr.Get(lPurchLine."Document Type", lPurchLine."Document No.") and
                              (lPurchHdr.Status = lPurchHdr.Status::Released) then
                                lBudgetAmount += lPurchLine.Amount;
                        until lPurchLine.Next = 0;

                    lOtherReqLine.Reset;
                    lOtherReqLine.SetFilter("Document No.", '<>%1', pPurchReqHdr."No.");
                    lOtherReqLine.SetRange("No.", pPurchReqLine."No.");
                    if lOtherReqLine.FindSet then
                        repeat
                            if lOtherReqHdr.Get(lOtherReqLine."Document No.") and (lOtherReqHdr.Status = lOtherReqHdr.Status::Released) and
                              (lOtherReqLine."Shortcut Dimension 1 Code" = pPurchReqLine."Shortcut Dimension 1 Code") and
                              (lOtherReqHdr."Shortcut Dimension 2 Code" = pPurchReqHdr."Shortcut Dimension 2 Code") then
                                lBudgetAmount += lOtherReqLine.Amount;
                        until lOtherReqLine.Next = 0;
                end;
            pPurchReqLine.Type::"Fixed Asset":
                begin
                    lFAGLAccount := '';
                    lFADepreciationBook.Reset;
                    lFADepreciationBook.SetRange("FA No.", pPurchReqLine."No.");
                    if lFADepreciationBook.FindFirst then begin
                        if lFAPostingGroup.Get(lFADepreciationBook."FA Posting Group") then
                            lFAGLAccount := lFAPostingGroup."Acquisition Cost Account";
                    end;

                    lGLEntry.Reset;
                    lGLEntry.SetRange("G/L Account No.", lFAGLAccount);
                    lGLEntry.SetRange("Posting Date", CalcDate('<-CM>', pPurchReqHdr."Document Date"), CalcDate('<CM>', pPurchReqHdr."Document Date"));
                    lGLEntry.SetFilter("Document Type", '=%1|%2', lGLEntry."document type"::Invoice, lGLEntry."document type"::"Credit Memo");
                    lGLEntry.SetRange("Global Dimension 1 Code", pPurchReqLine."Shortcut Dimension 1 Code");
                    lGLEntry.SetRange("Global Dimension 2 Code", pPurchReqHdr."Shortcut Dimension 2 Code");
                    if lGLEntry.FindSet then
                        repeat
                            lBudgetAmount += (lGLEntry.Amount);
                        until lGLEntry.Next = 0;

                    lBudgetAmount += pPurchReqLine.Amount;

                    lPurchLine.Reset;
                    lPurchLine.SetCurrentkey("Document Type", Type, "No.");
                    lPurchLine.SetFilter("Document Type", '=%1|%2|%3', lPurchLine."document type"::Order, lPurchLine."document type"::Quote, lPurchLine."document type"::Invoice);
                    lPurchLine.SetRange("No.", lFAGLAccount);
                    lPurchLine.SetRange("Posting Date", CalcDate('<-CM>', pPurchReqHdr."Document Date"), CalcDate('<CM>', pPurchReqHdr."Document Date"));
                    lPurchLine.SetRange("Shortcut Dimension 2 Code", pPurchReqLine."Shortcut Dimension 1 Code");
                    lPurchLine.SetRange("Shortcut Dimension 2 Code", pPurchReqHdr."Shortcut Dimension 2 Code");
                    if lPurchLine.FindSet then
                        repeat
                            if lPurchHdr.Get(lPurchLine."Document Type", lPurchLine."Document No.") and
                              (lPurchHdr.Status = lPurchHdr.Status::Released) then
                                lBudgetAmount += lPurchLine.Amount;
                        until lPurchLine.Next = 0;

                    lOtherReqLine.Reset;
                    lOtherReqLine.SetFilter("Document No.", '<>%1', pPurchReqHdr."No.");
                    lOtherReqLine.SetRange("No.", pPurchReqLine."No.");
                    if lOtherReqLine.FindSet then
                        repeat
                            if lOtherReqHdr.Get(lOtherReqLine."Document No.") and (lOtherReqHdr.Status = lOtherReqHdr.Status::Released) and
                              (lOtherReqLine."Shortcut Dimension 1 Code" = pPurchReqLine."Shortcut Dimension 1 Code") and
                              (lOtherReqHdr."Shortcut Dimension 2 Code" = pPurchReqHdr."Shortcut Dimension 2 Code") then
                                lBudgetAmount += lOtherReqLine.Amount;
                        until lOtherReqLine.Next = 0;
                end;
        end;

        exit(lBudgetAmount);
    end;


    procedure CreateDocumentForMultiVendor(pDocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order"; var pPurReqLines: Record "Purchase Requisition Line")
    var
        DimMgt: Codeunit DimensionManagement;
        DimSetEntry: Record "Dimension Set Entry";
        DimSetID: Integer;
        lPurchHeader: Record "Purchase Header";
        lPurchLine: Record "Purchase Line";
        lPurchSetup: Record "Purchases & Payables Setup";
        lNoSeriesMgt: Codeunit NoSeriesManagement;
        lPurchReqLine: Record "Purchase Requisition Line";
        lPurchReqHdr: Record "Purchase Requisition Header";
        Text001: label '&Vendor 1,&Vendor 2,&Vendor 3,&All Vendors';
        Selection: Integer;
        Vendor1: Boolean;
        Vendor2: Boolean;
        Vendor3: Boolean;
        AllVendor: Boolean;
        SelectionText: Text;
        lError001: label 'Quotation%1 already exist for %2 in Line No. %3.';
        VendorCode1: Code[20];
        VendorCode2: Code[20];
        VendorCode3: Code[20];
        lLineNo: Integer;
    begin
        Selection := StrMenu(Text001, 4);
        if Selection = 0 then
            exit;
        Vendor1 := Selection in [1, 4];
        Vendor2 := Selection in [2, 4];
        Vendor3 := Selection in [3, 4];
        AllVendor := Selection in [4, 4];

        if AllVendor then begin
            Vendor1 := true;
            Vendor2 := true;
            Vendor3 := true;
        end;

        if Vendor1 then begin
            SelectionText := 'Vendor 1';
            VendorCode1 := '';
            if pPurReqLines.FindSet then
                repeat
                    if pPurReqLines."Quote No." <> '' then
                        Error(lError001, pPurReqLines."Quote No.", pPurReqLines."Vendor No.", pPurReqLines."Line No.");
                    if (VendorCode1 <> '') and (VendorCode1 <> pPurReqLines."Vendor No.") then
                        Error('Please select all lines having same Vendor 1');
                    VendorCode1 := pPurReqLines."Vendor No.";
                until pPurReqLines.Next = 0;
        end;

        if Vendor2 then begin
            SelectionText := 'Vendor 2';
            VendorCode2 := '';
            if pPurReqLines.FindSet then
                repeat
                    if pPurReqLines."Quote No. 2" <> '' then
                        Error(lError001, pPurReqLines."Quote No. 2", pPurReqLines."Vendor No. 2", pPurReqLines."Line No.");
                    if (VendorCode2 <> '') and (VendorCode2 <> pPurReqLines."Vendor No. 2") then
                        Error('Please select all lines having same Vendor 2');
                    VendorCode2 := pPurReqLines."Vendor No. 2";
                until pPurReqLines.Next = 0;
        end;

        if Vendor3 then begin
            SelectionText := 'Vendor 3';
            VendorCode3 := '';
            if pPurReqLines.FindSet then
                repeat
                    if pPurReqLines."Quote No. 3" <> '' then
                        Error(lError001, pPurReqLines."Quote No. 3", pPurReqLines."Vendor No. 3", pPurReqLines."Line No.");
                    if (VendorCode3 <> '') and (VendorCode3 <> pPurReqLines."Vendor No. 3") then
                        Error('Please select all lines having same Vendor 3');
                    VendorCode3 := pPurReqLines."Vendor No. 3";
                until pPurReqLines.Next = 0;
        end;

        if AllVendor then begin
            SelectionText := 'All Vendors';
            VendorCode1 := '';
            VendorCode2 := '';
            VendorCode3 := '';
            if pPurReqLines.FindSet then
                repeat
                    if pPurReqLines."Quote No." <> '' then
                        Error(lError001, pPurReqLines."Quote No.", pPurReqLines."Vendor No.", pPurReqLines."Line No.");
                    if pPurReqLines."Quote No. 2" <> '' then
                        Error(lError001, pPurReqLines."Quote No. 2", pPurReqLines."Vendor No. 2", pPurReqLines."Line No.");
                    if pPurReqLines."Quote No. 3" <> '' then
                        Error(lError001, pPurReqLines."Quote No. 3", pPurReqLines."Vendor No. 3", pPurReqLines."Line No.");

                    if (VendorCode1 <> '') and (VendorCode1 <> pPurReqLines."Vendor No.") then
                        Error('Please select all lines having same Vendor 1');
                    VendorCode1 := pPurReqLines."Vendor No.";
                    if (VendorCode2 <> '') and (VendorCode2 <> pPurReqLines."Vendor No. 2") then
                        Error('Please select all lines having same Vendor 2');
                    VendorCode2 := pPurReqLines."Vendor No. 2";
                    if (VendorCode3 <> '') and (VendorCode3 <> pPurReqLines."Vendor No. 3") then
                        Error('Please select all lines having same Vendor 3');
                    VendorCode3 := pPurReqLines."Vendor No. 3";
                until pPurReqLines.Next = 0;
        end;

        if Confirm(Text1004, true, pDocumentType, Rec."No.", SelectionText) then begin
            if Vendor1 then begin
                lPurchSetup.Get;
                if pPurReqLines."Contact 1" <> '' then
                    Error('Contact 1 No. Should be Black for Create Qutoe through Vendor');
                lPurchHeader.Init;
                case pDocumentType of
                    Pdocumenttype::Quote:
                        begin
                            lPurchHeader.Validate("Document Type", lPurchHeader."document type"::Quote);
                            lPurchHeader.Validate("No.", lNoSeriesMgt.GetNextNo(lPurchSetup."Quote Nos.", WorkDate, true));
                        end;
                    Pdocumenttype::Order:
                        begin
                            lPurchHeader.Validate("Document Type", lPurchHeader."document type"::Order);
                            lPurchHeader.Validate("No.", lNoSeriesMgt.GetNextNo(lPurchSetup."Order Nos.", WorkDate, true));
                        end;
                end;
                if pPurReqLines.FindFirst then begin
                    if lPurchReqHdr.Get(pPurReqLines."Document No.") then begin
                        lPurchReqHdr.TestField(Status, lPurchReqHdr.Status::Released);
                        lPurchReqHdr.TestField("Shortcut Dimension 1 Code");
                        lPurchReqHdr.TestField("Shortcut Dimension 2 Code");
                    end;
                    lPurchHeader.Validate("Buy-from Vendor No.", pPurReqLines."Vendor No.");
                end;
                lPurchHeader.Validate("Document Date", WorkDate);
                lPurchHeader."Created By" := UserId; //17-03-2023
                                                     // Collect Dimensions


                lPurchHeader.Insert;
                DimSetID := GetNewDimensionSetID(lPurchReqHdr."Shortcut Dimension 1 Code",
                                     lPurchReqHdr."Shortcut Dimension 2 Code",
                                     lPurchReqHdr."Shortcut Dimension 3 Code"); // Custom function to create a Dimension Set ID
                lPurchHeader."Dimension Set ID" := DimSetID;
                lPurchHeader.Modify();
                lPurchHeader.Validate("Department Code", lPurchReqHdr."Shortcut Dimension 3 Code");
                lPurchHeader.Validate("Location Code", lPurchReqHdr."Location Code");
                lPurchHeader."Requisition No." := pPurReqLines."Document No.";
                lPurchHeader."PR Customer No." := pPurReqLines."Customer No.";
                lPurchReqHdr."Quote Created On" := WorkDate();// AB 090125
                //lPurchReqHdr."Order Created On" := lPurchReqHdr."Document Date";
                lPurchReqHdr.Modify();
                lPurchHeader."Purchase Group" := lPurchReqHdr."Purchase Group";
                lPurchHeader.Validate("Shortcut Dimension 1 Code", lPurchReqHdr."Shortcut Dimension 1 Code");
                lPurchHeader.Validate("Shortcut Dimension 2 Code", lPurchReqHdr."Shortcut Dimension 2 Code");
                lPurchHeader.Modify;
                lLineNo := 0;
                if pPurReqLines.FindSet(true) then
                    repeat
                        lPurchLine.Init;
                        lPurchLine.Validate("Document Type", lPurchHeader."Document Type");
                        lPurchLine.Validate("Document No.", lPurchHeader."No.");
                        lPurchLine."Line No." := lLineNo + 10000;
                        lLineNo := lPurchLine."Line No.";
                        lPurchLine.Validate(Type, pPurReqLines.Type);
                        lPurchLine.Validate("No.", pPurReqLines."No.");
                        lPurchLine.Validate(Quantity, pPurReqLines.Quantity);
                        lPurchLine.Validate("Shortcut Dimension 1 Code", pPurReqLines."Shortcut Dimension 1 Code");
                        lPurchLine.Validate("Shortcut Dimension 2 Code", lPurchReqHdr."Shortcut Dimension 2 Code");
                        lPurchLine.Validate("Shortcut Dimension 3 Code", pPurReqLines."Shortcut Dimension 3 Code");
                        lPurchLine.Validate("Direct Unit Cost", pPurReqLines."Direct Unit Cost");
                        case pPurReqLines.Reimbursable of
                            pPurReqLines.Reimbursable::No:
                                lPurchLine.Reimbursable := lPurchLine.Reimbursable::No;
                            pPurReqLines.Reimbursable::Yes:
                                lPurchLine.Reimbursable := lPurchLine.Reimbursable::Yes;
                            pPurReqLines.Reimbursable::" ":
                                lPurchLine.Reimbursable := lPurchLine.Reimbursable::" ";
                        end;

                        lPurchLine.Insert;
                        if pDocumentType = Pdocumenttype::Quote then begin
                            if pPurReqLines."Quote No." <> '' then
                                Error(Text1002, pPurReqLines."Quote No.", pPurReqLines."Line No.");
                            pPurReqLines."Quote No." := lPurchHeader."No.";
                        end;
                        if pDocumentType = Pdocumenttype::Order then begin
                            if pPurReqLines."Order No." <> '' then
                                Error(Text1003, pPurReqLines."Order No.", pPurReqLines."Line No.");
                            pPurReqLines."Order No." := lPurchHeader."No.";
                        end;
                        pPurReqLines.Modify;
                    until pPurReqLines.Next = 0;
            end;

            if Vendor2 then begin
                lPurchSetup.Get;
                if pPurReqLines."Contact 2" <> '' then
                    Error('Contact 2 No. Should be Black for Create Qutoe through Vendor');
                lPurchHeader.Init;
                case pDocumentType of
                    Pdocumenttype::Quote:
                        begin
                            lPurchHeader.Validate("Document Type", lPurchHeader."document type"::Quote);
                            lPurchHeader.Validate("No.", lNoSeriesMgt.GetNextNo(lPurchSetup."Quote Nos.", WorkDate, true));
                        end;
                    Pdocumenttype::Order:
                        begin
                            lPurchHeader.Validate("Document Type", lPurchHeader."document type"::Order);
                            lPurchHeader.Validate("No.", lNoSeriesMgt.GetNextNo(lPurchSetup."Order Nos.", WorkDate, true));
                        end;
                end;
                if pPurReqLines.FindFirst then begin
                    if lPurchReqHdr.Get(pPurReqLines."Document No.") then begin
                        lPurchReqHdr.TestField(Status, lPurchReqHdr.Status::Released);
                        lPurchReqHdr.TestField("Shortcut Dimension 1 Code");
                        lPurchReqHdr.TestField("Shortcut Dimension 2 Code");
                    end;
                    lPurchHeader.Validate("Buy-from Vendor No.", pPurReqLines."Vendor No. 2");
                end;
                lPurchHeader.Validate("Document Date", WorkDate);
                lPurchHeader."Created By" := UserId; //17-03-2023
                lPurchHeader.Insert;
                DimSetID := GetNewDimensionSetID(lPurchReqHdr."Shortcut Dimension 1 Code",
                                    lPurchReqHdr."Shortcut Dimension 2 Code",
                                    lPurchReqHdr."Shortcut Dimension 3 Code"); // Custom function to create a Dimension Set ID

                // Insert Dimension Set Entries for the Shortcut Dimensions
                //   InsertDimensionEntry(DimSetID, 'PROJECT', lPurchReqHdr."Shortcut Dimension 1 Code");
                //   InsertDimensionEntry(DimSetID, 'MONTH', lPurchReqHdr."Shortcut Dimension 2 Code");
                //   InsertDimensionEntry(DimSetID, 'DEPARTMENT', lPurchReqHdr."Shortcut Dimension 3 Code");

                // Link the Dimension Set ID to the Purchase Header
                lPurchHeader."Dimension Set ID" := DimSetID;
                lPurchHeader.Modify();
                lPurchHeader.Validate("Department Code", lPurchReqHdr."Shortcut Dimension 3 Code");
                lPurchHeader.Validate("Location Code", lPurchReqHdr."Location Code");
                lPurchHeader."Requisition No." := pPurReqLines."Document No.";
                lPurchHeader."PR Customer No." := pPurReqLines."Customer No.";
                lPurchHeader."Purchase Group" := lPurchReqHdr."Purchase Group";
                lPurchReqHdr."Order Created On" := lPurchReqHdr."Document Date";
                lPurchHeader.Modify;
                lLineNo := 0;
                if pPurReqLines.FindSet(true) then
                    repeat
                        lPurchLine.Init;
                        lPurchLine.Validate("Document Type", lPurchHeader."Document Type");
                        lPurchLine.Validate("Document No.", lPurchHeader."No.");
                        lPurchLine."Line No." := lLineNo + 10000;
                        lLineNo := lPurchLine."Line No.";
                        lPurchLine.Validate(Type, pPurReqLines.Type);
                        lPurchLine.Validate("No.", pPurReqLines."No.");
                        lPurchLine.Validate(Quantity, pPurReqLines.Quantity);
                        lPurchLine.Validate("Shortcut Dimension 1 Code", pPurReqLines."Shortcut Dimension 1 Code");
                        lPurchLine.Validate("Shortcut Dimension 2 Code", lPurchReqHdr."Shortcut Dimension 2 Code");
                        lPurchLine.Validate("Direct Unit Cost", pPurReqLines."Direct Unit Cost");
                        lPurchLine.Insert;
                        if pDocumentType = Pdocumenttype::Quote then begin
                            if pPurReqLines."Quote No. 2" <> '' then
                                Error(Text1002, pPurReqLines."Quote No. 2", pPurReqLines."Line No.");
                            pPurReqLines."Quote No. 2" := lPurchHeader."No.";
                        end;
                        if pDocumentType = Pdocumenttype::Order then begin
                            if pPurReqLines."Order No." <> '' then
                                Error(Text1003, pPurReqLines."Order No.", pPurReqLines."Line No.");
                            pPurReqLines."Order No." := lPurchHeader."No.";
                        end;
                        pPurReqLines.Modify;
                    until pPurReqLines.Next = 0;
            end;

            if Vendor3 then begin
                lPurchSetup.Get;
                if pPurReqLines."Contact 3" <> '' then
                    Error('Contact 3 No. Should be Black for Create Qutoe through Vendor');
                lPurchHeader.Init;
                case pDocumentType of
                    Pdocumenttype::Quote:
                        begin
                            lPurchHeader.Validate("Document Type", lPurchHeader."document type"::Quote);
                            lPurchHeader.Validate("No.", lNoSeriesMgt.GetNextNo(lPurchSetup."Quote Nos.", WorkDate, true));
                        end;
                    Pdocumenttype::Order:
                        begin
                            lPurchHeader.Validate("Document Type", lPurchHeader."document type"::Order);
                            lPurchHeader.Validate("No.", lNoSeriesMgt.GetNextNo(lPurchSetup."Order Nos.", WorkDate, true));
                        end;
                end;
                if pPurReqLines.FindFirst then begin
                    if lPurchReqHdr.Get(pPurReqLines."Document No.") then begin
                        lPurchReqHdr.TestField(Status, lPurchReqHdr.Status::Released);
                        lPurchReqHdr.TestField("Shortcut Dimension 1 Code");
                        lPurchReqHdr.TestField("Shortcut Dimension 2 Code");
                    end;
                    lPurchHeader.Validate("Buy-from Vendor No.", pPurReqLines."Vendor No. 3");
                end;
                lPurchHeader.Validate("Document Date", WorkDate);
                lPurchHeader."Created By" := UserId; //17-03-2023
                lPurchHeader.Insert;
                DimSetID := GetNewDimensionSetID(lPurchReqHdr."Shortcut Dimension 1 Code",
                                    lPurchReqHdr."Shortcut Dimension 2 Code",
                                    lPurchReqHdr."Shortcut Dimension 3 Code");// Custom function to create a Dimension Set ID

                // Insert Dimension Set Entries for the Shortcut Dimensions
                //  InsertDimensionEntry(DimSetID, 'PROJECT', lPurchReqHdr."Shortcut Dimension 1 Code");
                //  InsertDimensionEntry(DimSetID, 'MONTH', lPurchReqHdr."Shortcut Dimension 2 Code");
                //  InsertDimensionEntry(DimSetID, 'DEPARTMENT', lPurchReqHdr."Shortcut Dimension 3 Code");

                // Link the Dimension Set ID to the Purchase Header
                lPurchHeader."Dimension Set ID" := DimSetID;
                lPurchHeader.Modify();
                lPurchHeader.Validate("Department Code", lPurchReqHdr."Shortcut Dimension 3 Code");
                lPurchHeader.Validate("Location Code", lPurchReqHdr."Location Code");
                lPurchHeader."Requisition No." := pPurReqLines."Document No.";
                lPurchHeader."PR Customer No." := pPurReqLines."Customer No.";
                lPurchHeader."Purchase Group" := lPurchReqHdr."Purchase Group";
                lPurchReqHdr."Order Created On" := lPurchReqHdr."Document Date";
                lPurchHeader.Modify;
                lLineNo := 0;
                if pPurReqLines.FindSet(true) then
                    repeat
                        lPurchLine.Init;
                        lPurchLine.Validate("Document Type", lPurchHeader."Document Type");
                        lPurchLine.Validate("Document No.", lPurchHeader."No.");
                        lPurchLine."Line No." := lLineNo + 10000;
                        lLineNo := lPurchLine."Line No.";
                        lPurchLine.Validate(Type, pPurReqLines.Type);
                        lPurchLine.Validate("No.", pPurReqLines."No.");
                        lPurchLine.Validate(Quantity, pPurReqLines.Quantity);
                        lPurchLine.Validate("Shortcut Dimension 1 Code", pPurReqLines."Shortcut Dimension 1 Code");
                        lPurchLine.Validate("Shortcut Dimension 2 Code", lPurchReqHdr."Shortcut Dimension 2 Code");
                        lPurchLine.Validate("Direct Unit Cost", pPurReqLines."Direct Unit Cost");
                        lPurchLine.Insert;
                        if pDocumentType = Pdocumenttype::Quote then begin
                            if pPurReqLines."Quote No. 3" <> '' then
                                Error(Text1002, pPurReqLines."Quote No. 3", pPurReqLines."Line No.");
                            pPurReqLines."Quote No. 3" := lPurchHeader."No.";
                        end;
                        if pDocumentType = Pdocumenttype::Order then begin
                            if pPurReqLines."Order No." <> '' then
                                Error(Text1003, pPurReqLines."Order No.", pPurReqLines."Line No.");
                            pPurReqLines."Order No." := lPurchHeader."No.";
                        end;
                        pPurReqLines.Modify;
                    until pPurReqLines.Next = 0;
            end;

        end;
    end;

    procedure CreateDocumentForMultiContact(pDocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order"; var pPurReqLines: Record "Purchase Requisition Line")
    var
        DimSetID: Integer;
        Rec_PurchHeader: Record "Purchase Header";
        Rec_PurchLine: Record "Purchase Line";
        Rec_PurchSetup: Record "Purchases & Payables Setup";
        Rec_NoSeriesMgt: Codeunit NoSeriesManagement;
        Rec_PurchReqLine: Record "Purchase Requisition Line";
        Rec_PurchReqHdr: Record "Purchase Requisition Header";
        Text0001: label '&Contact 1,&Contact 2,&Contact 3,&All Contact';
        Selection: Integer;
        Contact1: Boolean;
        Contact2: Boolean;
        Contact3: Boolean;
        AllContact: Boolean;
        SelectionText: Text;
        lError0001: label 'Quotation%1 already exist for %2 in Line No. %3.';
        ContactCode1: Code[20];
        ContactCode2: Code[20];
        ContactCode3: Code[20];
        lastLineNo: Integer;
    begin
        Selection := StrMenu(Text0001, 4);
        if Selection = 0 then
            exit;
        Contact1 := Selection in [1, 4];
        Contact2 := Selection in [2, 4];
        Contact3 := Selection in [3, 4];
        AllContact := Selection in [4, 4];

        if AllContact then begin
            Contact1 := true;
            Contact2 := true;
            Contact3 := true;
        end;

        if Contact1 then begin
            SelectionText := 'Contact 1';
            ContactCode1 := '';
            if pPurReqLines.FindSet then
                repeat
                    if pPurReqLines."Quote No." <> '' then
                        Error(lError0001, pPurReqLines."Quote No.", pPurReqLines."Contact 1", pPurReqLines."Line No.");
                    if (ContactCode1 <> '') and (ContactCode1 <> pPurReqLines."Contact 1") then
                        Error('Please select all lines having same Contact 1');
                    ContactCode1 := pPurReqLines."Contact 1";
                until pPurReqLines.Next = 0;
        end;

        if Contact2 then begin
            SelectionText := 'Contact 2';
            ContactCode2 := '';
            if pPurReqLines.FindSet then
                repeat
                    if pPurReqLines."Quote No. 2" <> '' then
                        Error(lError0001, pPurReqLines."Quote No. 2", pPurReqLines."Contact 2", pPurReqLines."Line No.");
                    if (ContactCode2 <> '') and (ContactCode2 <> pPurReqLines."Contact 2") then
                        Error('Please select all lines having same Contact 2');
                    ContactCode2 := pPurReqLines."Contact 2";
                until pPurReqLines.Next = 0;
        end;

        if Contact3 then begin
            SelectionText := 'Contact 3';
            ContactCode3 := '';
            if pPurReqLines.FindSet then
                repeat
                    if pPurReqLines."Quote No. 3" <> '' then
                        Error(lError0001, pPurReqLines."Quote No. 3", pPurReqLines."Contact 3", pPurReqLines."Line No.");
                    if (ContactCode3 <> '') and (ContactCode3 <> pPurReqLines."Contact 3") then
                        Error('Please select all lines having same Contact 3');
                    ContactCode3 := pPurReqLines."Contact 3";
                until pPurReqLines.Next = 0;
        end;

        if AllContact then begin
            SelectionText := 'All Contact';
            ContactCode1 := '';
            ContactCode2 := '';
            ContactCode3 := '';
            if pPurReqLines.FindSet then
                repeat
                    if pPurReqLines."Quote No." <> '' then
                        Error(lError0001, pPurReqLines."Quote No.", pPurReqLines."Contact 1", pPurReqLines."Line No.");
                    if pPurReqLines."Quote No. 2" <> '' then
                        Error(lError0001, pPurReqLines."Quote No. 2", pPurReqLines."Contact 2", pPurReqLines."Line No.");
                    if pPurReqLines."Quote No. 3" <> '' then
                        Error(lError0001, pPurReqLines."Quote No. 3", pPurReqLines."Contact 3", pPurReqLines."Line No.");

                    if (ContactCode1 <> '') and (ContactCode1 <> pPurReqLines."Contact 1") then
                        Error('Please select all lines having same Contact 1');
                    ContactCode1 := pPurReqLines."Contact 1";
                    if (ContactCode2 <> '') and (ContactCode2 <> pPurReqLines."Contact 2") then
                        Error('Please select all lines having same Contact 2');
                    ContactCode2 := pPurReqLines."Contact 2";
                    if (ContactCode3 <> '') and (ContactCode3 <> pPurReqLines."Contact 3") then
                        Error('Please select all lines having same Contact 3');
                    ContactCode3 := pPurReqLines."Contact 3";
                until pPurReqLines.Next = 0;
        end;

        if Confirm(Text1004, true, pDocumentType, Rec."No.", SelectionText) then begin
            if Contact1 then begin
                Rec_PurchSetup.Get;
                if pPurReqLines."Vendor No." <> '' then
                    Error('vendor No. Should be Black for Create Qutoe through Contact');
                Rec_PurchHeader.Init;
                case pDocumentType of
                    Pdocumenttype::Quote:
                        begin
                            Rec_PurchHeader.Validate("Document Type", Rec_PurchHeader."document type"::Quote);
                            Rec_PurchHeader.Validate("No.", Rec_NoSeriesMgt.GetNextNo(Rec_PurchSetup."Quote Nos.", WorkDate, true));
                        end;
                    Pdocumenttype::Order:
                        begin
                            Rec_PurchHeader.Validate("Document Type", Rec_PurchHeader."document type"::Order);
                            Rec_PurchHeader.Validate("No.", Rec_NoSeriesMgt.GetNextNo(Rec_PurchSetup."Order Nos.", WorkDate, true));
                        end;
                end;

                if pPurReqLines.FindFirst then begin
                    if Rec_PurchReqHdr.Get(pPurReqLines."Document No.") then begin
                        Rec_PurchReqHdr.TestField(Status, Rec_PurchReqHdr.Status::Released);
                        Rec_PurchReqHdr.TestField("Shortcut Dimension 1 Code");
                        Rec_PurchReqHdr.TestField("Shortcut Dimension 2 Code");
                    end;
                    Rec_PurchHeader."Buy-from Contact No." := pPurReqLines."Contact 1";
                end;
                Rec_PurchHeader.Validate("Document Date", WorkDate);
                Rec_PurchHeader."Created By" := UserId;
                Rec_PurchHeader.Validate("Location Code", Rec_PurchReqHdr."Location Code");
                Rec_PurchHeader.Insert;
                // DimSetID := GetNewDimensionSetID(Rec_PurchReqHdr."Shortcut Dimension 1 Code",
                //                      Rec_PurchReqHdr."Shortcut Dimension 2 Code",
                //                      Rec_PurchReqHdr."Shortcut Dimension 3 Code"); // Custom function to create a Dimension Set ID

                // Insert Dimension Set Entries for the Shortcut Dimensions
                // InsertDimensionEntry(DimSetID, 'PROJECT', Rec_PurchReqHdr."Shortcut Dimension 1 Code");
                // InsertDimensionEntry(DimSetID, 'MONTH', Rec_PurchReqHdr."Shortcut Dimension 2 Code");
                // InsertDimensionEntry(DimSetID, 'DEPARTMENT', Rec_PurchReqHdr."Shortcut Dimension 3 Code");

                // Link the Dimension Set ID to the Purchase Header
                // Rec_PurchHeader."Dimension Set ID" := DimSetID;
                // Rec_PurchHeader.Modify();
                Rec_PurchHeader.Validate("Shortcut Dimension 1 Code", Rec_PurchReqHdr."Shortcut Dimension 1 Code");
                Rec_PurchHeader.Validate("Shortcut Dimension 2 Code", Rec_PurchReqHdr."Shortcut Dimension 2 Code");
                Rec_PurchHeader.Validate("Department Code", Rec_PurchReqHdr."Shortcut Dimension 3 Code");

                Rec_PurchHeader."Requisition No." := pPurReqLines."Document No.";
                Rec_PurchHeader."PR Customer No." := pPurReqLines."Customer No.";
                Rec_PurchHeader."Purchase Group" := Rec_PurchReqHdr."Purchase Group";
                Rec_PurchHeader."Vendor Posting Group" := 'DOMESTIC';
                Rec_PurchHeader.Validate("Location Code", pPurReqLines."Location Code");
                Rec_PurchReqHdr."Order Created On" := Rec_PurchReqHdr."Document Date";
                Rec_PurchReqHdr."Quote Created On" := WorkDate;

                Rec_PurchHeader.Modify;
                lastLineNo := 0;
                if pPurReqLines.FindSet(true) then
                    repeat
                        Rec_PurchLine.Init;
                        Rec_PurchLine.Validate("Document Type", Rec_PurchHeader."Document Type");
                        Rec_PurchLine.Validate("Document No.", Rec_PurchHeader."No.");
                        Rec_PurchLine."Line No." := lastLineNo + 10000;
                        lastLineNo := Rec_PurchLine."Line No.";
                        Rec_PurchLine.Validate(Type, pPurReqLines.Type);
                        Rec_PurchLine."No." := pPurReqLines."No.";
                        Rec_PurchLine.Description := pPurReqLines.Description;
                        Rec_PurchLine.Validate(Quantity, pPurReqLines.Quantity);
                        //Rec_PurchLine."Posting Group" := 'DOMESTIC';
                        Rec_PurchLine.Validate("Shortcut Dimension 1 Code", pPurReqLines."Shortcut Dimension 1 Code");
                        Rec_PurchLine.Validate("Shortcut Dimension 2 Code", Rec_PurchHeader."Shortcut Dimension 2 Code");
                        Rec_PurchLine.Validate("Shortcut Dimension 3 Code", pPurReqLines."Shortcut Dimension 3 Code");
                        Rec_PurchLine.Validate("Direct Unit Cost", pPurReqLines."Direct Unit Cost");
                        Rec_PurchLine.Validate("Unit Cost", pPurReqLines."Unit Cost (LCY)");
                        Rec_PurchLine.Validate("Location Code", pPurReqLines."Location Code");
                        Rec_PurchLine.Reimbursable := pPurReqLines.Reimbursable;
                        Rec_PurchLine.Insert;
                        if pDocumentType = Pdocumenttype::Quote then begin
                            if pPurReqLines."Quote No." <> '' then
                                Error(Text1002, pPurReqLines."Quote No.", pPurReqLines."Line No.");
                            pPurReqLines."Quote No." := Rec_PurchHeader."No.";
                        end;
                        if pDocumentType = Pdocumenttype::Order then begin
                            if pPurReqLines."Order No." <> '' then
                                Error(Text1003, pPurReqLines."Order No.", pPurReqLines."Line No.");
                            pPurReqLines."Order No." := Rec_PurchHeader."No.";
                        end;
                        pPurReqLines.Modify;
                    until pPurReqLines.Next = 0;
            end;

            if Contact2 then begin
                Rec_PurchSetup.Get;
                if pPurReqLines."Vendor No. 2" <> '' then
                    Error('vendor No. 2 Should be Black for Create Qutoe through Contact');
                Rec_PurchHeader.Init;
                case pDocumentType of
                    Pdocumenttype::Quote:
                        begin
                            Rec_PurchHeader.Validate("Document Type", Rec_PurchHeader."document type"::Quote);
                            Rec_PurchHeader.Validate("No.", Rec_NoSeriesMgt.GetNextNo(Rec_PurchSetup."Quote Nos.", WorkDate, true));
                        end;
                    Pdocumenttype::Order:
                        begin
                            Rec_PurchHeader.Validate("Document Type", Rec_PurchHeader."document type"::Order);
                            Rec_PurchHeader.Validate("No.", Rec_NoSeriesMgt.GetNextNo(Rec_PurchSetup."Order Nos.", WorkDate, true));
                        end;
                end;
                if pPurReqLines.FindFirst then begin
                    if Rec_PurchReqHdr.Get(pPurReqLines."Document No.") then begin
                        Rec_PurchReqHdr.TestField(Status, Rec_PurchReqHdr.Status::Released);
                        Rec_PurchReqHdr.TestField("Shortcut Dimension 1 Code");
                        Rec_PurchReqHdr.TestField("Shortcut Dimension 2 Code");
                    end;
                    Rec_PurchHeader."Buy-from Vendor No." := pPurReqLines."Contact 2";
                end;
                Rec_PurchHeader.Validate("Document Date", WorkDate);
                Rec_PurchHeader."Created By" := UserId; //17-03-2023
                Rec_PurchHeader.Validate("Location Code", Rec_PurchReqHdr."Location Code");
                Rec_PurchHeader.Insert;
                // DimSetID := GetNewDimensionSetID(Rec_PurchReqHdr."Shortcut Dimension 1 Code",
                //                      Rec_PurchReqHdr."Shortcut Dimension 2 Code",
                //                      Rec_PurchReqHdr."Shortcut Dimension 3 Code");
                // Insert Dimension Set Entries for the Shortcut Dimensions
                //InsertDimensionEntry(DimSetID, 'PROJECT', Rec_PurchReqHdr."Shortcut Dimension 1 Code");
                //InsertDimensionEntry(DimSetID, 'MONTH', Rec_PurchReqHdr."Shortcut Dimension 2 Code");
                //InsertDimensionEntry(DimSetID, 'DEPARTMENT', Rec_PurchReqHdr."Shortcut Dimension 3 Code");

                // Link the Dimension Set ID to the Purchase Header
                // Rec_PurchHeader."Dimension Set ID" := DimSetID;
                // Rec_PurchHeader.Modify();
                Rec_PurchHeader.Validate("Shortcut Dimension 1 Code", Rec_PurchReqHdr."Shortcut Dimension 1 Code");
                Rec_PurchHeader.Validate("Shortcut Dimension 2 Code", Rec_PurchReqHdr."Shortcut Dimension 2 Code");
                Rec_PurchHeader.Validate("Department Code", Rec_PurchReqHdr."Shortcut Dimension 3 Code");

                Rec_PurchHeader."Requisition No." := pPurReqLines."Document No.";
                Rec_PurchHeader."PR Customer No." := pPurReqLines."Customer No.";
                Rec_PurchHeader."Purchase Group" := Rec_PurchReqHdr."Purchase Group";
                Rec_PurchHeader."Vendor Posting Group" := 'DOMESTIC';

                // Rec_PurchHeader.Validate("Location Code", pPurReqLines."Location Code");
                // Rec_PurchReqHdr."Order Created On" := WorkDate;
                Rec_PurchHeader.Modify;
                lastLineNo := 0;
                if pPurReqLines.FindSet(true) then
                    repeat
                        Rec_PurchLine.Init;
                        Rec_PurchLine.Validate("Document Type", Rec_PurchHeader."Document Type");
                        Rec_PurchLine.Validate("Document No.", Rec_PurchHeader."No.");
                        Rec_PurchLine."Line No." := lastLineNo + 10000;
                        lastLineNo := Rec_PurchLine."Line No.";
                        Rec_PurchLine.Validate(Type, pPurReqLines.Type);
                        Rec_PurchLine."No." := pPurReqLines."No.";
                        Rec_PurchLine.Description := pPurReqLines.Description;
                        Rec_PurchLine.Validate(Quantity, pPurReqLines.Quantity);
                        //Rec_PurchLine."Posting Group" := 'DOMESTIC';
                        Rec_PurchLine.Validate("Shortcut Dimension 1 Code", pPurReqLines."Shortcut Dimension 1 Code");
                        Rec_PurchLine.Validate("Shortcut Dimension 2 Code", Rec_PurchReqHdr."Shortcut Dimension 2 Code");
                        Rec_PurchLine.Validate("Shortcut Dimension 3 Code", pPurReqLines."Shortcut Dimension 3 Code");
                        Rec_PurchLine.Validate("Direct Unit Cost", pPurReqLines."Direct Unit Cost");
                        Rec_PurchLine.Validate("Unit Cost", pPurReqLines."Unit Cost (LCY)");
                        Rec_PurchLine.Validate("Location Code", pPurReqLines."Location Code");
                        Rec_PurchLine.Insert;
                        if pDocumentType = Pdocumenttype::Quote then begin
                            if pPurReqLines."Quote No. 2" <> '' then
                                Error(Text1002, pPurReqLines."Quote No. 2", pPurReqLines."Line No.");
                            pPurReqLines."Quote No. 2" := Rec_PurchHeader."No.";
                        end;
                        if pDocumentType = Pdocumenttype::Order then begin
                            if pPurReqLines."Order No." <> '' then
                                Error(Text1003, pPurReqLines."Order No.", pPurReqLines."Line No.");
                            pPurReqLines."Order No." := Rec_PurchHeader."No.";
                        end;
                        pPurReqLines.Modify;
                    until pPurReqLines.Next = 0;
            end;

            if Contact3 then begin
                Rec_PurchSetup.Get;
                if pPurReqLines."Vendor No. 3" <> '' then
                    Error('vendor No. 3 Should be Black for Create Qutoe through Contact');
                Rec_PurchHeader.Init;
                case pDocumentType of
                    Pdocumenttype::Quote:
                        begin
                            Rec_PurchHeader.Validate("Document Type", Rec_PurchHeader."document type"::Quote);
                            Rec_PurchHeader.Validate("No.", Rec_NoSeriesMgt.GetNextNo(Rec_PurchSetup."Quote Nos.", WorkDate, true));
                        end;
                    Pdocumenttype::Order:
                        begin
                            Rec_PurchHeader.Validate("Document Type", Rec_PurchHeader."document type"::Order);
                            Rec_PurchHeader.Validate("No.", Rec_NoSeriesMgt.GetNextNo(Rec_PurchSetup."Order Nos.", WorkDate, true));
                        end;
                end;
                if pPurReqLines.FindFirst then begin
                    if Rec_PurchReqHdr.Get(pPurReqLines."Document No.") then begin
                        Rec_PurchReqHdr.TestField(Status, Rec_PurchReqHdr.Status::Released);
                        Rec_PurchReqHdr.TestField("Shortcut Dimension 1 Code");
                        Rec_PurchReqHdr.TestField("Shortcut Dimension 2 Code");
                    end;
                    Rec_PurchHeader."Buy-from Contact No." := pPurReqLines."Contact 3";
                end;
                Rec_PurchHeader.Validate("Document Date", WorkDate);
                Rec_PurchHeader."Created By" := UserId; //17-03-2023
                Rec_PurchHeader.Validate("Location Code", Rec_PurchReqHdr."Location Code");
                Rec_PurchHeader.Insert;
                // DimSetID := GetNewDimensionSetID(Rec_PurchReqHdr."Shortcut Dimension 1 Code",
                //                     Rec_PurchReqHdr."Shortcut Dimension 2 Code",
                //                     Rec_PurchReqHdr."Shortcut Dimension 3 Code"); // Custom function to create a Dimension Set ID

                // Insert Dimension Set Entries for the Shortcut Dimensions
                // InsertDimensionEntry(DimSetID, 'PROJECT', Rec_PurchReqHdr."Shortcut Dimension 1 Code");
                // InsertDimensionEntry(DimSetID, 'MONTH', Rec_PurchReqHdr."Shortcut Dimension 2 Code");
                // InsertDimensionEntry(DimSetID, 'DEPARTMENT', Rec_PurchReqHdr."Shortcut Dimension 3 Code");

                // Link the Dimension Set ID to the Purchase Header
                // Rec_PurchHeader."Dimension Set ID" := DimSetID;
                // Rec_PurchHeader.Modify();
                Rec_PurchHeader.Validate("Shortcut Dimension 1 Code", Rec_PurchReqHdr."Shortcut Dimension 1 Code");
                Rec_PurchHeader.Validate("Shortcut Dimension 2 Code", Rec_PurchReqHdr."Shortcut Dimension 2 Code");
                Rec_PurchHeader.Validate("Department Code", Rec_PurchReqHdr."Shortcut Dimension 3 Code");

                Rec_PurchHeader."Requisition No." := pPurReqLines."Document No.";
                Rec_PurchHeader."PR Customer No." := pPurReqLines."Customer No.";
                Rec_PurchHeader."Purchase Group" := Rec_PurchReqHdr."Purchase Group";
                Rec_PurchHeader."Vendor Posting Group" := 'DOMESTIC';
                Rec_PurchHeader.Validate("Location Code", pPurReqLines."Location Code");
                Rec_PurchReqHdr."Order Created On" := Rec_PurchReqHdr."Document Date";
                Rec_PurchHeader.Modify;
                lastLineNo := 0;
                if pPurReqLines.FindSet(true) then
                    repeat
                        Rec_PurchLine.Init;
                        Rec_PurchLine.Validate("Document Type", Rec_PurchHeader."Document Type");
                        Rec_PurchLine.Validate("Document No.", Rec_PurchHeader."No.");
                        Rec_PurchLine."Line No." := lastLineNo + 10000;
                        lastLineNo := Rec_PurchLine."Line No.";
                        Rec_PurchLine.Validate(Type, pPurReqLines.Type);
                        Rec_PurchLine."No." := pPurReqLines."No.";
                        Rec_PurchLine.Description := pPurReqLines.Description;
                        Rec_PurchLine.Validate(Quantity, pPurReqLines.Quantity);
                        // Rec_PurchLine."Posting Group" := 'DOMESTIC';
                        Rec_PurchLine.Validate("Shortcut Dimension 1 Code", pPurReqLines."Shortcut Dimension 1 Code");
                        Rec_PurchLine.Validate("Shortcut Dimension 2 Code", Rec_PurchReqHdr."Shortcut Dimension 2 Code");
                        Rec_PurchLine.Validate("Shortcut Dimension 3 Code", pPurReqLines."Shortcut Dimension 3 Code");
                        Rec_PurchLine.Validate("Direct Unit Cost", pPurReqLines."Direct Unit Cost");
                        Rec_PurchLine.Validate("Unit Cost", pPurReqLines."Unit Cost (LCY)");
                        Rec_PurchHeader.Validate("Location Code", pPurReqLines."Location Code");
                        Rec_PurchLine.Insert;
                        if pDocumentType = Pdocumenttype::Quote then begin
                            if pPurReqLines."Quote No. 3" <> '' then
                                Error(Text1002, pPurReqLines."Quote No. 3", pPurReqLines."Line No.");
                            pPurReqLines."Quote No. 3" := Rec_PurchHeader."No.";
                        end;
                        if pDocumentType = Pdocumenttype::Order then begin
                            if pPurReqLines."Order No." <> '' then
                                Error(Text1003, pPurReqLines."Order No.", pPurReqLines."Line No.");
                            pPurReqLines."Order No." := Rec_PurchHeader."No.";
                        end;
                        pPurReqLines.Modify;
                    until pPurReqLines.Next = 0;
            end;
        end;
    end;

    procedure GetNewDimensionSetID(ShortcutDim1: Code[20]; ShortcutDim2: Code[20]; ShortcutDim3: Code[20]): Integer
    var
        DimSetEntry: Record "Dimension Set Entry" temporary;
        DimMgt: Codeunit DimensionManagement;
        NewDimSetID: Integer;
    begin
        // Ensure dimensions are added correctly
        if ShortcutDim1 <> '' then begin
            DimSetEntry.Init();
            DimSetEntry.Validate("Dimension Code", 'PROJECT'); // Ensure correct Dimension Code
            DimSetEntry.Validate("Dimension Value Code", ShortcutDim1);
            DimSetEntry.Insert();
        end;

        if ShortcutDim2 <> '' then begin
            DimSetEntry.Init();
            DimSetEntry.Validate("Dimension Code", 'MONTH'); // Ensure correct Dimension Code
            DimSetEntry.Validate("Dimension Value Code", ShortcutDim2);
            DimSetEntry.Insert();
        end;

        if ShortcutDim3 <> '' then begin
            DimSetEntry.Init();
            DimSetEntry.Validate("Dimension Code", 'DEPARTMENT'); // Ensure correct Dimension Code
            DimSetEntry.Validate("Dimension Value Code", ShortcutDim3);
            DimSetEntry.Insert();
        end;

        // Generate Dimension Set ID
        NewDimSetID := DimMgt.GetDimensionSetID(DimSetEntry);

        if NewDimSetID = 0 then
            Error('Failed to generate a new Dimension Set ID.');

        exit(NewDimSetID);
    end;

    procedure UpdatePurchaseHeaderDimensions(var lPurchHeader: Record "Purchase Header"; DimSetIDP: Integer)
    var
        DimMgt: Codeunit DimensionManagement;
    begin
        if DimSetIDP <> 0 then begin
            DimMgt.UpdateGlobalDimFromDimSetID(lPurchHeader."Dimension Set ID", lPurchHeader."Shortcut Dimension 1 Code", lPurchHeader."Shortcut Dimension 2 Code");
            lPurchHeader.Modify;
        end;
    end;

    //Over Budget
    procedure OverBudget()
    var
        //Over budegt 
        GLBudgetEntry: Record "G/L Budget Entry";
        NewBudgetEntry: Record "G/L Budget Entry";
        PurchaseReqLine: Record "Purchase Requisition Line";
        OverdueAmount: Decimal;
        BudgetAmount: Decimal;
        AppliedAmount: Decimal;
        IsBudgetFound: Boolean;
        LastEntryNo: Integer;
        GLBudgetEntryLE: Record "G/L Budget Entry";
        GlbudgetEntryList: page "G/L Budget Entries";
    begin
        PurchaseReqLine.Reset;
        PurchaseReqLine.SetRange("Document No.", Rec."No.");
        if PurchaseReqLine.FindFirst then
            repeat
                if Rec."Budget Type" = Rec."Budget Type"::"Over Budgeted" then begin
                    GLBudgetEntryLE.Reset();
                    if GLBudgetEntryLE.FindLast() then
                        LastEntryNo := GLBudgetEntryLE."Entry No."
                    else
                        LastEntryNo := 0;
                    GLBudgetEntry.Reset();
                    GLBudgetEntry.SetRange("G/L Account No.", PurchaseReqLine."No.");
                    GLBudgetEntry.SetRange("Global Dimension 1 Code", Rec."Shortcut Dimension 1 Code");
                    GLBudgetEntry.SetRange("Global Dimension 2 Code", Rec."Shortcut Dimension 2 Code");
                    GLBudgetEntry.SetRange("Budget Dimension 1 Code", Rec."Shortcut Dimension 3 Code");
                    GLBudgetEntry.SetRange(Date, CALCDATE('<-CM>', Rec."Document Date"), CALCDATE('<CM>', Rec."Document Date"));
                    if GLBudgetEntry.FindFirst() then begin
                        GlbudgetEntryList.GetBudgetAmount(GLBudgetEntry);
                        if GlbudgetEntryList.GetRemanigAmount() < PurchaseReqLine.Amount then begin
                            // Insert Overbudget Entry
                            NewBudgetEntry.Init();
                            NewBudgetEntry."Entry No." := LastEntryNo + 1; // Only assign manually if AutoIncrement is NOT enabled
                            NewBudgetEntry.Validate("Budget Name", GLBudgetEntry."Budget Name");
                            NewBudgetEntry.Validate("Global Dimension 1 Code", PurchaseReqLine."Shortcut Dimension 1 Code");
                            NewBudgetEntry.Validate("Global Dimension 2 Code", PurchaseReqLine."Shortcut Dimension 2 Code");
                            NewBudgetEntry.Validate("Budget Dimension 1 Code", Rec."Shortcut Dimension 3 Code");
                            NewBudgetEntry.Validate("G/L Account No.", PurchaseReqLine."No.");
                            NewBudgetEntry.Validate("Purchase Group", GLBudgetEntry."Purchase Group");
                            NewBudgetEntry."Date" := Rec."Document Date"; // Current date
                            NewBudgetEntry.Description := GLBudgetEntry.Description;
                            NewBudgetEntry."Over Budget" := true;
                            NewBudgetEntry."Created By" := GLBudgetEntry."Created By";
                            NewBudgetEntry."Budget Approver ID" := GLBudgetEntry."Budget Approver ID";
                            NewBudgetEntry.Amount := PurchaseReqLine.Amount - GlbudgetEntryList.GetRemanigAmount();

                            //NewBudgetEntry.Amount := PurchaseReqLine.Amount - (GLBudgetEntry.Amount - GlbudgetEntryList.GetUtilizeAmount());
                            NewBudgetEntry."Status" := NewBudgetEntry."Status"::Released; // Set status to Released                                                                      // Insert the New Entry
                            NewBudgetEntry.Insert();

                            Message('Overbudget amount of %1 has been recorded with Released status.', NewBudgetEntry.Amount);
                        end;
                    end;
                end;
            until PurchaseReqLine.Next() = 0;
    end;

    // procedure NonBudget()
    // var
    //     //Over budegt 
    //     GLBudgetEntry: Record "G/L Budget Entry";
    //     NewBudgetEntry: Record "G/L Budget Entry";
    //     PurchaseReqLine: Record "Purchase Requisition Line";
    //     OverdueAmount: Decimal;
    //     BudgetAmount: Decimal;
    //     AppliedAmount: Decimal;
    //     IsBudgetFound: Boolean;
    //     LastEntryNo: Integer;
    //     GLBudgetEntryLE: Record "G/L Budget Entry";
    //     GlbudgetEntryList: page "G/L Budget Entries";
    // begin
    //     PurchaseReqLine.Reset;
    //     PurchaseReqLine.SetRange("Document No.", Rec."No.");
    //     if PurchaseReqLine.FindFirst then
    //         repeat
    //             if PurchaseReqLine.Type = PurchaseReqLine.Type::"G/L Account" then begin
    //                 if Rec."Budget Type" = Rec."Budget Type"::"Non Budgeted" then
    //                     GLBudgetEntryLE.Reset();
    //                 if GLBudgetEntryLE.FindLast() then
    //                     LastEntryNo := GLBudgetEntryLE."Entry No."
    //                 else
    //                     LastEntryNo := 0;
    //                 // Insert Overbudget Entry
    //                 NewBudgetEntry.Init();
    //                 NewBudgetEntry."Entry No." := LastEntryNo + 1; // Only assign manually if AutoIncrement is NOT enabled
    //                 NewBudgetEntry.Validate("Budget Name", PurchaseReqLine."Budget Name");
    //                 NewBudgetEntry.Validate("Global Dimension 1 Code", PurchaseReqLine."Shortcut Dimension 1 Code");
    //                 NewBudgetEntry.Validate("Global Dimension 2 Code", PurchaseReqLine."Shortcut Dimension 2 Code");
    //                 NewBudgetEntry.Validate("Budget Dimension 1 Code", Rec."Shortcut Dimension 3 Code");
    //                 NewBudgetEntry.Validate("G/L Account No.", PurchaseReqLine."No.");
    //                 NewBudgetEntry.Validate("Purchase Group", Rec."Purchase Group");
    //                 NewBudgetEntry."Date" := Rec."Document Date"; // Current date
    //                 NewBudgetEntry.Description := PurchaseReqLine.Description;
    //                 NewBudgetEntry."Created By" := Rec."Created By";
    //                 NewBudgetEntry."Non Budget" := true;
    //                 NewBudgetEntry.Amount := PurchaseReqLine.Amount;// - GLBudgetEntry."Rem Amount";
    //                 //NewBudgetEntry.Amount := PurchaseReqLine.Amount - (GLBudgetEntry.Amount - GlbudgetEntryList.GetUtilizeAmount());
    //                 NewBudgetEntry."Status" := NewBudgetEntry."Status"::Released; // Set status to Released                                                                      // Insert the New Entry
    //                 NewBudgetEntry.Insert();
    //                 NewBudgetEntry."Budget Approver ID" := Rec."Approval ID";
    //                 NewBudgetEntry.Modify();
    //                 GLBudgetEntry.Reset();
    //                 GLBudgetEntry.SetRange("G/L Account No.", PurchaseReqLine."No.");
    //                 GLBudgetEntry.SetRange("Global Dimension 1 Code", Rec."Shortcut Dimension 1 Code");
    //                 GLBudgetEntry.SetRange("Global Dimension 2 Code", Rec."Shortcut Dimension 2 Code");
    //                 GLBudgetEntry.SetRange("Budget Dimension 1 Code", Rec."Shortcut Dimension 3 Code");
    //                 GLBudgetEntry.SetRange(Date, CALCDATE('<-CM>', Rec."Document Date"), CALCDATE('<CM>', Rec."Document Date"));
    //                 if GLBudgetEntry.FindFirst() then begin
    //                     GlbudgetEntryList.GetBudgetAmount(GLBudgetEntry);
    //                     GlbudgetEntryList.GetUtilizeAmount();
    //                     GLBudgetEntry.Modify();
    //                     Message('Nonbudget amount of %1 has been recorded with Released status.', NewBudgetEntry.Amount);
    //                 end;
    //             end;
    //         until PurchaseReqLine.Next() = 0;
    // end;

    procedure NonBudget()
    var
        GLBudgetEntry: Record "G/L Budget Entry";
        NewBudgetEntry: Record "G/L Budget Entry";
        PurchaseReqLine: Record "Purchase Requisition Line";
        OverdueAmount: Decimal;
        BudgetAmount: Decimal;
        AppliedAmount: Decimal;
        IsBudgetFound: Boolean;
        LastEntryNo: Integer;
        GLBudgetEntryLE: Record "G/L Budget Entry";
        GlbudgetEntryList: page "G/L Budget Entries";
        GLAccountNo: Code[20];
        FixedAsset: Record "Fixed Asset";
        FAPostingGrop: Record "FA Posting Group";
    begin
        PurchaseReqLine.RESET;
        PurchaseReqLine.SETRANGE("Document No.", Rec."No.");
        IF PurchaseReqLine.FINDFIRST THEN
            REPEAT
                // IF Rec."Budget Type" = Rec."Budget Type"::"Over Budgeted" THEN BEGIN
                GLBudgetEntryLE.RESET();
                IF GLBudgetEntryLE.FINDLAST() THEN
                    LastEntryNo := GLBudgetEntryLE."Entry No."
                ELSE
                    LastEntryNo := 0;
                Clear(GLAccountNo);
                case PurchaseReqLine.Type of
                    PurchaseReqLine.Type::"G/L Account":
                        GLAccountNo := PurchaseReqLine."No.";
                    PurchaseReqLine.Type::"Fixed Asset":
                        begin
                            FixedAsset.Get(PurchaseReqLine."No.");
                            FAPostingGrop.Get(FixedAsset."FA Posting Group");
                            GLAccountNo := FAPostingGrop."Acquisition Cost Account";
                        end;
                end;
                GLBudgetEntry.RESET();
                GLBudgetEntry.SETRANGE("G/L Account No.", GLAccountNo);
                GLBudgetEntry.SETRANGE("Global Dimension 1 Code", Rec."Shortcut Dimension 1 Code");
                GLBudgetEntry.SETRANGE("Global Dimension 2 Code", Rec."Shortcut Dimension 2 Code");
                GLBudgetEntry.SETRANGE("Budget Dimension 1 Code", Rec."Shortcut Dimension 3 Code");
                GLBudgetEntry.SETRANGE("Purchase Group", Rec."Purchase Group");
                GLBudgetEntry.SETRANGE(Date, CALCDATE('<-CM>', Rec."Document Date"), CALCDATE('<CM>', Rec."Document Date"));
                IF NOT GLBudgetEntry.FINDFIRST() THEN BEGIN
                    GlbudgetEntryList.GetBudgetAmount(GLBudgetEntry);
                    // IF GLBudgetEntry.Amount - GlbudgetEntryList.GetUtilizeAmount() < PurchaseReqLine.Amount THEN BEGIN
                    // Insert Overbudget Entry
                    NewBudgetEntry.INIT();
                    NewBudgetEntry."Entry No." := LastEntryNo + 1; // Only assign manually if AutoIncrement is NOT enabled
                    NewBudgetEntry.VALIDATE("Budget Name", GLBudgetEntry."Budget Name");
                    NewBudgetEntry.VALIDATE("Global Dimension 1 Code", PurchaseReqLine."Shortcut Dimension 1 Code");
                    NewBudgetEntry.VALIDATE("Global Dimension 2 Code", PurchaseReqLine."Shortcut Dimension 2 Code");
                    NewBudgetEntry."Budget Dimension 1 Code" := Rec."Shortcut Dimension 3 Code";
                    NewBudgetEntry.VALIDATE("G/L Account No.", GLAccountNo);
                    NewBudgetEntry.VALIDATE("Purchase Group", Rec."Purchase Group");
                    NewBudgetEntry.Date := Rec."Document Date"; // Current date
                    NewBudgetEntry.Description := FORMAT(Rec."Budget Type");
                    NewBudgetEntry."Over Budget" := TRUE;
                    NewBudgetEntry."Created By" := Rec."Created By";
                    NewBudgetEntry."Budget Approver ID" := Rec."Approval ID";
                    NewBudgetEntry.Amount := PurchaseReqLine.Amount;
                    NewBudgetEntry."Budget Name" := PurchaseReqLine."Budget Name";
                    //NewBudgetEntry.Amount := PurchaseReqLine.Amount - (GLBudgetEntry.Amount - GlbudgetEntryList.GetUtilizeAmount());
                    NewBudgetEntry.Status := NewBudgetEntry.Status::Released; // Set status to Released    
                    NewBudgetEntry."Req Doc No." := PurchaseReqLine."Document No.";//16012026                                                                  // Insert the New Entry
                    NewBudgetEntry.INSERT();

                    MESSAGE('Nonbudget amount of %1 has been recorded with Released status.', NewBudgetEntry.Amount);
                    // END;
                END ELSE BEGIN
                    IF GlbudgetEntryList.GetRemanigAmount() = 0 THEN BEGIN
                        NewBudgetEntry.INIT();
                        NewBudgetEntry."Entry No." := LastEntryNo + 1; // Only assign manually if AutoIncrement is NOT enabled
                        NewBudgetEntry.VALIDATE("Budget Name", GLBudgetEntry."Budget Name");
                        NewBudgetEntry.VALIDATE("Global Dimension 1 Code", PurchaseReqLine."Shortcut Dimension 1 Code");
                        NewBudgetEntry.VALIDATE("Global Dimension 2 Code", PurchaseReqLine."Shortcut Dimension 2 Code");
                        NewBudgetEntry."Budget Dimension 1 Code" := Rec."Shortcut Dimension 3 Code";
                        NewBudgetEntry.VALIDATE("G/L Account No.", GLAccountNo);
                        NewBudgetEntry.VALIDATE("Purchase Group", Rec."Purchase Group");
                        NewBudgetEntry.Date := Rec."Document Date"; // Current date
                        NewBudgetEntry.Description := FORMAT(Rec."Budget Type");
                        NewBudgetEntry."Over Budget" := TRUE;
                        NewBudgetEntry."Created By" := Rec."Created By";
                        NewBudgetEntry."Budget Approver ID" := UserId;
                        NewBudgetEntry."Budget Approver ID" := Rec."Approval ID";
                        NewBudgetEntry.Amount := PurchaseReqLine.Amount;
                        NewBudgetEntry."Budget Name" := PurchaseReqLine."Budget Name";
                        //NewBudgetEntry.Amount := PurchaseReqLine.Amount - (GLBudgetEntry.Amount - GlbudgetEntryList.GetUtilizeAmount());
                        NewBudgetEntry.Status := NewBudgetEntry.Status::Released; // Set status to Released    
                        NewBudgetEntry."Req Doc No." := PurchaseReqLine."Document No.";//16012026
                                                                                       // Insert the New Entry
                        NewBudgetEntry.INSERT();
                    END;
                END;
            UNTIL PurchaseReqLine.NEXT() = 0;
    end;
}