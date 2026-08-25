Table 50054 "Purchase Requisition Line"
{

    fields
    {
        field(1; "Document No."; Code[20])
        {
        }
        field(2; "Line No."; Integer)
        {
        }
        field(3; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = ' ,G/L Account,Fixed Asset,Charge (Item)';
            OptionMembers = " ","G/L Account","Fixed Asset","Charge (Item)";

            trigger OnValidate()
            begin
                TestStatus;
            end;
        }
        field(4; "No."; Code[20])
        {
            Caption = 'No.';
            TableRelation = if (Type = const(" ")) "Standard Text"
            else if (Type = const("G/L Account")) "G/L Account" where("Direct Posting" = const(true),
                                                                                     "Account Type" = const(Posting),
                                                                                     Blocked = const(false))
            else if (Type = const("G/L Account")) "G/L Account"
            else if (Type = const("Fixed Asset")) "Fixed Asset"
            else if (Type = const("Charge (Item)")) "Item Charge";

            trigger OnValidate()
            var
                PrepmtMgt: Codeunit "Prepayment Mgt.";
                GSTGroup: Record "GST Group";
                Rec_GlBudEntry: Record "G/L Budget Entry";
                GlbudgetEntryList: page "G/L Budget Entries";
                GlName: Record "G/L Budget Name";
                FA: Record "Fixed Asset";
                FADepreceationBook: Record "FA Depreciation Book";
                PurReqLine: Record "Purchase Requisition Line";
                GLAccountNo: Code[20];
                FixedAsset: Record "Fixed Asset";
                FAPostingGrop: Record "FA Posting Group";
                Location: Record Location;
            begin
                TestStatus;
                case Rec.Type of
                    Rec.Type::"G/L Account":
                        "FA GL No" := Rec."No.";
                    Rec.Type::"Fixed Asset":
                        begin
                            FixedAsset.Get(Rec."No.");
                            FAPostingGrop.Get(FixedAsset."FA Posting Group");
                            "FA GL No" := FAPostingGrop."Acquisition Cost Account";
                        end;
                end;
                // PurReqLine.Reset();
                // PurReqLine.SetRange("Document No.", "Document No.");
                // PurReqLine.SetFilter("Line No.", '<>%1', Rec."Line No.");
                // PurReqLine.SetRange(Type, Rec.Type);
                // PurReqLine.SetRange("No.", Rec."No.");
                // if PurReqLine.FindFirst() then
                //     Error('%1 %2 is duplicate in this PR', Rec.Type, Rec."No.");

                if Type = Type::"Fixed Asset" then begin
                    FA.Get("No.");
                    FADepreceationBook.SetRange("FA No.", FA."No.");
                    if FADepreceationBook.FindFirst() then begin
                        FADepreceationBook.TestField("Depreciation Book Code");
                        FADepreceationBook.TestField("Depreciation Method");
                        FADepreceationBook.TestField("FA Posting Group");
                        FADepreceationBook.TestField("Declining-Balance %");
                    end else
                        Error('FA Depreciation Book does not exist');
                end;

                GlName.SETRANGE(Blocked, FALSE);
                IF GlName.FINDFIRST THEN
                    "Budget Name" := GlName.Name;

                "Location Code" := PurchaseRequisitionHeader."Location Code";
                if Location.Get("Location Code") then
                    "LOC ID" := Format(Location."Loc Id");
                "Shortcut Dimension 1 Code" := PurchaseRequisitionHeader."Shortcut Dimension 1 Code";
                "Shortcut Dimension 2 Code" := PurchaseRequisitionHeader."Shortcut Dimension 2 Code";
                "Shortcut Dimension 3 Code" := PurchaseRequisitionHeader."Shortcut Dimension 3 Code";
                IF Rec.Type = Rec.Type::"G/L Account" THEN BEGIN
                    Rec_GlBudEntry.RESET();
                    Rec_GlBudEntry.SETRANGE("G/L Account No.", Rec."No.");
                    Rec_GlBudEntry.SETRANGE("Global Dimension 1 Code", Rec."Shortcut Dimension 1 Code");
                    Rec_GlBudEntry.SETRANGE("Global Dimension 2 Code", Rec."Shortcut Dimension 2 Code");
                    Rec_GlBudEntry.SETRANGE("Budget Dimension 1 Code", Rec."Shortcut Dimension 3 Code");
                    Rec_GlBudEntry.SETRANGE("Budget Name", Rec."Budget Name");
                    Rec_GlBudEntry.SETRANGE("Purchase Group", PurchaseRequisitionHeader."Purchase Group");
                    // Rec_GlBudEntry.SETRANGE(Description, FORMAT(PurchaseRequisitionHeader."Budget Type"));//16012026 // AB 240226
                    Rec_GlBudEntry.SETRANGE(Date, CALCDATE('<-CM>', PurchaseRequisitionHeader."Document Date"), CALCDATE('<CM>', PurchaseRequisitionHeader."Document Date"));
                    IF Rec_GlBudEntry.FINDFIRST() THEN BEGIN
                        GlbudgetEntryList.GetBudgetAmount(Rec_GlBudEntry);
                        if PurchaseRequisitionHeader."Budget Type" <> PurchaseRequisitionHeader."Budget Type"::"Non-budgeted Reimbursable" then
                            MESSAGE('The Reamining Budget for G/L %1,is :%2', Rec_GlBudEntry."G/L Account No.", GlbudgetEntryList.GetRemanigAmount());
                    END;
                end;
                //"Shortcut Dimension 2 Code" := PurchaseRequisitionHeader."Shortcut Dimension 2 Code";
                case Type of
                    Type::"G/L Account":
                        begin
                            GLAcc.Get("No.");
                            GLAcc.CheckGLAcc;
                            Description := GLAcc.Name;
                        end;

                end;


            end;
        }
        field(5; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false),
                                            "Subcontracting Location" = const(false));

            trigger OnValidate()
            begin
                TestStatus;
            end;
        }
        field(6; Description; Text[50])
        {
            Caption = 'Description';

            trigger OnValidate()
            begin
                TestStatus;
            end;
        }
        field(7; "Description 2"; Text[50])
        {
            Caption = 'Description 2';

            trigger OnValidate()
            begin
                TestStatus;
            end;
        }
        field(8; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure';
            TableRelation = "Unit of Measure";

            trigger OnValidate()
            begin
                TestStatus;
            end;
        }
        field(9; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                TestStatus;
                UpdateAmount;
            end;
        }
        field(10; "Direct Unit Cost"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            Caption = 'Direct Unit Cost';

            trigger OnValidate()
            begin
                TestStatus;
                UpdateAmount;
            end;
        }
        field(11; "Unit Cost (LCY)"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Unit Cost (LCY)';

            trigger OnValidate()
            begin
                TestStatus;
            end;
        }
        field(12; Amount; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Amount';
            Editable = false;

            trigger OnValidate()
            var
                PurReqHeader: Record "Purchase Requisition Header";
                GlBudget: Record "G/L Budget Entry";
                GlBudget2: Record "G/L Budget Entry";
                GlBudgetList: Page "G/L Budget Entries";
                EntryNo: Integer;
                UtlizedBudget: Decimal;
                GLAmt: Decimal;
            begin
                TestStatus;
                //     if PurReqHeader.Get(Rec."Document No.") then begin
                //         GlBudget.SetRange("G/L Account No.", Rec."No.");
                //         GlBudget.SetRange("Global Dimension 1 Code", Rec."Shortcut Dimension 1 Code");
                //         GlBudget.SetRange("Global Dimension 2 Code", PurReqHeader."Shortcut Dimension 2 Code");
                //         GlBudget.SetRange("Budget Dimension 1 Code", PurReqHeader."Shortcut Dimension 3 Code");
                //         GlBudget.SetRange(Date, CALCDATE('<-CM>', PurReqHeader."Document Date"), CALCDATE('<CM>', PurReqHeader."Document Date"));
                //         if GlBudget.FindSet() then
                //             repeat
                //                 GLAmt += GlBudget.Amount;
                //                 GlBudgetList.GetBudgetAmount(GlBudget);
                //                 if UtlizedBudget <> 0 then
                //                     UtlizedBudget += GlBudget.Amount - GlBudgetList.GetUtilizeAmount()
                //                 else
                //                     UtlizedBudget += GlBudget.Amount;
                //             until GlBudget.Next() = 0;
                //         begin
                //             if Rec.Amount > UtlizedBudget then begin
                //                 if PurReqHeader."Budget Type" <> PurReqHeader."Budget Type"::"Over Budgeted" then
                //                     Error('Amount greater than G/L Budget')
                //                 else begin
                //                     if (Rec.Amount - GLAmt) <> 0 then begin
                //                         if GlBudget2.FindLast() then
                //                             EntryNo := GlBudget2."Entry No." + 1
                //                         else
                //                             EntryNo := 1;
                //                         GlBudget2.Init();
                //                         GlBudget2.Copy(GlBudget);
                //                         GlBudget2."Entry No." := EntryNo;
                //                         GlBudget2.Date := PurReqHeader."Document Date";
                //                         GlBudget2.Amount := Rec.Amount - GLAmt;
                //                         GlBudget2.Insert();
                //                     end;
                //                 end;
                //             end;
                //         end;
                //     end;

            end;
        }
        field(13; "Amount Including VAT"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Amount Including VAT';
            Editable = false;

            trigger OnValidate()
            begin
                TestStatus;
            end;
        }
        field(14; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            Editable = false;
            TableRelation = Currency;

            trigger OnValidate()
            begin
                TestStatus;
            end;
        }
        field(15; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No. 1';

            trigger OnLookup()
            var
                Vendor: Record Vendor;
            begin
                Vendor.SetFilter(VENDORBRCD, '**' + "LOC ID" + '**');
                if Page.RunModal(Page::"Vendor List", Vendor) = Action::LookupOK then begin
                    "Vendor No." := Vendor."No.";
                    Validate("Vendor No.");
                end;
            end;


            trigger OnValidate()

            begin
                if UserSetup.Get(UserId) and not (UserSetup."Unlimited Purchase Approval") then
                    TestStatus;
                // if vendor.Get("Vendor No.") then begin
                //     vendor.TestField("Beneficiary Name");
                //     vendor.TestField("vendor Bank Account No");
                //     vendor.TestField("Vendor Ifsc Code");
                //     vendor.TestField("Ben Vendor Status");
                // end;// alka joshi
            end;
        }
        field(16; "Vendor Item No."; Code[20])
        {

            trigger OnValidate()
            begin
                TestStatus;
            end;
        }
        field(17; "Quote No."; Code[20])
        {
            Caption = 'Quote No. 1';
        }
        field(18; "Order No."; Code[20])
        {
        }
        field(19; "Vendor No. 2"; Code[20])
        {
            Caption = 'Vendor No. 2';
            // TableRelation = Vendor;
            trigger OnLookup()
            var
                Vendor: Record Vendor;
            begin
                Vendor.SetFilter(VENDORBRCD, '**' + "LOC ID" + '**');
                if Page.RunModal(Page::"Vendor List", Vendor) = Action::LookupOK then begin
                    "Vendor No. 2" := Vendor."No.";
                    Validate("Vendor No. 2");
                end;
            end;

            trigger OnValidate()
            begin
                if UserSetup.Get(UserId) and not (UserSetup."Unlimited Purchase Approval") then
                    TestStatus;
                // if vendor.Get("Vendor No. 2") then begin
                //     vendor.TestField("Beneficiary Name");
                //     vendor.TestField("vendor Bank Account No");
                //     vendor.TestField("Vendor Ifsc Code");
                //     vendor.TestField("Ben Vendor Status");
                // end;//alka joshi
            end;
        }
        field(20; "Quote No. 2"; Code[20])
        {
            Caption = 'Quote No. 2';
        }
        field(21; "Vendor No. 3"; Code[20])
        {
            Caption = 'Vendor No. 3';
            TableRelation = Vendor;
            trigger OnLookup()
            var
                Vendor: Record Vendor;
            begin
                Vendor.SetFilter(VENDORBRCD, '**' + "LOC ID" + '**');
                if Page.RunModal(Page::"Vendor List", Vendor) = Action::LookupOK then begin
                    "Vendor No. 3" := Vendor."No.";
                    Validate("Vendor No. 3");
                end;
            end;

            trigger OnValidate()
            begin
                if UserSetup.Get(UserId) and not (UserSetup."Unlimited Purchase Approval") then
                    TestStatus;
                // if vendor.Get("Vendor No. 3") then begin
                //     vendor.TestField("Beneficiary Name");
                //     vendor.TestField("vendor Bank Account No");
                //     vendor.TestField("Vendor Ifsc Code");
                //     vendor.TestField("Ben Vendor Status");
                // end;//alka joshi
            end;
        }
        field(22; "Quote No. 3"; Code[20])
        {
            Caption = 'Quote No. 3';
        }
        field(23; "Shortcut Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1),
                                                          Blocked = const(false));

            trigger OnValidate()
            var
            begin
                TestStatus();
                if PurReqHeader.Get("Document No.") and (PurReqHeader."Shortcut Dimension 1 Code" <> rec."Shortcut Dimension 1 Code") then
                    Error('%1', "Shortcut Dimension 1 Code" + 'is must be same as header');
            end;
        }
        field(24; Reimbursable; Option)
        {
            Description = '08-04-2023';
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(25; "Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2),
                                                          Blocked = const(false));

            trigger OnValidate()
            begin
                TestStatus;
                if PurReqHeader.Get("Document No.") and (PurReqHeader."Shortcut Dimension 2 Code" <> rec."Shortcut Dimension 2 Code") then
                    Error('%1', "Shortcut Dimension 2 Code" + 'is must be same as header');
            end;
        }
        field(26; "Customer No."; Code[20])
        {
            TableRelation = Customer."No.";
            trigger OnValidate()
            var
                PurReq: Record "Purchase Requisition Header";
            begin

                TestStatus;

            end;
        }
        field(27; Status; Option)
        {
            OptionCaption = 'Open,Pending Approval,Released,Closed';
            OptionMembers = Open,"Pending Approval",Released,Closed;
            FieldClass = FlowField;
            CalcFormula = lookup("Purchase Requisition Header".Status where("No." = field("Document No.")));
            trigger OnValidate()
            var
                PurReLine: Record "Purchase Requisition Line";
            begin
                // PurReLine.Reset();
                // PurReLine.SetRange("Document No.", Rec."No.");
                // if PurReLine.FindSet() then begin
                //     repeat
                //         PurReLine.Validate(Status, Rec.Status);
                //         PurReLine.Modify();
                //     until PurReLine.Next() = 0;
                // end;
            end;
        }
        field(28; "Contact 1"; Code[20]) { TableRelation = Contact; }
        field(29; "Contact 2"; Code[20]) { TableRelation = Contact; }
        field(30; "Contact 3"; Code[20]) { TableRelation = Contact; }
        field(31; "Shortcut Dimension 3 Code"; Code[20])
        {
            CaptionClass = '1,2,3';
            Caption = 'Shortcut Dimension 3 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3),
                                                          Blocked = const(false));

            trigger OnValidate()
            begin
                TestStatus;
                if PurReqHeader.Get("Document No.") and (PurReqHeader."Shortcut Dimension 3 Code" <> rec."Shortcut Dimension 3 Code") then
                    Error('%1', "Shortcut Dimension 3 Code" + 'is must be same as header');
            end;
        }
        field(32; "Budget Name"; Code[10])
        {
            TableRelation = "G/L Budget Name".Name;
            trigger OnValidate()
            var
                GLBudgetEntry: Record "G/L Budget Entry";
                PurchaseReqHeader: Record "Purchase Requisition Header";
                IsValidBudget: Boolean;
            begin
                IsValidBudget := false;

                if PurchaseReqHeader.Get("Document No.") then begin
                    GLBudgetEntry.Reset();
                    GLBudgetEntry.SetRange("Budget Name", "Budget Name");
                    GLBudgetEntry.SetFilter("Date", '<=%1', PurchaseReqHeader."Document Date");
                    if GLBudgetEntry.FindFirst() then
                        IsValidBudget := true;
                end;
                if not IsValidBudget then
                    Error('The Budget Name %1 is not valid for the selected date %2 from Purchase Requisition Header.', "Budget Name", PurchaseReqHeader."Document Date");
            end;
        }
        field(33; "Budget Type"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(34; "FA GL No"; Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(35; "LOC ID"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        PurReqHeader: Record "Purchase Requisition Header";
        PurchaseRequisitionHeader: Record "Purchase Requisition Header";
        GLAcc: Record "G/L Account";
        Item: Record Item;
        UserSetup: Record "User Setup";
        vendor: Record Vendor;


    local procedure TestStatus()
    begin
        PurchaseRequisitionHeader.Get(Rec."Document No.");
        PurchaseRequisitionHeader.TestField(Status, PurchaseRequisitionHeader.Status::Open);
    end;

    local procedure UpdateAmount()
    begin

        "Unit Cost (LCY)" := "Direct Unit Cost";
        Validate(Amount, Quantity * "Direct Unit Cost");
        "Amount Including VAT" := Quantity * "Direct Unit Cost";
    end;

    procedure CreateSalesQuoteFromContact()
    var
        PurchHeader: Record "Purchase Header";
        IsHandled: Boolean;
    begin
        PurchHeader.Init();
        PurchHeader.Validate("Document Type", PurchHeader."Document Type"::Quote);
        PurchHeader.Insert(true);
        PurchHeader.Validate("Document Date", WorkDate());
        PurchHeader.Validate("Buy-from Contact No.", "No.");
        PurchHeader.Modify();
        IsHandled := false;
        if IsHandled then
            exit;
        PAGE.Run(PAGE::"Purchase Quote", PurchHeader);
    end;
}

