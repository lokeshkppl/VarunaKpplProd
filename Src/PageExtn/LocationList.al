pageextension 50020 LocationListEXT extends "Location List"
{
    layout
    {
        // Add changes to page layout here
        addafter(Name)
        {
            field(ActiveFlag; Rec.ActiveFlag) { ApplicationArea = all; }
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}