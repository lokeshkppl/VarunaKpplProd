pageextension 50008 BankPaymentVocherEXT extends "Bank Payment Voucher"
{
    layout
    {
        // Add changes to page layout here
        modify("Account No.")
        {
            Editable = Fieldeditable;
        }
        addafter("Account No.")
        {
            field("vendor Bank Account No";
            Rec."vendor Bank Account No")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Vendor Ifsc Code";
            Rec."Vendor Ifsc Code")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Driver Code";
            Rec."Driver Code")
            {
                ApplicationArea = all;
            }
            field("Manual Driver Code";
            Rec."Manual Driver Code")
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
        Fieldeditable: Boolean;

    trigger OnAfterGetCurrRecord()
    begin
        if (Rec."Account Type" = Rec."Account Type"::Vendor) and (Rec."Applies-to ID" <> '') then
            Fieldeditable := false else
            Fieldeditable := true;
    end;
}