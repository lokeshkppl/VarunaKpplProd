tableextension 50104 "Customer TableExt" extends Customer
{
    fields
    {

        field(50001; "Customer Group ID"; Integer)
        {
            // trigger OnValidate()
            // var
            //     Stg_VIL_Mst_Customer: Record Stg_VIL_Mst_Customer;
            //     Stg_VIL_Mst_GenMaster: Record Stg_VIL_General_Master;
            // begin
            //     if Stg_VIL_Mst_Customer.Get(Rec."Customer ID", Rec."No.") and Stg_VIL_Mst_GenMaster.Get(Stg_VIL_Mst_Customer."Customer Group ID") then
            //         if Rec."Customer Group ID" <> Format(Stg_VIL_Mst_GenMaster."Gen ID") then
            //             Error('Customer Group ID does not exits')
            //         else
            //             Rec."Customer Group ID" := Format(Stg_VIL_Mst_GenMaster."Gen ID")
            //     else
            //         Error('Customer Group ID does not exits')
            //end;
        }
        field(50002; "Customer Category"; Code[25])
        {
            // TableRelation = Stg_VIL_Mst_Customer."Customer Category" where("Customer ID" = field("Customer ID"), "Customer No." = field("No."));
            // trigger OnValidate()
            // var
            //     Stg_VIL_Mst_Customer: Record Stg_VIL_Mst_Customer;
            //     Stg_VIL_Mst_GenMaster: Record Stg_VIL_General_Master;
            //     GetCustID: Integer;
            // begin
            //     if Rec."Customer Category" <> '' then begin
            //         if Stg_VIL_Mst_Customer.Get(Rec."Customer ID", Rec."No.") then begin
            //             if Stg_VIL_Mst_Customer."Customer Category" <> '' then
            //                 Evaluate(GetCustID, Stg_VIL_Mst_Customer."Customer Category");
            //             if Stg_VIL_Mst_GenMaster.Get(GetCustID) then
            //                 if (Rec."Customer Group ID" <> Format(Stg_VIL_Mst_GenMaster."Gen ID")) then
            //                     Error('Customer Category ID does not exits')
            //                 else
            //                     Rec."Customer Group ID" := Format(Stg_VIL_Mst_GenMaster."Gen ID")
            //             else
            //                 Error('Customer Category ID does not exits')
            //         end
            //         else
            //             Error('Customer ID does not exits Customer No %1', Rec."No.");
            //     end;
            // end;

        }
        field(50003; "Employee Id"; Code[50])
        {
            TableRelation = Stg_VIL_Mst_Users."User Id";
            ValidateTableRelation = false;
        }
        field(50004; "Updated Date And Time"; DateTime)
        {
        }
        field(50005; Industry; Integer)
        {
            TableRelation = Stg_VIL_General_Master;
            // trigger OnValidate()
            // var
            //     Stg_VIL_Mst_Customer: Record Stg_VIL_Mst_Customer;
            //     Stg_VIL_Mst_GenMaster: Record Stg_VIL_General_Master;
            // begin
            //     if Stg_VIL_Mst_Customer.Get(Rec."Customer ID", Rec."No.") and Stg_VIL_Mst_GenMaster.Get(Stg_VIL_Mst_Customer.Industry) then
            //         if Rec."Customer Group ID" <> Format(Stg_VIL_Mst_GenMaster."Gen ID") then
            //             Error('Customer Group ID does not exits')
            //         else
            //             Rec."Customer Group ID" := Format(Stg_VIL_Mst_GenMaster."Gen ID")
            //     else
            //         Error('Customer Group ID does not exits')
            // end;
        }
        field(50006; "Customer Type"; Integer)
        {
            // trigger OnValidate()
            // var
            //     Stg_VIL_Mst_Customer: Record Stg_VIL_Mst_Customer;
            //     Stg_VIL_Mst_GenMaster: Record Stg_VIL_General_Master;
            // begin
            //     if Stg_VIL_Mst_Customer.Get(Rec."Customer ID", Rec."No.") and Stg_VIL_Mst_GenMaster.Get(Stg_VIL_Mst_Customer."Customer Type") then
            //         if Rec."Customer Group ID" <> Format(Stg_VIL_Mst_GenMaster."Gen ID") then
            //             Error('Customer Group ID does not exits')
            //         else
            //             Rec."Customer Group ID" := Format(Stg_VIL_Mst_GenMaster."Gen ID")
            //     else
            //         Error('Customer Group ID does not exits')
            // end;
        }
        field(50007; "Customer Category Type"; Integer)
        {
            // trigger OnValidate()
            // var
            //     Stg_VIL_Mst_Customer: Record Stg_VIL_Mst_Customer;
            //     Stg_VIL_Mst_GenMaster: Record Stg_VIL_General_Master;
            // begin
            //     if Stg_VIL_Mst_Customer.Get(Rec."Customer ID", Rec."No.") and Stg_VIL_Mst_GenMaster.Get(Stg_VIL_Mst_Customer."Customer Category Type") then
            //         if Rec."Customer Group ID" <> Format(Stg_VIL_Mst_GenMaster."Gen ID") then
            //             Error('Customer Group ID does not exits')
            //         else
            //             Rec."Customer Group ID" := Format(Stg_VIL_Mst_GenMaster."Gen ID")
            //     else
            //         Error('Customer Group ID does not exits')
            // end;
        }
        field(50008; "Inactive Reason"; Text[250])
        {
        }
        field(50009; "Is Main Customer"; Boolean) { }
        field(50010; "Customer Black List"; Boolean) { }
        field(50011; "Customer Black List Reason"; Text[250])
        {
        }
        field(50012; "E-mail ID"; Text[500]) { }
        field(50013; "T.A.N No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50014; "T.I.N No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50015; "TBB"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50016; "To-Pay"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50017; "Paid"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50018; "FOC"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50045; "Scrap"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50019; "KAM"; Text[50])
        {

        }
        field(50020; "Head KAM"; Text[50])
        {

        }
        field(50021; "Super KAM"; Text[50])
        {

        }
        field(50022; "Customer ID"; Integer)
        { TableRelation = Stg_VIL_Mst_Customer."Customer ID" where("Customer No." = field("No.")); }
        field(50023; "Address 3"; Text[250]) { }
        field(50024; CustActive; Boolean) { }
        field(50025; "City ID"; Code[20])
        {
            // TableRelation = Stg_VIL_Mst_SubCity."City ID";;
        }
        field(50026; "Entred By"; Code[50]) { }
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
        Cle: Record "Cust. Ledger Entry";
        DCLE: Record "Detailed Cust. Ledg. Entry";
}