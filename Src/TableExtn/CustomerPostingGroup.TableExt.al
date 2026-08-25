tableextension 50101 "CustomerPostingGroup TableEXT" extends "Customer Posting Group"
{
    fields
    {
        field(50000; "Group ID"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Group Code"; Code[10]) { }
        field(50002; "Group Name"; Text[100]) { }
        field(50003; Active; Boolean) { }
        field(50004; "User ID"; Code[50]) { }
        field(50005; "Date & Time"; DateTime) { }
        field(50006; "Is Main Group"; Boolean) { }
        field(50007; "Main Grp Code"; Code[100]) { }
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