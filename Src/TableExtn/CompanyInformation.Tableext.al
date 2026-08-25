tableextension 50080 "Company Info TableExt" extends "Company Information"
{
    fields
    {
        field(50000; "Corporate Office Address"; Text[250])
        {

        }
        field(50001; "Reg. Office Address"; Text[250]) { }
        field(50002; "Contact Details"; Text[250]) { }
        field(50003; "Bank Account Name"; Text[250]) { }
        field(50004; "Bank Account Number"; Code[30]) { }
        field(50005; "Bank Account Type"; Code[20]) { }
        field(50006; "Bank Branch IFSC"; Code[20]) { }
        field(50007; "CIN No"; Code[50]) { }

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