pageextension 50000 "Fixed Asset Setup Pageext" extends "Fixed Asset Setup"
{
    layout
    {
        addafter("Insurance Nos.")
        {
            field("FA Movement No."; Rec."FA Movement No.")
            {
                ApplicationArea = all;
            }
        }
    }
}