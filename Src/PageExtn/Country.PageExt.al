pageextension 50180 "Countries/Regions Pageext" extends "Countries/Regions"
{
    layout
    {
        // Add changes to page layout here
        addbefore("County Name")
        {
            field("Country Id"; Rec."Country Id")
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