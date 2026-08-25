page 50030 "Staging_E-mist_Trans_Header"
{
    ApplicationArea = All;
    Caption = 'Staging_E-mist_Trans_Header';
    PageType = List;
    SourceTable = "Staging_E-mist_Trans_Header";
    UsageCategory = Administration;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the value of the Entry No. field.', Comment = '%';
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the value of the Document No. field.', Comment = '%';
                }
                field("Employee Code"; Rec."Employee Code")
                {
                    ToolTip = 'Specifies the value of the Employee Code field.', Comment = '%';
                }
                field(Amount; Rec.Amount)
                {
                    ToolTip = 'Specifies the value of the Amount field.', Comment = '%';
                }
                field("Apply to Doc No."; Rec."Apply to Doc No.")
                {
                    ToolTip = 'Specifies the value of the Apply to Doc No. field.', Comment = '%';
                }
                field("Apply to Doc Type"; Rec."Apply to Doc Type")
                {
                    ToolTip = 'Specifies the value of the Apply to Doc Type field.', Comment = '%';
                }
                field("Branch Code"; Rec."Branch Code")
                {
                    ToolTip = 'Specifies the value of the Branch Code field.', Comment = '%';
                }
                field("Doc ID"; Rec."Doc ID")
                {
                    ToolTip = 'Specifies the value of the Doc ID field.', Comment = '%';
                }
                field("Doc Type"; Rec."Doc Type")
                {
                    ToolTip = 'Specifies the value of the Doc Type field.', Comment = '%';
                }

                field("Driver No."; Rec."Driver No.")
                {
                    ToolTip = 'Specifies the value of the Driver No. field.', Comment = '%';
                }
                field("Emp Name"; Rec."Emp Name")
                {
                    ToolTip = 'Specifies the value of the Emp Name field.', Comment = '%';
                }


                field("Expense G/L"; Rec."Expense G/L")
                {
                    ToolTip = 'Specifies the value of the Expense G/L field.', Comment = '%';
                }
                field("Freight Amount"; Rec."Freight Amount")
                {
                    ToolTip = 'Specifies the value of the Freight Amount field.', Comment = '%';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the value of the Location Code field.', Comment = '%';
                }
                field("Location Code (Repeated)"; Rec."Location Code (Recepient)")
                {
                    ToolTip = 'Specifies the value of the Location Code (Repeated) field.', Comment = '%';
                }
                field("Not Required 1"; Rec."Not Required 1")
                {
                    ToolTip = 'Specifies the value of the Not Required 1 field.', Comment = '%';
                }
                field("Not Required 2"; Rec."Not Required 2")
                {
                    ToolTip = 'Specifies the value of the Not Required 2 field.', Comment = '%';
                }
                field("Not Required 3"; Rec."Not Required 3")
                {
                    ToolTip = 'Specifies the value of the Not Required 3 field.', Comment = '%';
                }
                field("Not Required 4"; Rec."Not Required 4")
                {
                    ToolTip = 'Specifies the value of the Not Required 4 field.', Comment = '%';
                }
                field("Not Required 5"; Rec."Not Required 5")
                {
                    ToolTip = 'Specifies the value of the Not Required 5 field.', Comment = '%';
                }
                field("Not Required 6"; Rec."Not Required 6")
                {
                    ToolTip = 'Specifies the value of the Not Required 6 field.', Comment = '%';
                }
                field("Original Invoice No."; Rec."Original Invoice No.")
                {
                    ToolTip = 'Specifies the value of the Original Invoice No. field.', Comment = '%';
                }
                field("Other Amount"; Rec."Other Amount")
                {
                    ToolTip = 'Specifies the value of the Other Amount field.', Comment = '%';
                }
                field("Payment Method"; Rec."Payment Method")
                {
                    ToolTip = 'Specifies the value of the Payment Method field.', Comment = '%';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the value of the Posting Date field.', Comment = '%';
                }
                field("Receiving Date"; Rec."Receiving Date")
                {
                    ToolTip = 'Specifies the value of the Receiving Date field.', Comment = '%';
                }
                field("Ref Doc ID"; Rec."Ref Doc ID")
                {
                    ToolTip = 'Specifies the value of the Ref Doc ID field.', Comment = '%';
                }
                field("Ref Electronic No."; Rec."Ref Electronic No.")
                {
                    ToolTip = 'Specifies the value of the Ref Electronic No. field.', Comment = '%';
                }
                field("Refurbish Amount"; Rec."Refurbish Amount")
                {
                    ToolTip = 'Specifies the value of the Refurbish Amount field.', Comment = '%';
                }
                field("Scrap Amount"; Rec."Scrap Amount")
                {
                    ToolTip = 'Specifies the value of the Scrap Amount field.', Comment = '%';
                }

                field("TCS Amount"; Rec."TCS Amount")
                {
                    ToolTip = 'Specifies the value of the TCS Amount field.', Comment = '%';
                }
                field("TDS %"; Rec."TDS %")
                {
                    ToolTip = 'Specifies the value of the TDS % field.', Comment = '%';
                }
                field("TDS Amount"; Rec."TDS Amount")
                {
                    ToolTip = 'Specifies the value of the TDS Amount field.', Comment = '%';
                }
                field("TDS For"; Rec."TDS For")
                {
                    ToolTip = 'Specifies the value of the TDS For field.', Comment = '%';
                }
                field("TDS Section"; Rec."TDS Section")
                {
                    ToolTip = 'Specifies the value of the TDS Section field.', Comment = '%';
                }
                field("THC No."; Rec."THC No.")
                {
                    ToolTip = 'Specifies the value of the THC No. field.', Comment = '%';
                }
                field(Users; Rec.Users)
                {
                    ToolTip = 'Specifies the value of the Users field.', Comment = '%';
                }
                field("Vehicle No."; Rec."Vehicle No.")
                {
                    ToolTip = 'Specifies the value of the Vehicle No. field.', Comment = '%';
                }
                field("Vend Address"; Rec."Vend Address")
                {
                    ToolTip = 'Specifies the value of the Vend Address field.', Comment = '%';
                }
                field("Vend Inv Date"; Rec."Vend Inv Date")
                {
                    ToolTip = 'Specifies the value of the Vend Inv Date field.', Comment = '%';
                }
                field("Vend PAN No."; Rec."Vend PAN No.")
                {
                    ToolTip = 'Specifies the value of the Vend PAN No. field.', Comment = '%';
                }
                field("Vendor Cancel Check File"; Rec."Vendor Cancel Check File")
                {
                    ToolTip = 'Specifies the value of the Vendor Cancel Check File field.', Comment = '%';
                }
                field("Vendor GSTN No."; Rec."Vendor GSTN No.")
                {
                    ToolTip = 'Specifies the value of the Vendor GSTN No. field.', Comment = '%';
                }
                field("Vendor Invoice No."; Rec."Vendor Invoice No.")
                {
                    ToolTip = 'Specifies the value of the Vendor Invoice No. field.', Comment = '%';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the value of the Vendor Name field.', Comment = '%';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the value of the Vendor No. field.', Comment = '%';
                }
                field("Vendor No. (Repeated)"; Rec."Vendor No. (Repeated)")
                {
                    ToolTip = 'Specifies the value of the Vendor No. (Repeated) field.', Comment = '%';
                }
                field("Vendor/Emp Bank Account No."; Rec."Vendor/Emp Bank Account No.")
                {
                    ToolTip = 'Specifies the value of the Vendor/Emp Bank Account No. field.', Comment = '%';
                }
                field("Vendor/Employee Bank Name"; Rec."Vendor/Employee Bank Name")
                {
                    ToolTip = 'Specifies the value of the Vendor/Employee Bank Name field.', Comment = '%';
                }
                field("Vendor/Employee Email"; Rec."Vendor/Employee Email")
                {
                    ToolTip = 'Specifies the value of the Vendor/Employee Email field.', Comment = '%';
                }
                field("Vendor/Employee IFSC Code"; Rec."Vendor/Employee IFSC Code")
                {
                    ToolTip = 'Specifies the value of the Vendor/Employee IFSC Code field.', Comment = '%';
                }
                field(vendorAddressId; Rec.vendorAddressId) { ApplicationArea = all; }
                field(Error; Rec.Error) { }
                field("Error Message"; Rec."Error Message") { }
                field("Doc Created"; Rec."Doc Created")
                {
                    ApplicationArea = all;
                    // Editable = false;
                }
                field("Doc No."; Rec."Doc No.")
                {
                    ApplicationArea = all;
                    // Editable = false;
                }
            }
        }
    }
    actions
    {

        area(Processing)
        {
            action("Process Entry")
            {
                Image = Process;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                var
                    EmistDataProcess: Codeunit "E-Mist Data process new";
                    Emistprocess: Codeunit "E-Mist";
                    EmistHeader: Record "Staging_E-mist_Trans_Header";
                    Process: Boolean;
                    GLEntry: Record "G/L Entry";
                begin
                    CurrPage.SetSelectionFilter(EmistHeader);
                    if EmistHeader.FindFirst() then
                        repeat
                            if not EmistHeader."Doc Created" and not EmistHeader.Error and (EmistHeader."Location Code" <> '') and (EmistHeader."Document No." <> '') and (EmistHeader.Amount <> 0) then begin
                                if (EmistHeader."Doc Type" = '587') or (EmistHeader."Doc Type" = '619') or (EmistHeader."Doc Type" = '1001') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
                                    EmistDataProcess.ProcessPurchaseInvoice(EmistHeader);
                                if (EmistHeader."Doc Type" = '705') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
                                    EmistDataProcess.ProcessPurchaseCreditMemo(EmistHeader);//
                                if (EmistHeader."Doc Type" = '643') and (EmistHeader."Vendor No." <> '10223') and (EmistHeader."Location Code" <> '') and (EmistHeader."Location Code (Recepient)" = '') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
                                    EmistDataProcess.ProcessPurchaseInvoiceLocation(EmistHeader);//
                                if (EmistHeader."Doc Type" = '643') and (EmistHeader."Location Code" <> '') and (EmistHeader."Location Code (Recepient)" <> '') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
                                    EmistDataProcess.ProcessPurchaseInvoiceIBT(EmistHeader);//
                                if (EmistHeader."Doc Type" = '620') and (EmistHeader."Branch Code" <> '') and (EmistHeader."Vendor Invoice No." = '') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
                                    Emistprocess.CreateGenSupplierId(EmistHeader);//
                                if (EmistHeader."Doc Type" = '620') and (EmistHeader."Branch Code" <> '') and (EmistHeader."Vendor Invoice No." = '') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
                                    Emistprocess.CreateGenLocNSame(EmistHeader);//
                                if (EmistHeader."Doc Type" = '588') and (EmistHeader."Branch Code" <> '') and (EmistHeader."Vendor Invoice No." = '') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
                                    Emistprocess.CreateGenTyreIssue(EmistHeader);//
                                if (EmistHeader."Doc Type" = '997') and (EmistHeader."Branch Code" <> '') and (EmistHeader."Vendor Invoice No." = '') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
                                    Emistprocess.CreateGenBatteryIssue(EmistHeader);//
                                if (EmistHeader."Doc Type" = '643') and (EmistHeader."Vendor No." = '10223') and (EmistHeader."Location Code" <> '') and (EmistHeader."Vehicle No." <> '') and (EmistHeader."Driver No." <> '') and (EmistHeader."Location Code (Recepient)" = '')
                                and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
                                    EmistDataProcess.CreateGen643(EmistHeader);//
                                if (EmistHeader."Doc Type" = '588') and (EmistHeader."Branch Code" <> '') and (EmistHeader."Vendor Invoice No." = '') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
                                    Emistprocess.CreateGenTyreIssue588(EmistHeader);//
                                if (EmistHeader."Doc Type" = '997') and (EmistHeader."Branch Code" <> '') and (EmistHeader."Vendor Invoice No." = '') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
                                    Emistprocess.CreateGenBatteryIssue997(EmistHeader);//
                                if (EmistHeader."Doc Type" = '620B') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
                                    EmistDataProcess.ProcessPurchaseCreditMemo620B(EmistHeader);//
                                if (EmistHeader."Doc Type" = '620A') and (EmistHeader."Branch Code" <> '') and (EmistHeader."Vendor Invoice No." = '') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
                                    Emistprocess.CreateGen620A(EmistHeader);
                            end else begin
                                if EmistHeader."Location Code" = '' then begin
                                    EmistHeader.Error := true;
                                    EmistHeader."Error Message" := 'The Location code is mandatory,';
                                end;
                                if EmistHeader."Document No." = '' then begin
                                    EmistHeader.Error := true;
                                    EmistHeader."Error Message" += ' The Document No. is mandatory';
                                end;
                                if EmistHeader.Amount = 0 then begin
                                    EmistHeader.Error := true;
                                    EmistHeader."Error Message" += ' The Document No. have 0 amount';
                                end;

                                EmistHeader.Modify();
                            end;
                        until EmistHeader.Next() = 0;

                end;
            }
        }
    }

    // [TryFunction]
    // local procedure ProcessEntry(EmistHeader: Record "Staging_E-mist_Trans_Header";)
    // var
    //     myInt: Integer;
    //     EmistDataProcess: Codeunit "E-Mist Data process new";
    //     Emistprocess: Codeunit "E-Mist";

    // begin
    //     if (EmistHeader."Doc Type" = '587') or (EmistHeader."Doc Type" = '619') or (EmistHeader."Doc Type" = '1001') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
    //         EmistDataProcess.ProcessPurchaseInvoice(EmistHeader) else begin

    //     end;
    //     if (EmistHeader."Doc Type" = '705') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
    //         EmistDataProcess.ProcessPurchaseCreditMemo(EmistHeader) else begin

    //     end;
    //     if (EmistHeader."Doc Type" = '643') and (EmistHeader."Vendor No." <> '10223') and (EmistHeader."Location Code" <> '') and (EmistHeader."Location Code (Recepient)" = '') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
    //         EmistDataProcess.ProcessPurchaseInvoiceLocation(EmistHeader) else begin

    //     end;
    //     if (EmistHeader."Doc Type" = '643') and (EmistHeader."Location Code" <> '') and (EmistHeader."Location Code (Recepient)" <> '') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
    //         EmistDataProcess.ProcessPurchaseInvoiceIBT(EmistHeader) else begin

    //     end;
    //     if (EmistHeader."Doc Type" = '620') and (EmistHeader."Branch Code" <> '') and (EmistHeader."Vendor Invoice No." = '') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
    //         Emistprocess.CreateGenSupplierId(EmistHeader) else begin

    //     end;
    //     if (EmistHeader."Doc Type" = '620') and (EmistHeader."Branch Code" <> '') and (EmistHeader."Vendor Invoice No." = '') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
    //         Emistprocess.CreateGenLocNSame(EmistHeader) else begin

    //     end;
    //     if (EmistHeader."Doc Type" = '588') and (EmistHeader."Branch Code" <> '') and (EmistHeader."Vendor Invoice No." = '') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
    //         Emistprocess.CreateGenTyreIssue(EmistHeader) else begin

    //     end;
    //     if (EmistHeader."Doc Type" = '997') and (EmistHeader."Branch Code" <> '') and (EmistHeader."Vendor Invoice No." = '') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
    //         Emistprocess.CreateGenBatteryIssue(EmistHeader) else begin

    //     end;
    //     if (EmistHeader."Doc Type" = '643') and (EmistHeader."Vendor No." = '10223') and (EmistHeader."Location Code" <> '') and (EmistHeader."Vehicle No." <> '') and (EmistHeader."Driver No." <> '') and (EmistHeader."Location Code (Recepient)" = '')
    //     and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
    //         EmistDataProcess.CreateGen643(EmistHeader) else begin

    //     end;
    //     if (EmistHeader."Doc Type" = '588') and (EmistHeader."Branch Code" <> '') and (EmistHeader."Vendor Invoice No." = '') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
    //         Emistprocess.CreateGenTyreIssue588(EmistHeader) else begin

    //     end;
    //     if (EmistHeader."Doc Type" = '997') and (EmistHeader."Branch Code" <> '') and (EmistHeader."Vendor Invoice No." = '') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
    //         Emistprocess.CreateGenBatteryIssue997(EmistHeader) else begin

    //     end;
    //     if (EmistHeader."Doc Type" = '620B') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
    //         EmistDataProcess.ProcessPurchaseCreditMemo620B(EmistHeader) else begin

    //     end;
    //     if (EmistHeader."Doc Type" = '620A') and (EmistHeader."Branch Code" <> '') and (EmistHeader."Vendor Invoice No." = '') and (EmistHeader."Document No." <> '') and (EmistHeader.Error <> true) and (EmistHeader."Doc Created" <> true) then
    //         Emistprocess.CreateGen620A(EmistHeader) else begin

    //     end;
    // end;
}
