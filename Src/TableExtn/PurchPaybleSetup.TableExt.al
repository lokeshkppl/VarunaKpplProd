tableextension 50204 "Purchase Payble Setup TableExt" extends "Purchases & Payables Setup"
{
    fields
    {
        // Add changes to table fields here
        field(50010; "THC No."; Code[10])
        {
            Description = 'VNA_DEV30_BIS001';
            TableRelation = "No. Series";
        }
        field(50011; "Truck Hire Charges A/c No."; Code[20])
        {
            Description = 'VNA_DEV30.01_BIS001';
            TableRelation = "G/L Account";
        }
        field(50012; "Loading Charges A/c No."; Code[20])
        {
            Description = 'VNA_DEV30.01_BIS001';
            TableRelation = "G/L Account";
        }
        field(50013; "Detention Charg. Load. A/c No."; Code[20])
        {
            Description = 'VNA_DEV30.01_BIS001';
            TableRelation = "G/L Account";
        }
        field(50014; "Unloading Expenses A/c No."; Code[20])
        {
            Description = 'VNA_DEV30.01_BIS001';
            TableRelation = "G/L Account";
        }
        field(50015; "Detention Charges A/c No."; Code[20])
        {
            Description = 'VNA_DEV30.01_BIS001';
            TableRelation = "G/L Account";
        }
        field(50016; "Other Charges A/c No."; Code[20])
        {
            Description = 'VNA_DEV30.01_BIS001';
            TableRelation = "G/L Account";
        }
        field(50017; "Claim Charges A/c No."; Code[20])
        {
            Description = 'VNA_DEV30.01_BIS001';
            TableRelation = "G/L Account";
        }
        field(50018; "Deduction Charges A/c No."; Code[20])
        {
            Description = 'VNA_DEV30.01_BIS001';
            TableRelation = "G/L Account";
        }
        field(50019; "Others A/c No."; Code[20])
        {
            Description = 'VNA_DEV30.01_BIS001';
            TableRelation = "G/L Account";
        }
        field(50020; "Late Penalty A/c No."; Code[20])
        {
            Description = 'VNA_DEV30.01_BIS001';
            TableRelation = "G/L Account";
        }
        field(50021; "Claim A/c No."; Code[20])
        {
            Description = 'VNA_DEV30.01_BIS001';
            TableRelation = "G/L Account";
        }
        field(50022; "Dala Charges A/c No."; Code[20])
        {
            Description = 'VNA_DEV30.01_BIS001';
            TableRelation = "G/L Account";
        }
        field(50023; "Late POD A/c No."; Code[20])
        {
            Description = 'D-MSPL-0048_PH852_SANSUD_12Oct2020';
            TableRelation = "G/L Account";
        }
        field(50025; "Advice Ledger No."; Code[20])
        {
            Description = 'BIS901';
            TableRelation = "No. Series";
        }
        field(50026; "Advice Document No."; Code[20])
        {
            Description = 'BIS901';
            TableRelation = "No. Series";
        }
        field(50027; "Auto Post Invoice"; Boolean)
        {
            Description = 'D-MSPL-0048_200011_MQNEHNAN_03Dec2019';
        }
        field(50028; "THC & LR Nos."; Code[10])
        {
            Description = 'NEHNAN-13Dec19';
            TableRelation = "No. Series";
        }
        field(50029; Email; Text[80])
        {
            Caption = 'E-Mail';
            Description = 'D-MSPL-0048_200016_VISPAR_28FEB2020';
            ExtendedDatatype = EMail;
        }
        field(50030; "ATH/BTH Template"; Code[10])
        {
            TableRelation = "Gen. Journal Template".Name;
        }
        field(50031; "ATH/BTH Batch"; Code[10])
        {
            TableRelation = "Gen. Journal Batch".Name where("Journal Template Name" = field("ATH/BTH Template"));
        }
        field(50032; "Recovery Nos."; Code[10])
        {
            TableRelation = "No. Series";
        }
        field(50033; "ATH/BTH Bank Account"; Code[20])
        {
            TableRelation = "Bank Account"."No.";
        }
        field(50034; "Geen Tax Charges A/c No."; Code[20])
        {
            Description = 'D-MSPL-0048-200057-SHAPAR-01JUN2020';
            TableRelation = "G/L Account";
        }
        field(50035; "Toll Charges A/c No."; Code[20])
        {
            Description = 'D-MSPL-0048-200057-SHAPAR-01JUN2020';
            TableRelation = "G/L Account";
        }
        field(50036; "ATH Payment Template"; Code[10])
        {
            Description = 'D-MSPL-0048_200060_NEHNAN_06June2020';
            TableRelation = "Gen. Journal Template".Name;
        }
        field(50037; "ATH  Payment Batch"; Code[10])
        {
            Description = 'D-MSPL-0048_200060_NEHNAN_06June2020';
            TableRelation = "Gen. Journal Batch".Name where("Journal Template Name" = field("ATH Payment Template"));
        }
        field(50038; "Requisition Nos."; Code[10])
        {
            Description = 'MDPL_REQUIST';
            TableRelation = "No. Series";
        }
        field(50000; "Salvage Value"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        // Add changes to keys here
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
}