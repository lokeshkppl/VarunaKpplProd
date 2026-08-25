pageextension 50071 BankAccountPageExt extends "Bank Account Card"
{
    layout
    {
        // Add changes to page layout here
        addafter(Balance)
        {
            field("LOAN Amount"; Rec."LOAN Amount")
            {
                ApplicationArea = all;

            }
            field("Principle Amount"; Rec."Principle Amount")
            {
                ApplicationArea = all;

            }
            field("Interest Amount"; Rec."Interest Amount")
            {
                ApplicationArea = all;

            }
            field("Account Type"; Rec."Account Type")
            {
                ApplicationArea = all;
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