tableextension 50203 "Item Budget Entry TableExt" extends "Item Budget Entry"
{
    fields
    {
        // Add changes to table fields here
        field(50000; Status; Option)
        {
            DataClassification = ToBeClassified;
            Description = 'MDPL_WORKFLOW';
            OptionCaption = 'Open,Pending Approval,Released';
            OptionMembers = Open,"Pending Approval",Released;
        }
        field(50001; "Purchase Group"; Code[20])
        {
            Description = 'MDPL_WORKFLOW';
            TableRelation = "Purchase Group";
        }
        field(50002; "Budget Approver ID"; Code[50])
        {
            Description = 'MDPL_WORKFLOW';
            TableRelation = "Approval Workflow Setup"."User ID" where(Type = const("Purchase Budget"),
                                                                       "Purchase Group" = field("Purchase Group"));
        }
        field(50003; "Version No."; Integer)
        {
            CalcFormula = count("GL-Item Budget Entry Archive" where("Entry No." = field("Entry No."),
                                                                      "Archive Type" = const("Item Budget")));
            Description = '18-03-2023';
            Editable = false;
            FieldClass = FlowField;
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
    trigger OnBeforeModify()
    begin
        TestField(Status, Status::Open); //MDPL
    end;

    var
        myInt: Integer;
}