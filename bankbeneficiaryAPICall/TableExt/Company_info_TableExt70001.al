tableextension 70001 "Company Info Table Ext" extends "Company Information"
{
    fields
    {
        // Add changes to table fields here
        field(70001; requestUUID; Text[40])
        {
            DataClassification = ToBeClassified;
        }
        field(70002; serviceRequestId; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(70003; serviceRequestVersion; Text[3])
        {
            DataClassification = ToBeClassified;
        }
        field(70004; channelId; Text[10])
        {
            DataClassification = ToBeClassified;
        }
        field(70005; corpCode; Text[100])
        {
            DataClassification = ToBeClassified;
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