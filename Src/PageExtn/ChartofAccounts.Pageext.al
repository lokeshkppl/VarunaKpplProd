pageextension 50201 "Chart of Accounts pageExt" extends "Chart of Accounts"
{
    layout
    {
        // Add changes to page layout here
        addafter("Direct Posting")
        {
            field("Exclude From Approval"; Rec."Exclude From Approval")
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