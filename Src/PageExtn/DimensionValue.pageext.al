pageextension 50013 DimensionValueEXT extends "Dimension Values"
{
    layout
    {
        // Add changes to page layout here
        addafter(Name)
        {
            field("Staging Code"; Rec."Staging Code")
            {
                ApplicationArea = all;

            }
            field("Global Dimension No."; Rec."Global Dimension No.")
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
        StagingName: Text;

    trigger OnOpenPage()
    begin
        //  StagingName := Rec."Dimension Code";
    end;
}