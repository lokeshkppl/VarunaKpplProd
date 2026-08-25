table 50198 "Darwin Salary Setup"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Component"; Option)
        {
            OptionMembers = "Gross Total","PF","ESI","Income Tax","Advance","Loan","Imprest","OtherDed","Net Total","NPS","MobileDeduction","AssetsAuction","Food Allowance","LWF","Spot Excellence","Shabash Card","Referral Pay","Referral Bonus","CabDeduction","Other Earnings","Food","ProfTax","Net Total(H)","Conveyance Allowance","Conveyance Allowance.";
            OptionCaption = 'Gross Total,PF,ESI,Income Tax,Advance,Loan,Imprest,OtherDed,Net Total,NPS,MobileDeduction,AssetsAuction,Food Allowance,LWF,Spot Excellence,Shabash Card,Referral Pay,Referral Bonus,CabDeduction,Other Earnings,Food,ProfTax,Net Total(H),Conveyance Allowance,Conveyance Allowance';
            Caption = 'Darwin PayElement';

        }
        field(23; "G/L Accounts"; Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(24; "Transaction Type (Dr. / Cr.)"; Option)
        {
            OptionMembers = D,C;
        }
        field(25; Consolidation; Option)
        {
            OptionMembers = Y,N;
        }
        field(26; "Basis of Consolidation"; Option)
        {
            OptionMembers = L,E;
        }
        field(27; Status; Option)
        {
            OptionMembers = A,P,H;
        }
    }

    keys
    {

    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}