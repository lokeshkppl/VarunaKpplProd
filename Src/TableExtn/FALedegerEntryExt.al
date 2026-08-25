tableextension 50200 FALedgerExt extends "FA Ledger Entry"
{
    fields
    {
        field(60001; "Audit Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = true;

        }


        field(60004; "Responsible Employee"; Text[50])
        {
            //DataClassification = ToBeClassified;
            Editable = true;
        }
        field(60005; "FA Audited"; Boolean)
        {
            // DataClassification = ToBeClassified;
        }
        field(60006; "FA Status"; Option)
        {
            OptionMembers = " ",Active," Under Repair",Disposed,"Not Found",Excess;
            OptionCaption = ' ,Active,Under Repair,Disposed,Not Found,Excess';
            DataClassification = ToBeClassified;
        }
        field(60007; "FA Remarks"; Text[100])
        {
            // DataClassification = ToBeClassified;
            Editable = true;
        }
        field(60008; "FA Audited By"; Text[50])
        {
            //DataClassification = ToBeClassified;
            Editable = true;
        }
        field(60009; "FA Audited Date"; Date)
        {
            // DataClassification = ToBeClassified;
            Editable = true;
        }
        field(60010; "FA Name"; Text[100])
        {
            Editable = false;
        }
        field(60011; "Responsible Employee Name"; Text[100])
        {
            Editable = false;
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