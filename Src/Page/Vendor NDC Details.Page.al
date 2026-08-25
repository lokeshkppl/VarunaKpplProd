page 50190 "Vendor NDC Details"
{
    PageType = List;
    SourceTable = Vendor;
    ApplicationArea = All;
    Caption = 'No Dues Certificate';

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false; // Vendor No. should be non-editable
                }

                field("NDC Date"; Rec."NDC Date")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    var
                        VendorLedger: Record "Vendor Ledger Entry";
                        DueAmount: Decimal;
                    begin
                        // Calculate the Due Amount as of the NDC Date
                        DueAmount := 0;
                        VendorLedger.SetRange("Vendor No.", Rec."No.");
                        VendorLedger.SetFilter("Posting Date", '<=%1', Rec."NDC Date");
                        VendorLedger.SetFilter("Remaining Amount", '<>%1', 0); // Only open (unpaid) entries

                        if VendorLedger.FindSet() then
                            repeat
                                DueAmount += VendorLedger."Remaining Amount"; // Sum of all dues
                            until VendorLedger.Next() = 0;

                        Rec."NDC Amount" := DueAmount; // Populate the amount field
                        Rec.Modify();
                    end;
                }

                field("NDC Amount"; Rec."NDC Amount")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("NDC Certificate No."; Rec."NDC Certificate No.")
                {
                    ApplicationArea = all;
                }
                field(Reason; Rec.Reason)
                {
                    ApplicationArea = all;
                }
            }
        }
    }
}
