tableextension 50002 FixedAssestExt extends "Fixed Asset"
{
    fields
    {
        // Add changes to table fields here
        field(50001; "Warranty No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Asset Ownership"; Text[100]) { }
        field(50003; "Model No."; Code[120])
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "FA Sub Class 1"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Sub Group- 1".Code where("Sub Class" = field("FA Subclass Code"));
        }
        field(50005; "FA Sub Class 2"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Sub Group- 2".Code where("Parent Code" = field("FA Sub Class 1"));
        }
        field(50006; "Asset Old No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50007; "Asset Old Description"; text[50])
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