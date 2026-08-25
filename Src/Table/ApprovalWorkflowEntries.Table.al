Table 50050 "Approval Workflow Entries"
{

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
        }
        field(2; Type; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Requisition,Purchase Budget,G/L Budget';
            OptionMembers = Requisition,"Purchase Budget","G/L Budget";
        }
        field(3; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(4; Description; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Document Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Assigned User ID"; Code[50])
        {
            TableRelation = "User Setup";
        }
        field(7; "Assigned Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(8; Status; Option)
        {
            OptionCaption = 'Open,Pending Approval,Released';
            OptionMembers = Open,"Pending Approval",Released;
        }
        field(9; "Approved By User ID"; Code[50])
        {
            TableRelation = "User Setup";
        }
        field(10; "Approved On"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Budget Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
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
    }
}

