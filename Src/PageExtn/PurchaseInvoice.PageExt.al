pageextension 50231 "Purchase Invoice Pageext" extends "Purchase Invoice"
{
    layout
    {

        addafter("Vendor Invoice No.")
        {
            field("Invoice Posting Date"; Rec."Invoice Posting Date")
            {
                ApplicationArea = all;
            }
            field("Driver Code"; Rec."Driver Code")
            {
                ApplicationArea = all;
            }
            field("Manual Driver Code"; Rec."Manual Driver Code")
            {
                ApplicationArea = all;
            }
            field("Integrated Mst"; Rec."Integrated Mst") { ApplicationArea = all; }
        }
        // Add changes to page l
        addafter("Include GST in TDS Base")
        {
            field(IBT; Rec.IBT)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field(Type; Rec.Type)
            {
                ApplicationArea = all;
            }
            field("Vehicle No.1"; Rec."Vehicle No.")
            {
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
        addafter("&Invoice")
        {
            action(AutoPost)
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                trigger OnAction()
                var
                    PurchaseSoc: Codeunit "Purchase Auto Posting";
                begin
                    PurchaseSoc.Run();
                end;
            }
        }
    }

    var
        myInt: Integer;
        PageEditable: Boolean;


}