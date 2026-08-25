pageextension 50202 "Vendor List PageExt" extends "Vendor List"
{
    Editable = true;
    layout
    {
        modify("No.")
        {
            Editable = false;
        }
        modify(Name)
        {
            Editable = false;
        }
        modify("Location Code")
        {
            Editable = false;
        }
        modify("Phone No.")
        {
            Editable = false;
        }
        modify(Contact)
        {
            Editable = false;
        }
        modify("Search Name")
        {
            Editable = false;
        }
        addafter(Name)
        {

            field("Vendor ID"; Rec."Vendor ID")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field(OwnerId; Rec.OwnerId)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field(regMSMED; Rec.regMSMED)
            {
                Editable = false;
                ApplicationArea = all;
            }
            field("MSME Registered"; Rec."MSME Registered")
            {
                ApplicationArea = all;
                Editable = false;

            }
            field("NDC Date"; Rec."NDC Date")
            {
                ApplicationArea = all;
                Editable = true;
            }
            field("NDC Amount"; Rec."NDC Amount")
            {
                ApplicationArea = all;
                Editable = true;
                trigger OnLookup(var Text: Text): Boolean
                var
                    VendorLedgerEntry: Record "Vendor Ledger Entry";
                    VendorLedgerPage: Page "Vendor Ledger Entries";
                    diff: Decimal;
                begin
                    // Ensure Vendor No. and As On Date are filled
                    // if (Rec."Vendor No." = '') then
                    //     Error('Please select a Vendor first.');

                    if (Rec."NDC Date" = 0D) then
                        Error('Please select an "As On Date".');

                    // Open Vendor Ledger Entries with filters applied
                    VendorLedgerEntry.SetRange("Vendor No.", Rec."No.");
                    VendorLedgerEntry.SetFilter("Due Date", '<=%1', Rec."NDC Date"); // Show only overdue or due till the selected date

                    if Page.RunModal(0, VendorLedgerEntry) = Action::LookupOK then begin
                        Rec."NDC Amount" := VendorLedgerEntry."Remaining Amount"; // Update Amount
                        diff := (Rec."NDC Amount" + Rec."Vendor Balance as on NDC Date");
                        Rec.DIfference := diff;
                        Rec.Modify();
                    end;
                end;

            }
            field("Vendor Balance as on NDC Date"; Rec."Vendor Balance as on NDC Date")
            {
                ApplicationArea = all;
                Editable = true;
            }
            field(Reason; Rec.Reason)
            {
                ApplicationArea = all;
                Editable = true;
            }
            field(DIfference; Rec.DIfference)
            {
                ApplicationArea = all;
                Editable = false;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
    // trigger OnOpenPage()
    // var
    //     myInt: Integer;
    //     UserSetup: Record "User Setup";
    // begin
    //     UserSetup.Get(UserId);
    //     Rec.SetRange("Vendor Posting Group", UserSetup."Vendor Posting Group Filter");
    // end;

}