Table 50051 "Approval Workflow Setup"
{
    DrillDownPageID = "Approval Workflow Setups";
    LookupPageID = "Approval Workflow Setups";

    fields
    {
        field(1; Type; Option)
        {
            OptionCaption = 'Requisition,Purchase Budget,G/L Budget';
            OptionMembers = Requisition,"Purchase Budget","G/L Budget";
        }
        field(2; "Purchase Group"; Code[20])
        {
            TableRelation = "Purchase Group";
        }
        field(3; "User ID"; Code[50])
        {
            TableRelation = "User Setup";
        }
    }

    keys
    {
        key(Key1; Type, "Purchase Group", "User ID")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "User ID", Type, "Purchase Group")
        {
        }
    }
}

