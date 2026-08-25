pageextension 50014 DimesionValueListEXT   extends "Dimension Value List"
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
        }
    }
    
    actions
    {
        // Add changes to page actions here
    }
    
    var
        myInt: Integer;
}