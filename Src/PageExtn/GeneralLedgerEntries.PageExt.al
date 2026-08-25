pageextension 50140 "General Ledger Entries PageExt" extends "General Ledger Entries"
{
    layout
    {
        // Add changes to page layout here
        addafter("External Document No.")
        {
            field(IsGen; Rec.IsGen)
            {
                ApplicationArea = all;
            }
            field("Loc From"; Rec."Loc From") { ApplicationArea = all; }
            field("Loc To"; Rec."Loc To") { ApplicationArea = all; }
            field("Emp Code"; Rec."Emp Code") { ApplicationArea = all; }
            field("SECURITY-COURT"; Rec."SECURITY-COURT") { ApplicationArea = all; }
            field("SECURITY-CUSTOMER"; Rec."SECURITY-CUSTOMER") { ApplicationArea = all; }
            field("SECURITY-RENT"; Rec."SECURITY-RENT") { ApplicationArea = all; }
            field("SECURITY-OTHERS"; Rec."SECURITY-OTHERS") { ApplicationArea = all; }
            field("SECURITY-TELEPHONE"; Rec."SECURITY-TELEPHONE") { ApplicationArea = all; }
            field(PREPAID; Rec.PREPAID) { ApplicationArea = all; }
            field(WIP; Rec.WIP) { ApplicationArea = all; }
            field("FIN-YEAR"; Rec."FIN-YEAR") { ApplicationArea = all; }
            field(FD; Rec.FD) { ApplicationArea = all; }
            field("Manual Driver Code"; Rec."Manual Driver Code")
            {
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        // Add changes to page actions here

        modify(ReverseTransaction)
        {
            trigger OnBeforeAction()
            var
                myInt: Integer;
            begin
                // if Rec.Integrated = true then
                //     Error('You Can Not Reverse Transaction for Api')
                // else
                //     exit;
            end;
        }
    }

    var
        myInt: Integer;
}