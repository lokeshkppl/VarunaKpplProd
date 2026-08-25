table 50034 "Vendor Address Master"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; addressid; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; vendorcode; Integer)
        {
            DataClassification = ToBeClassified;
            TableRelation = Vendor."Vendor ID";

        }
        field(3; address_line1; Text[100])
        {
            DataClassification = ToBeClassified;

        }
        field(4; address_line2; Text[50])
        {
            DataClassification = ToBeClassified;

        }
        field(5; address_line3; Text[200])
        {
            DataClassification = ToBeClassified;

        }
        field(6; city_code; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(7; pincode; Text[6])
        {
            DataClassification = ToBeClassified;

        }
        field(8; state; Text[50])
        {
            DataClassification = ToBeClassified;

        }
        field(9; phone; Text[50])
        {
            DataClassification = ToBeClassified;

        }
        field(10; email; Text[100])
        {
            DataClassification = ToBeClassified;

        }
        field(11; ActiveFlag; Boolean)
        {
            DataClassification = ToBeClassified;

        }
        field(12; Remark; Text[200])
        {
            DataClassification = ToBeClassified;

        }
        field(13; tan; Text[50])
        {
            DataClassification = ToBeClassified;

        }
        field(14; isRegistered; Boolean)
        {
            DataClassification = ToBeClassified;

        }
        field(15; registeredon; Date)
        {
            DataClassification = ToBeClassified;

        }
        field(16; gstNo; Code[30])
        {
            DataClassification = ToBeClassified;

        }
        field(17; gstexempt; Boolean)
        {
            DataClassification = ToBeClassified;

        }
        field(18; createby; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(19; createdon; Date)
        {
            DataClassification = ToBeClassified;

        }
        field(20; updateby; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(21; updatedon; Date)
        {
            DataClassification = ToBeClassified;

        }
        field(22; "Error"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(23; "Error Message"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(24; "Created"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; addressid)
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