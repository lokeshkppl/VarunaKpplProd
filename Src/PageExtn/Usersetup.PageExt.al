pageextension 50024 "UserSetup Pageext" extends "User Setup"
{
    layout
    {
        addafter("Salespers./Purch. Code")
        {
            field("Req Budget Approval Admin"; Rec."Req Budget Approval Admin")
            {
                ApplicationArea = all;
            }
            field("Audit Auth"; Rec."Audit Auth")
            {
                ApplicationArea = all;
            }
            field("Audit Changed"; Rec."Audit Changed") { ApplicationArea = all; }
            field("G/L Audit Reversal"; Rec."G/L Audit Reversal") { ApplicationArea = all; }
            field("Delete master Allow"; Rec."Delete master Allow")
            {
                ApplicationArea = all;
            }
            field("Edit Master Allow"; Rec."Edit Master Allow")
            {
                ApplicationArea = all;
            }
            field("Allow Darwin Acess"; Rec."Allow Darwin Acess")
            {
                ApplicationArea = all;
            }
            field("Customer Address Deletion"; Rec."Customer Address Deletion") { ApplicationArea = all; }
            field("Vendor Posting Group Filter"; rec."Vendor Posting Group Filter") { ApplicationArea = all; }
        }
        // addafter("Allow VAT To")
        // {
        //     field("High Bank Transaction"; Rec."High Bank Transaction")
        //     {
        //         ApplicationArea = All;
        //         Editable = true;
        //     }
        // }
    }
    actions
    {
        addfirst(Processing)
        {
            action(UpdateDates)
            {
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                var
                    UserSetup: Record "User Setup";
                begin
                    if Rec.FindFirst() then begin
                        repeat
                            Rec."Allow Posting From" := Today;
                            Rec."Allow Posting To" := Today;
                            Rec.Modify();
                        until Rec.Next() = 0;
                        // CurrPage.Update();

                        Message('Date Updated');
                    end;
                end;


            }
        }
    }
}
