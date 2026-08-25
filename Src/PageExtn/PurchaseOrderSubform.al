pageextension 50007 PurchaseOrderSubformEXT extends "Purchase Order Subform"
{
    layout
    {
        // Add changes to page layout here

        modify("Line Amount")
        {
            trigger OnAfterValidate()
            var
                PurSetup: Record "Purchases & Payables Setup";
            begin
                if Rec.Type = Rec.Type::"Fixed Asset" then begin
                    PurSetup.Get;
                    Rec."Salvage Value" := (Rec."Line Amount" * PurSetup."Salvage Value") / 100;
                end;
            end;
        }
        modify("Bin Code")
        {
            Visible = false;
        }
        addbefore("Line Amount")
        {
            field("Salvage Value"; Rec."Salvage Value") { ApplicationArea = all; }
        }
        addafter("Shortcut Dimension 2 Code")
        {
            field("Shortcut Dimension 3 Code"; Rec."Shortcut Dimension 3 Code") { ApplicationArea = all; }
            field("Vehicle No.1"; Rec."Vehicle No.")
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
            field("Insurance No."; Rec."Insurance No.")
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