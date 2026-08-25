pageextension 50209 "Fixed Asset Card PageExt" extends "Fixed Asset Card"
{
    layout
    {
        // Add changes to page layout here
        addafter("Warranty Date")
        {
            field("Warranty No."; Rec."Warranty No.") { ApplicationArea = all; }
        }
        addafter("HSN/SAC Code")
        {
            field("Asset Ownership"; Rec."Asset Ownership") { ApplicationArea = all; }
            field("Model No."; Rec."Model No.") { ApplicationArea = all; }
            field("FA Sub Class 1"; Rec."FA Sub Class 1") { ApplicationArea = all; }
            field("FA Sub Class 2"; Rec."FA Sub Class 2") { ApplicationArea = all; }
            field("Asset Old No."; Rec."Asset Old No.") { ApplicationArea = all; }
            field("Asset Old Description";Rec."Asset Old Description") { ApplicationArea = all; }
        }
        modify(DepreciationStartingDate)
        {
            trigger OnAfterValidate()
            var
                FADepretitatinBook1: Record 5612;
                PRL: Record "Purch. Rcpt. Line";
            begin
                PRL.SetRange(Type, PRL.Type::"Fixed Asset");
                PRL.SetRange("No.", Rec."No.");
                if PRL.FindFirst() then begin
                    FADepretitatinBook1.SetRange("FA No.", Rec."No.");
                    if FADepretitatinBook1.FindFirst() then begin
                        if FADepretitatinBook1."Depreciation Starting Date" > PRL."Posting Date" then
                            Error('Please correct the date');
                    end;
                end;
            end;
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;

    // trigger OnAfterGetCurrRecord()
    // var
    //     FADepretitatinBook1: Record 5612;
    //     PRL: Record "Purch. Rcpt. Line";
    // begin
    //     PRL.SetRange(Type, PRL.Type::"Fixed Asset");
    //     PRL.SetRange("No.", Rec."No.");
    //     if PRL.FindFirst() then begin
    //         FADepretitatinBook1.SetRange("FA No.", Rec."No.");
    //         if FADepretitatinBook1.FindFirst() then begin
    //             FADepretitatinBook1."Depreciation Starting Date" := PRL."Posting Date";
    //             FADepretitatinBook1.Modify();
    //         end;
    //     end;
    // end;
}