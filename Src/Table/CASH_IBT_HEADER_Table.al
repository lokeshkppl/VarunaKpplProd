table 50151 CashIBTHeader
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Amount; Decimal)
        {
            DataClassification = CustomerContent;

        }
        field(2; "From Location Code"; Code[20])
        {
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                if "From Location Code" = "To Location Code" then
                    Error('From Location and To Location cannot be the same.');
            end;
        }
        field(3; "To Location Code"; Code[20])
        {
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                if "From Location Code" = "To Location Code" then
                    Error('From Location and To Location cannot be the same.');
            end;
        }
        field(4; "Entry No."; Integer) { DataClassification = SystemMetadata; AutoIncrement = true; }
        field(5; "Payment Released"; Boolean)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(6; "Payment Recieved"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(7; Reject; Boolean)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(8; Posted; Boolean)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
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