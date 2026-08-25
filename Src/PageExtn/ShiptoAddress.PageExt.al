pageextension 50012 ShiptoAddressExt extends "Ship-to Address"
{
    layout
    {
        // Add changes to page layout here
        addafter(City)
        {
            field("Registered On"; Rec."Registered On")
            { ApplicationArea = all; }
            field(Active; Rec.Active) { ApplicationArea = all; }
            field(Address_line3; Rec.Address_line3) { ApplicationArea = all; }
            field(IsBillingAddress; Rec.IsBillingAddress) { ApplicationArea = all; }
            field("Gst Exempt"; Rec."Gst Exempt") { ApplicationArea = all; }
            field(ActiveFlag; Rec.ActiveFlag) { ApplicationArea = all; }
            field("Updated By"; Rec."Updated By") { ApplicationArea = all; }
            field("Updated On"; Rec."Updated On") { ApplicationArea = all; }
            field(CreatedBy; Rec.CreatedBy) { ApplicationArea = all; }
            field(CreatedOn; Rec.CreatedOn) { ApplicationArea = all; }
        }
    }


    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}