codeunit 50002 "E-Mist Automation"
{
    trigger OnRun()
    begin
        ProcessData();
        //    ProcessStaffImpreset();
    end;

    var
        myInt: Integer;
        Integration: Codeunit "Staning Table Data Process";

    local procedure ProcessStaffImpreset()
    var
        myInt: Integer;
    begin
        Integration.ProcessVendorAddress();
        Integration.StaffImprestPaymentGenJournal();
    end;

    local procedure ProcessData()
    var
        EmistDataProcess: Codeunit "E-Mist Data process new";
        Emistprocess: Codeunit "E-Mist";
        EmistHeader: Record "Staging_E-mist_Trans_Header";
        Process: Boolean;
        a: Record "FA Ledger Entry";
    begin
        EmistHeader.Reset();
        EmistHeader.SetRange(Error, false);
        if EmistHeader.FindFirst() then
            repeat
                if not EmistHeader."Doc Created" and (EmistHeader."Location Code" <> '') and (EmistHeader."Document No." <> '') and (EmistHeader.Amount <> 0) then begin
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