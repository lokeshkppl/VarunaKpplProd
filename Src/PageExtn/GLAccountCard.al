pageextension 50003 GlAccountCard extends "G/L Account Card"
{
    layout
    {
        // Add changes to page layout here
        addafter(Blocked)
        {
            // field("Including From Approval"; Rec."Including From Approval") { ApplicationArea = all; }
            field("Exclude From Approval"; Rec."Exclude From Approval") { ApplicationArea = all; }
            field("Insurance Gl"; Rec."Insurance Gl")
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