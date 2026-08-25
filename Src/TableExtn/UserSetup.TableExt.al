tableextension 50201 "User Setup TabExt" extends "User Setup"
{
    fields
    {
        // Add changes to table fields here
        field(50061; "Req Budget Approval Admin"; Boolean)
        {
            Caption = 'Requisition Budget Approval Administrator';
            Description = 'MDPL_WORKFLOW';
        }
        field(50002; "Audit Auth"; Boolean) { }
        field(50003; "Delete master Allow"; Boolean) { }
        field(50004; "Edit Master Allow"; Boolean) { }
        field(50000; "Customer Address Deletion"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Allow Darwin Acess"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "Audit Changed"; Boolean) // AB 250226
        {
            DataClassification = ToBeClassified;
        }
        field(50006; "G/L Audit Reversal"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50007; "Vendor Posting Group Filter"; Text[250])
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