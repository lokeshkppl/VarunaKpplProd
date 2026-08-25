page 50180 "E-Mist Setup"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "E-Mist Setup";

    layout
    {
        area(Content)
        {
            repeater(General)

            {
                field(SRNO; Rec.SRNO) { ApplicationArea = all; }
                field(DocType; Rec.DocType)
                {
                    ApplicationArea = all;
                }
                field("G/L Accounts"; Rec."G/L Accounts")
                {
                    ApplicationArea = all;
                }
                field("G/L Accounts Deb"; Rec."G/L Accounts Deb")
                {
                    ApplicationArea = all;
                }
                field("G/L Accounts Exp588"; Rec."G/L Accounts Exp588") { ApplicationArea = all; }
                field("G/L Accounts Exp620"; Rec."G/L Accounts Exp620") { ApplicationArea = all; }
                field("G/L Accounts Exp643"; Rec."G/L Accounts Exp643") { ApplicationArea = all; }
                field("G/L Accounts Exp997"; Rec."G/L Accounts Exp997") { ApplicationArea = all; }
                field(ISIBTGL; Rec.ISIBTGL)
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {

                trigger OnAction()
                begin

                end;
            }
        }
    }

    var
        myInt: Integer;
}