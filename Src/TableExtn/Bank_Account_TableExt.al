tableextension 50151 BankAccounTableEXT extends "Bank Account"
{
    fields
    {
        // Add changes to table fields here
        field(50101; "LOAN Amount"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(50102; "Principle Amount"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(50103; "Interest Amount"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(50104; "Account Type"; Option)
        {
            DataClassification = CustomerContent;
            OptionMembers = ,LOAN,BANK;
        }
    }

    keys
    {
        // Add changes to keys here
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
}