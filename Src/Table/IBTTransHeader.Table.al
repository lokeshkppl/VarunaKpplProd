table 50250 "IBT Trans Header"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Dcument No."; Code[20]) { }

        field(2; "Transfer From"; Code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(3; "Transfer To"; Code[20])
        {
            DataClassification = ToBeClassified;

        }
        //  field(4; "Posted Invoice No."; Code[20]) { }
        field(5; "Project Code"; Code[20]) { }
        //field(6; "Vendor No."; Code[20]) { }
        field(7; "Posting Date"; Date) { }
        field(8; "Posting Status"; Option)
        {
            OptionMembers = " ",Posted;
        }
        field(9; IsGen; Boolean) { }
        field(10; Acknowledgment; Text[250]) { }
        field(11; "Doc Type"; Code[20]) { }
        
    }

    keys
    {
        key(Key1; "Dcument No.")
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