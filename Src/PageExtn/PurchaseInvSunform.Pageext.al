pageextension 50019 PurchaseInvSubformEXT extends 55
{
    layout
    {
        // Add changes to page layout here
        modify("Insurance No.") { Visible = true; }
        modify(PurchDetailLine)
        {
            Editable = PageEditable;
        }
        addafter("Insurance No.")
        {
            field("Vehicle No.1"; Rec."Vehicle No.")
            {
                ApplicationArea = all;
                Editable = PageEditable;
            }
            field("Driver Code"; Rec."Driver Code")
            {
                ApplicationArea = all;
            }
            field("Manual Driver Code"; Rec."Manual Driver Code")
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
        PageEditable: Boolean;

    trigger OnAfterGetCurrRecord()
    var
        PurchaseLine: Record "Purchase Line";
    begin
        if Rec."Receipt No." <> '' then
            PageEditable := false else
            PageEditable := true;
    end;
}