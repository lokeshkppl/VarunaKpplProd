tableextension 70003 "Gen.Journal Line TableExt" extends "Gen. Journal Line"
{
    fields
    {
        // Add changes to table fields here
        modify("StgCheque NO.")
        {
            trigger OnAfterValidate()
            begin
                "UTR No." := "StgCheque NO.";
            end;
        }
        field(70001; "UTR No."; Text[50])
        {

            DataClassification = ToBeClassified;
            // Editable = false;
            trigger OnValidate()
            begin
                "StgCheque NO." := "UTR No.";
            end;
            // Editable = true;
        }
        field(70002; "Payment Released"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70003; Requested; Boolean) { }
        field(70004; Select; Boolean) { }
        field(70006; "PushCreate"; Boolean) { }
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