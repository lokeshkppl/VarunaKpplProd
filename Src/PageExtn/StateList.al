pageextension 50010 StatesListEXT extends States
{
    layout
    {
        // Add changes to page layout here
        addafter("State Code (GST Reg. No.)")
        {
            field(StateId; Rec.StateId) { ApplicationArea = all; }
            field("Country Id"; Rec."Country Id") { ApplicationArea = all; }
            field(Gstin; Rec.Gstin) { ApplicationArea = all; }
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