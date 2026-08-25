table 60002 FA_Audit_custom_record
{
    DataClassification = ToBeClassified;

    fields
    {
        field(60001; "Audit Date"; Date)
        {
            // DataClassification = ToBeClassified;
            Editable = true;

        }
        field(60002; "FA No."; Code[20])
        {
            // DataClassification = ToBeClassified;

        }
        field(60003; "FA Location"; Code[20])
        {
            Editable = false;
            // DataClassification = ToBeClassified;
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
            OptionMembers = " ",Active," Under Repair",Disposed;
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
        field(60010; EntryNo; Integer)
        {
            AutoIncrement = true;
        }
    }

    keys
    {
        key(EntryNo; EntryNo)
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