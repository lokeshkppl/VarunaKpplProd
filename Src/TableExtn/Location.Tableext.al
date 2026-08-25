tableextension 50107 "Location TableExt" extends Location
{
    fields
    { 
        field(50000; "Loc Code"; Code[20])
        { }
        field(50001; "Report Location"; Code[20])
        {
            // TableRelation = Location;
        }
        field(50009; "Loc Id"; Integer)
        {
            DataClassification = ToBeClassified;
            TableRelation = Stg_VIL_Mst_Branch."Loc Id" where("Loc Code" = field(Code));
        }
        field(50002; "LocAdd2"; Text[50])
        {
            DataClassification = ToBeClassified;

        }
        field(50003; "ActiveFlag"; Boolean)
        {
            DataClassification = ToBeClassified;

        }
        field(50004; "BilledAt"; Text[50])
        {
            DataClassification = ToBeClassified;

        }
        field(50005; "Zone_ID"; Code[30])
        {
            DataClassification = ToBeClassified;

        }
        field(50006; "Devision Code"; Code[30])
        {
            DataClassification = ToBeClassified;

        }
        field(50007; "Updated By"; Code[30])
        {
            DataClassification = ToBeClassified;

        }
        field(50008; "Updated On"; DateTime)
        {
            DataClassification = ToBeClassified;

        }
        field(50010; LocCityId; Code[10]) { }
        field(50011; LocAddr2; Text[100]) { }
        field(50012; "Petty Cash G/L Account No."; Code[20])
        {
            DataClassification = CustomerContent;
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