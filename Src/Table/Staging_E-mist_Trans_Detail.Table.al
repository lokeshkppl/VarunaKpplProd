table 50044 "Staging_E-mist_Trans_Detail"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "EntryNo"; Integer)
        {
            DataClassification = ToBeClassified;
        }

        field(2; "DocumentType"; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(3; "EmistDocID"; Integer)
        {
            DataClassification = ToBeClassified;
        }

        field(4; "DocumentNo"; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(5; "PostingDate"; Date)
        {
            DataClassification = ToBeClassified;
        }

        field(6; "HSNNo"; Code[10])
        {
            DataClassification = ToBeClassified;
        }

        field(7; "SACNo"; Code[10])
        {
            DataClassification = ToBeClassified;
        }

        field(8; "GSTBaseAmount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(9; "IGSTPercentage"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(10; "IGSTAmount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(11; "SGSTPercentage"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(12; "SGSTAmount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(13; "CGSTPercentage"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(14; "CGSTAmount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(15; "ReverseCharge"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(16; "Availment"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(17; "BusinessType"; Code[10])
        {
            DataClassification = ToBeClassified;
        }

        field(18; "GLAccountNo"; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(19; "OldGLAccount"; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(20; "ItemNo"; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(21; "ItemName"; Text[100])
        {
            DataClassification = ToBeClassified;
        }

        field(22; "Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(23; "UnitCost"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(24; "TPAmount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(54; "Doc Created"; Boolean) { }
    }

    keys
    {
        key(PK; DocumentNo, DocumentType, EntryNo)
        {
            Clustered = true;
        }
    }
}
