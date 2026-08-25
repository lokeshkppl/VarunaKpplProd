pageextension 50098 "Blanket Purchase Order Pageext" extends "Blanket Purchase Order"
{
    layout
    {
        // Add changes to page layout here
        addafter("Shortcut Dimension 2 Code")
        {
            field("Department Code";Rec."Department Code")
            {
                ApplicationArea=all;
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