table 50190 "Salary Component"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Gross Total"; Text[50]) { }
        field(2; "PF"; Text[50]) { }
        field(3; "ESI"; Text[50]) { }
        field(4; "Income Tax"; Text[50]) { }
        field(5; "Advance"; Text[50]) { }
        field(6; "Loan"; Text[50]) { }
        field(7; "Imprest"; Text[50]) { }
        field(8; "OtherDed"; Text[50]) { }
        field(9; "Net Total"; Text[50]) { }
        field(10; "NPS"; Text[50]) { }
        field(11; "MobileDeduction"; Text[50]) { }
        field(12; "AssetsAuction"; Text[50]) { }
        field(13; "Food Allowance"; Text[50]) { }
        field(14; "LWF"; Text[50]) { }
        field(15; "Spot Excellence"; Text[50]) { }
        field(16; "Shabash Card"; Text[50]) { }
        field(17; "Referral Pay"; Text[50]) { }
        field(18; "Referral Bonus"; Text[50]) { }
        field(19; "CabDeduction"; Text[50]) { }
        field(20; "Other Earnings"; Text[50]) { }
        field(21; "Food"; Text[50]) { }
        field(22; "ProfTax"; Text[50]) { }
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