codeunit 50004 "Purchase Auto Posting"
{
    trigger OnRun()
    begin
        Code();
    end;

    var
        myInt: Integer;

        PurchasePost: Codeunit "Purch.-Post";

    [TryFunction]
    local procedure Code()
    var
        myInt: Integer;
        PurchaseHeader: Record "Purchase Header";
    begin
        PurchaseHeader.Reset();
        PurchaseHeader.SetFilter("Document Type", '%1|%2', PurchaseHeader."Document Type"::Invoice, PurchaseHeader."Document Type"::"Credit Memo");
        PurchaseHeader.SetRange("Integrated Mst", true);
        if PurchaseHeader.FindFirst() then
            repeat
                if not Post(PurchaseHeader) then begin
                    PurchaseHeader.Error := true;
                    if StrLen(GetLastErrorText) > 250 then
                        PurchaseHeader."Error Message" := CopyStr(GetLastErrorText, 1, 250) else
                        PurchaseHeader."Error Message" := GetLastErrorText;

                    PurchaseHeader.Modify();
                end;
            until PurchaseHeader.Next() = 0;
    end;

    [TryFunction]
    local procedure Post(PurchaseHeader: Record "Purchase Header")
    var
        myInt: Integer;
    begin
        PurchaseHeader.SetHideValidationDialog(true);
        PurchasePost.Run(PurchaseHeader);
    end;
}