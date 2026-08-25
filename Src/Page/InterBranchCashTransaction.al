page 50352 "Inter Branch Cash Transactions"
{
    PageType = List;
    Caption = 'Inter Branch Cash Transactions';
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "Inter Branch Cash Transaction";
    SourceTable = CashIBTHeader;
    DeleteAllowed = false;
    Editable = false;
    SourceTableView = where("Payment Released" = const(false));

    layout
    {
        area(Content)
        {
            repeater("Transfer Details")
            {
                field("From Location Code"; Rec."From Location Code")
                {
                    ApplicationArea = all;
                    trigger OnValidate()
                    var
                        CashIBTHeader: Record CashIBTHeader;
                    begin
                        CashIBTHeader.SetRange("To Location Code", Rec."From Location Code");
                        if CashIBTHeader.FindFirst() then begin
                            CashIBTHeader.TestField("Payment Released");
                            CashIBTHeader.TestField("Payment Recieved");
                        end;
                    end;
                }
                field("To Location Code"; Rec."To Location Code")
                {
                    ApplicationArea = all;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = all;
                }
                field("Payment Released"; Rec."Payment Released")

                {
                    ApplicationArea = all;
                }

            }
        }
    }
}