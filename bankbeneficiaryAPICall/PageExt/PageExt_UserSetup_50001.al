pageextension 70002 usersetuppageext extends 119
{
    layout
    {
        // Add changes to page layout here
        addafter("Allow VAT To")
        {
            field("High Bank Transaction"; Rec."High Bank Transaction")
            {
                ApplicationArea = All;
                Editable = true;
            }
            field("Payment Permission"; Rec."Payment Permission") { ApplicationArea = all; }
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}