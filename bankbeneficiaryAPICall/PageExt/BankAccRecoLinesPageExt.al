pageextension 70024 "Bank Acc. Reco Lines Ext" extends "Bank Acc. Reconciliation Lines"
{
    layout
    {
        addafter("Statement Amount")
        {
            field("Check No"; Rec."Check No.")
            {
                ApplicationArea = all;
            }
            field("Bank Clearing Date"; Rec."Bank Clearing Date")
            {
                ApplicationArea = all;
            }
            field("UTR No."; Rec."UTR No.")
            {
                ApplicationArea = all;
                trigger OnValidate()
                var
                    TempBankAccReconciliationLine: Record "Bank Acc. Reconciliation Line" temporary;
                    TempBankAccountLedgerEntry: Record "Bank Account Ledger Entry" temporary;
                    MatchBankRecLines: Codeunit "Match Bank Rec. Lines";
                begin

                    // if xRec."UTR No." <> rec."UTR No." then
                    //     rec.ShowShortcutDimCode();
                end;
            }

        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;

        
}