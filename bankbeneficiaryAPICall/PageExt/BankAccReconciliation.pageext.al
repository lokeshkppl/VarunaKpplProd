pageextension 70182 "BankAccReconciliation Pageext" extends "Bank Acc. Reconciliation"
{
    layout
    {

    }
    actions
    {
        modify(MatchAutomatically)
        {
            trigger OnBeforeAction()
            var
                myInt: Integer;
                
            begin

            end;
        }
        modify(ImportBankStatement)
        {
            Visible = false;
        }
        addafter(ImportBankStatement)
        {
            action(ImportBankstmt)
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                Caption = 'Import Bank Statement';
                Image = Import;
                ToolTip = 'Import electronic bank statements from your bank to populate with data about actual bank transactions.';
                trigger OnAction()
                var
                    BankAccREcoImport: XmlPort "Bank Account Rec. Line";
                begin
                    Clear(BankAccREcoImport);
                    BankAccREcoImport.InsertDataPrimary(Rec."Bank Account No.", Rec."Statement No.", Rec."Statement Type");
                    BankAccREcoImport.Run();
                end;
            }
        }
    }
    var
        BankAccReconciliationLine: Record "Bank Acc. Reconciliation Line";
}