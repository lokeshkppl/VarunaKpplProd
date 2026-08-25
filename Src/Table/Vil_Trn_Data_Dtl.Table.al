table 50035 "Vil_Trn_Data_Dtl"
{
    DataClassification = ToBeClassified; // Adjust data classification as per your requirement

    fields
    {
        field(1; "DataID"; Integer)
        {
            DataClassification = ToBeClassified; // Adjust data classification as needed
        }

        field(2; "DocTypeID"; Integer)
        {
            DataClassification = ToBeClassified;
        }

        field(3; "DocID"; Integer)
        {
            DataClassification = ToBeClassified;
        }

        field(4; "DocNumber"; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(5; "DocDate"; Date)
        {
            DataClassification = ToBeClassified;
        }

        field(6; "HSN"; Code[10])
        {
            DataClassification = ToBeClassified;
        }

        field(7; "SAC"; Code[10])
        {
            DataClassification = ToBeClassified;
        }

        field(8; "TaxableAmount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(9; "IGSTRate"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(10; "IGST"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(11; "SGSTRate"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(12; "SGST"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(13; "CGSTRate"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(14; "CGST"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(15; "RCM_FCM"; Code[10])
        {
            DataClassification = ToBeClassified;
        }

        field(16; "InputTaxCredit"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(17; "BusinessType"; Code[10])
        {
            DataClassification = ToBeClassified;
        }

        field(18; "AccountCode"; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(19; "OldAccountCode"; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(20; "ItemCode"; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(21; "ItemName"; Text[100])
        {
            DataClassification = ToBeClassified;
        }

        field(22; "Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(23; "Rate"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(24; "TPAmount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "DataID")
        {
            Clustered = true;
        }
    }
}
