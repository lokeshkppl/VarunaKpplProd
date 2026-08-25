table 70000 "TDS Rates New"
{
    DataClassification = ToBeClassified;
    LookupPageId = "TDS Rates New";
    DrillDownPageId = "TDS Rates New";

    fields
    {
        field(1; "TDS Section"; Code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Assessee Code"; Code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(3; "Effective Date"; Date)
        {
            DataClassification = ToBeClassified;

        }
        field(4; "Concessional Code"; Code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(5; "Surcharge Threshold Amount"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(6; "TDS Threshold Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Per Contract Value"; Decimal)
        {
            DataClassification = ToBeClassified;
        }


    }

    keys
    {
        key(Key1; "TDS Section", "Assessee Code", "Effective Date", "Concessional Code")
        {
            Clustered = true;
        }
        key(key2; "TDS Section", "Effective Date")
        {

        }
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