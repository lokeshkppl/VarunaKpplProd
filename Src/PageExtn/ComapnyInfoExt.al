pageextension 50015 "Comapny Info Ext" extends "Company Information"
{
    layout
    {
        addafter("Home Page")
        {
            field("CIN No"; Rec."CIN No") { ApplicationArea = all; }
            field("Corporate Office Address"; Rec."Corporate Office Address") { ApplicationArea = all; MultiLine = true; }
            field("Reg. Office Address"; Rec."Reg. Office Address") { ApplicationArea = all; MultiLine = true; }
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}