pageextension 50017 InsurenceCardEXT extends 5644
{
    layout
    {
        // Add changes to page layout here
        addafter(Blocked)
        {
            field("Vehicle No"; Rec."Vehicle No") { ApplicationArea = all; }// AB
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}