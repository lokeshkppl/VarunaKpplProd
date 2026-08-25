table 50251 "IBT Trans Line"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Dcument No."; Code[20]) { }
        field(2; "GL Account No."; Code[20]) { }
        field(3; "GL Account Name"; Code[20]) { }
        field(4; Qunatity; Decimal) { }
        field(5; "Line No."; Integer) { AutoIncrement = true; }
        field(6; "Unit Cost"; Decimal) { }
        field(7; "Amount"; Decimal) { }
        field(14; "HSN Code"; Code[20]) { }
        field(8; "IGST Amount"; Decimal) { }
        field(9; "IGST %"; Integer) { }
        field(10; "CGST Amount"; Decimal) { }
        field(11; "CGST %"; Integer) { }
        field(12; "SGST Amount"; Decimal) { }
        field(13; "SGST %"; Integer) { }
    }

    keys
    {
        key(Key1; "Dcument No.", "Line No.")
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