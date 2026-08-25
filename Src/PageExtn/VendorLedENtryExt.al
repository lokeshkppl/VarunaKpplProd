pageextension 50203 VendorLedger extends "Vendor Ledger Entries"
{
    layout
    {
        addafter("Shortcut Dimension 3 Code")
        {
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
        addafter("&Navigate")
        {
            action("NDC Format Report")
            {
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                Caption = 'NDC Format Report';
                Image = Report2;
                trigger OnAction()
                var
                    VendorLedgerRec: Record "Vendor Ledger Entry";
                begin
                    VendorLedgerRec.Reset();
                    VendorLedgerRec.SetRange("Vendor No.", Rec."Vendor No.");
                    // VendorLedgerRec.SetRange("Document No.", rec."Document No.");
                    if VendorLedgerRec.FindFirst() then begin
                        Report.Run(50203, true, false, VendorLedgerRec);
                    end;
                end;
            }
        }
    }

    var
        myInt: Integer;

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
    begin
        if UserSetup.Get(UserId) and (UserSetup."Vendor Posting Group Filter" <> '') then begin
            Rec.FilterGroup(0);
            Rec.SetFilter("Vendor Posting Group", UserSetup."Vendor Posting Group Filter");
            Rec.FilterGroup(2);
        end;
    end;
}