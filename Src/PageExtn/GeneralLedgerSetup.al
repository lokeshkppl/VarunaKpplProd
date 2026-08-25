pageextension 50022 GeneralLedgerSetupEXT extends "General Ledger Setup"
{
    layout
    {
        // Add changes to page layout here
        addafter("Tax Information")
        {
            group("Advised Accounts")
            {
                field("IBT Raise Cr. Account"; Rec."IBT Raise Cr. Account") { ApplicationArea = all; }
                field("IBT Raise Dr. Account"; Rec."IBT Raise Dr. Account") { ApplicationArea = all; }
                field("Acknowledgement Vouch. Account"; Rec."Acknowledgement Vouch. Account") { ApplicationArea = all; }
                field("ORM G/L Account Cr."; Rec."ORM G/L Account Cr.") { ApplicationArea = all; }
                field("Staff intrest Credit"; Rec."Staff intrest Credit") { ApplicationArea = all; }
                field("Staff intrest Debit";Rec."Staff intrest Debit") { ApplicationArea = all; }
            }

        }
        addafter("Sub-Con Interim Account")
        {
            field(Token; Rec.Token) { ApplicationArea = all; }
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}