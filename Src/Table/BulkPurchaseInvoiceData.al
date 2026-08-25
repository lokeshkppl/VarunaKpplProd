table 50172 "Bulk Purchase Invoice Data"
{
    Caption = 'Bulk Sales Order Data';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; BigInteger)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(2; "Vendor Code"; Code[20])
        {
            Caption = 'Vendor Code';
        }
        field(3; "Posting Date"; Date)
        {
            Caption = ' Posting Date ';
        }

        field(4; "GL Code"; Code[20])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(5; Quantity; Decimal)
        {
            Caption = 'Quantity';
        }
        field(6; "Unit Price"; Decimal)
        {
            Caption = 'Unit Price ';
        }
        field(7; Location; Code[10])
        {
            Caption = 'Location';
        }

        // field(8; "Department Code"; Code[20])
        // {
        //     Caption = 'Project Code';
        // }

        field(9; Verified; Boolean)
        {
            Caption = 'Verified';
        }
        field(10; "PI Created"; Boolean)
        {
            Caption = 'PI Created';
        }
        field(11; "Purchase Invoice No."; Code[20])
        {
            Caption = 'Purchase Invoice No.';
        }
        field(12; "PI Posted"; Boolean)
        {
            Caption = 'PI Posted';
        }
        field(13; "Posted Purchase Invoice No."; Code[20])
        {
            Caption = 'Posted Purchase Invoice No.';
        }
        field(14; Error; Boolean)
        {
            Caption = 'Error';
        }
        field(15; "Error Message"; Text[2048])
        {
            Caption = 'Error Message';
        }
        field(16; "Purchase Invoice Line No."; Integer)
        {
            Caption = 'Purchase Invoice Line No.';
        }
        field(17; "Month Code"; Code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(18; "Vendor Invoice No."; Code[20])
        {
            Caption = 'Vendor Invoice No.';
        }
        field(19; "Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(20; "GST Group"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(21; "HSN/SAC Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(22; "Insurence No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(23; "TDS Section"; Code[20])
        {
            DataClassification = ToBeClassified;
        }


        //<-KPPL-S-2301217
    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    begin

    end;
}
