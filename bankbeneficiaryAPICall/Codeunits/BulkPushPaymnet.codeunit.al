codeunit 70050 "Bulk Push Payment"
{
    trigger OnRun()
    begin
        PushBulkPaymnet();
    end;

    procedure PushBulkPaymnet()
    var
        Recpayvoucher: Record "Gen. Journal Line";
        Rec: Record "Gen. Journal Line";
        NewUiid: Text;
        benecode: Code[20];
        maxSno: Integer;
        finalMaxsno: Integer;
        Rec_Vend: Record Vendor;
        APIResponseTable: record "API Repsonse Record";
        FundtransferAPI: Codeunit "Fund Transfer API codeunit";
        BeneEnquiryCodeunit: Codeunit BeneEnquiryCodeunit;
    begin
        Rec.Reset();
        Rec.SetRange("Document Type", Rec."Document Type"::Payment);
        Rec.SetRange("Account Type", Rec."Account Type"::Vendor);
        Rec.SetRange(Requested, true);
        Rec.SetRange(PushCreate, false);
        if Rec.FindFirst() then begin
            repeat
                // if (Rec."Account Type" = Rec."Account Type"::Vendor) and (Rec.Requested) then begin
                Rec_Vend.Reset();
                Rec_Vend.SetRange("No.", Rec."Account No.");
                if Rec_Vend.FindFirst() then
                    if Rec_Vend."Ben Vendor Status" = true then begin
                        if APIResponseTable.FindLast() then
                            maxSno := APIResponseTable."S No."
                        else
                            maxSno := 0;
                        APIResponseTable."S No." := MaxSNo + 1;
                        finalMaxsno := maxSno + 1;
                        NewUiid := Rec."Document No.";
                        if not APIResponseTable.Get(finalMaxsno) then begin
                            APIResponseTable.RequestUUID := NewUiid;
                            APIResponseTable.VendorNo := Rec."Account No.";
                            APIResponseTable."Document No." := Rec."Document No.";
                            APIResponseTable.Insert();
                            Commit();
                            FundtransferAPI.BuildTransferPaymentRequest(NewUiid, Rec."Document No.", Rec);
                            Rec.PushCreate := true;
                            Rec.Modify();
                        end;

                    end else
                        Message('Please Register beneficiary for this Vendor');

            until Rec.Next() = 0;
        end
        else
            Message('Fund tranfer can be Done for only Vendor Payments');
    end;
}