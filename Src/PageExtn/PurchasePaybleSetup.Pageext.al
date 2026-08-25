pageextension 50210 "Purchase Payble Pageext" extends "Purchases & Payables Setup"
{
    layout
    {
        // Add changes to page layout here
        addafter("Posted SC Comp. Rcpt. Nos.")
        {
            field("Requisition Nos."; Rec."Requisition Nos.")
            {
                ApplicationArea = all;
            }
            field("Salvage Value"; Rec."Salvage Value") { ApplicationArea = all; }
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}