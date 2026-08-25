tableextension 50003 PurInvHeader extends "Purch. Inv. Header"
{
    fields
    {
        // Add changes to table fields here
        field(50012; Type; Text[100])
        {
        }
        field(50050; "Bill Submitted By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50051; "Bill Receiving Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50052; "Bill Received By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50053; "Paid Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50046; "Bill Submission Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50054; "Invoice Posting Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50055; "PR Customer No."; Code[20])
        {
            Editable = false;
        }
        field(50056; IBT; Boolean)
        {
        }
        field(50057; IsIBTPosted; Boolean)
        {
        }
        field(50058; "Loc Rec"; Code[20]) { }
        field(50059; "Payment Status"; Text[100]) { }
        field(50025; "Requisition No."; Code[20])
        {
            Editable = false;
        }
        field(50060; "Doc Type"; Code[30]) { }
        field(50115; "Created By Uploader"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(60000; "Driver Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('DRIVER'),
                                                          Blocked = CONST(false));
        }
        field(60001; "Manual Driver Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('MANUAL DRIVER'),
                                                          Blocked = CONST(false));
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