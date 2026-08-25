tableextension 50202 "G/L Budget Entry TabExt" extends "G/L Budget Entry"
{
    fields
    {
        // Add changes to table fields here
        modify("Global Dimension 1 Code")
        {
            trigger OnAfterValidate()
            begin
                "Created By" := UserId;
            end;
        }
        field(50000; Status; Option)
        {
            Description = 'KPPL_WORKFLOW';
            OptionCaption = 'Open,Pending Approval,Released';
            OptionMembers = Open,"Pending Approval",Released;
        }
        field(50001; "Purchase Group"; Code[20])
        {
            Description = 'MDPL_WORKFLOW';
            //  TableRelation = "Purchase Group";
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3),
                                                          Blocked = const(false));
        }
        field(50002; "Budget Approver ID"; Code[50])
        {
            Description = 'MDPL_WORKFLOW';
        }
        field(50003; "Version No."; Integer)
        {
            CalcFormula = count("GL-Item Budget Entry Archive" where("Entry No." = field("Entry No."),
                                                                      "Archive Type" = const("GL Budget")));
            Description = '18-03-2023';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50004; "Created By"; Text[100]) { }
        field(50005; "Rem Amount"; Decimal)
        {
            // FieldClass = FlowField;

        }
        field(50006; "Ut Amount"; Decimal) { }
        field(50007; "Non Budget"; Boolean) { }
        field(50008; "Over Budget"; Boolean) { }
        // field(50007; "Approval Comment"; Text[250])
        // {
        //     FieldClass = FlowField;
        //     CalcFormula = Lookup("Approval Comment Line"."Comment" WHERE("Record ID to Approve"=field(RecordId)));
        // }
        field(50009; "Req Doc No."; Code[20])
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
    trigger OnBeforeModify()
    begin
        // TestField(Status, Status::Open); //MDPL
    end;

    procedure GetApprovalComment(): Text[250]
    var
        ApprovalCommentLine: Record "Approval Comment Line";
        PurReq: Record "Purchase Requisition Header";
        PurReqLine: Record "Purchase Requisition Line";
    begin
        Clear(ApprovalCommentLine);
        ApprovalCommentLine.Reset();
        ApprovalCommentLine.SetRange("Record ID to Approve", Rec.RecordId);
        //ApprovalCommentLine.SetRange("User ID", Rec."Approver ID");
        ApprovalCommentLine.SetRange("Table ID", 96);
        if ApprovalCommentLine.FindLast() then
            exit(ApprovalCommentLine."Comment")
        else // AB 200226
            exit('No Approval Comment');
        // if Rec."Non Budget" = true then begin
        //     PurReqLine.Reset;
        //     PurReqLine.SetRange("No.", Rec."G/L Account No.");
        //     PurReqLine.SetRange("Shortcut Dimension 1 Code", Rec."Global Dimension 1 Code");
        //     PurReqLine.SetRange("Shortcut Dimension 2 Code", Rec."Global Dimension 2 Code");
        //     PurReqLine.SetRange(Status, PurReqLine.Status::Released);
        //     PurReqLine.SetRange(Reimbursable, PurReqLine.Reimbursable::No);
        //     if PurReqLine.FindFirst() then begin

        //         if PurReq.Get(PurReqLine."Document No.") and
        //         (PurReq."Shortcut Dimension 3 Code" = Rec."Budget Dimension 1 Code") then Begin
        //             Rec."Budget Approver ID" := PurReq."Approval ID";
        //             // Rec."Ut Amount" += lOtherReqLine.Amount;
        //         end;
        //     end;
        // end;
    end;

    var
        myInt: Integer;

    trigger OnInsert()
    begin
        Rec."Created By" := UserId;
    end;
}