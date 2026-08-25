table 50027 "Remaing Amount For GL"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Document Type"; Option)
        {
            OptionMembers = ,Pre,Post,Requistion;
        }
        field(10; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(20; "Gl No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "G/L Account";
        }
        field(30; "Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(31; "Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(32; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(33; "Posting Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(34; "Shortcut Dimension Code 1"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(35; "Shortcut Dimension Code 2"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(36; "Shortcut Dimension Code 3"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(40; "Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(43; "Budget Type"; Code[50])
        {
            DataClassification = ToBeClassified;
        }

    }

    keys
    {
        key(Key1; "Document Type", "Document No.", "Line No.")
        {
            Clustered = true;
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