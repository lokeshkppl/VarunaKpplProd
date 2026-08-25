page 60005 "No Dues Certificate"
{
    Caption = 'No Dues Certificate';
    PageType = Card;
    DelayedInsert = true;
    //PageType = Worksheet;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = NDCvendorrecord;
    Editable = true;


    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Vendor No"; Rec."Vendor No.")
                {
                    ApplicationArea = Basic, Suite;

                }
                field("NDC as on Date"; Rec."NDC as on Date")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = true;

                    // trigger OnValidate()
                    // var
                    //     TotalAmount: Decimal;
                    // begin
                    //     TotalAmount := CalculateVendorLedgerTotal(Rec."Vendor No.", Rec."NDC as on Date");
                    //     Rec."NDC Amount" := TotalAmount; // Update the total amount field
                    // end;
                }
                field("NDC Amount"; Rec."NDC Amount")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = true;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        VendorLedgerEntry: Record "Vendor Ledger Entry";
                        VendorLedgerPage: Page "Vendor Ledger Entries";
                    begin
                        // Ensure Vendor No. and As On Date are filled
                        if (Rec."Vendor No." = '') then
                            Error('Please select a Vendor first.');

                        if (Rec."NDC as on Date" = 0D) then
                            Error('Please select an "As On Date".');

                        // Open Vendor Ledger Entries with filters applied
                        VendorLedgerEntry.SetRange("Vendor No.", Rec."Vendor No.");
                        VendorLedgerEntry.SetFilter("Due Date", '<=%1', Rec."NDC as on Date"); // Show only overdue or due till the selected date

                        if Page.RunModal(0, VendorLedgerEntry) = Action::LookupOK then begin
                            Rec."NDC Amount" := VendorLedgerEntry."Remaining Amount"; // Update Amount
                            Rec.Modify();
                        end;
                    end;

                }
                field("Vendor Balance as on NDC Date"; Rec."Vendor Balance as on NDC Date")
                {
                    ApplicationArea = Basic, Suite;

                }
                field(Reason; Rec.Reason)
                {
                    ApplicationArea = Basic, Suite;
                }
            }
        }
    }
    trigger OnOpenPage()
    var
        IsLookupMode: Boolean;
        Vend: Record Vendor;
        vendorNo: Code[20];
    begin
        Getfilters();
        setfilter();
        CurrPage.Editable(true);
    end;

    local procedure Getfilters()

    begin
        if Rec.GetFilters() <> '' then
            Rec."Vendor No." := Rec.GetFilter("Vendor No.");

    end;

    local procedure setfilter()

    begin
        Rec.SetFilter("Vendor No.", Rec."Vendor No.");
        CurrPage.Update(false);
    end;

    // procedure CalculateVendorLedgerTotal(VendorNo: Code[20]; AsOfDate: Date): Decimal
    // var
    //     VendorLedgerEntry: Record "Vendor Ledger Entry";
    //     TotalAmount: Decimal;
    // begin
    //     TotalAmount := 0;

    //     // Set filter for the vendor and the date
    //     VendorLedgerEntry.SetRange("Vendor No.", VendorNo);
    //     VendorLedgerEntry.SetFilter("Posting Date", '<=%1', AsOfDate);

    //     // Iterate through the entries and sum the amount
    //     if VendorLedgerEntry.FindSet() then
    //         repeat
    //             TotalAmount += VendorLedgerEntry."Amount"; // Adjust the field name as needed
    //         until VendorLedgerEntry.Next() = 0;

    //     exit(TotalAmount);
    // end;
    // actions
    // {
    //     area(Processing)
    //     {
    //         action(ActionName)
    //         {

    //             trigger OnAction()
    //             begin

    //             end;
    //         }
    //     }
    // }

    // var
    //     myInt: Integer;
}
