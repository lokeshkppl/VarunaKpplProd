codeunit 70051 "Bulk GET UTR"
{
    trigger OnRun()
    begin
        GetBulkUTR();
    end;

    procedure GetBulkUTR()
    var
        Rec: Record "Gen. Journal Line";
        APIResponseTable: record "API Repsonse Record";
        NewUiid: Text;
        getstatusCodeunit: Codeunit "Get Status API Codeunit";
    begin

        Rec.Reset();
        Rec.SetRange("Document Type", Rec."Document Type"::Payment);
        Rec.SetRange("Account Type", Rec."Account Type"::Vendor);
        Rec.SetRange(Requested, true);
        Rec.SetRange("UTR No.", '');
        if Rec.FindFirst() then begin
            repeat
                APIResponseTable.SetRange(VendorNo, Rec."Account No.");
                APIResponseTable.SetRange("Document No.", Rec."Document No.");
                if APIResponseTable.FindLast() then begin
                    if APIResponseTable.Status = 'Success' then begin
                        NewUiid := Rec."Document No.";
                        getstatusCodeunit.CreateJsonBodyforStatus(Rec."Document No.", NewUiid)
                    end;
                end;

            until Rec.Next() = 0;

        end;
    end;
}