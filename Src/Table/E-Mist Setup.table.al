table 50180 "E-Mist Setup"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; DocType; Code[20])
        {
            DataClassification = ToBeClassified;
            // TableRelation = "Staging_E-mist_Trans_Header"."Doc Type";
        }
        field(2; "G/L Accounts"; Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(5; "G/L Accounts Deb"; Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(6; "G/L Accounts Exp588"; Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(7; "G/L Accounts Exp620"; Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(8; "G/L Accounts Exp997"; Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(9; "G/L Accounts Exp643"; Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(3; "ISIBTGL"; Boolean) { }
        field(4; SRNO; Integer) { }
    }

    keys
    {
        key(PK; SRNO) { }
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