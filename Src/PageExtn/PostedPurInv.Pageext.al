pageextension 50215 "Posted Purch Inv Pageext" extends "Posted Purchase Invoice"
{
    Editable = false;
    layout
    {
        addafter("Purchaser Code")
        {
            field("PR Customer No."; Rec."PR Customer No.")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field(IsIBTPosted; Rec.IsIBTPosted)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field(Type; Rec.Type)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Vehicle No.1"; Rec."Vehicle No.")
            {
                ApplicationArea = all;
            }
            field("Requisition No."; Rec."Requisition No.")
            { ApplicationArea = all; }
        }
    }
}