pageextension 50206 "Purchase Quote" extends "Purchase Quote"
{
    layout
    {
        // Add changes to page layout here

        addafter("Shortcut Dimension 2 Code")
        {
            field("Department Code"; Rec."Department Code")
            {
                ApplicationArea = all;
            }
        }
        addafter("Assigned User ID")
        {
            field("Purchase Group"; Rec."Purchase Group")
            {
                ApplicationArea = all;
            }
            field("Requisition No."; Rec."Requisition No.")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Vendor Contact"; Rec."Vendor Contact")
            {
                ApplicationArea = all;
            }
            field("Vendor Phone No."; Rec."Vendor Phone No.")
            {
                ApplicationArea = all;
            }
            field("Vendor E-Mail"; Rec."Vendor E-Mail")
            {
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
        modify(MakeOrder)
        {
            trigger OnAfterAction()
            var
                myInt: Integer;
                PurReq: Record "Purchase Requisition Header";
            begin
                if PurReq.Get(Rec."Requisition No.") then begin
                    PurReq."Order Created On" := WorkDate();
                    PurReq.Modify();
                    CurrPage.Update();
                end;
            end;
        }
    }

    var
        myInt: Integer;
}