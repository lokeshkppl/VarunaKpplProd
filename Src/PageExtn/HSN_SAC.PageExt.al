pageextension 50221 "HSN/SAC PageExt" extends "HSN/SAC"
{
    layout
    {
        // Add changes to page layout here
        addafter(Type)
        {
            field(ISSAC; Rec.ISSAC)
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