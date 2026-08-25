pageextension 50023 InsuranceList extends "Insurance List"
{
    layout
    {
        // Add changes to page layout here
        addbefore("Insurance Vendor No.")
        {
            field("Effective Date"; Rec."Effective Date") { ApplicationArea = all; }
            field("Expiration Date";Rec."Expiration Date") { ApplicationArea = all; }
            field("Vehicle No";Rec."Vehicle No") { ApplicationArea = all; }
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}