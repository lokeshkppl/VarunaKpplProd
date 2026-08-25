tableextension 50006 GLEntryEXT extends 17
{
    fields
    {
        // Add changes to table fields here
        field(50001; "vendor Bank Account No"; Text[30]) { }
        field(50002; "Vendor Ifsc Code"; Text[20]) { }
        field(50003; Audited; Boolean)
        {
            trigger OnValidate()
            var
                user_setup: Record "User Setup";
            begin
                if xRec.Audited and not Rec.Audited then begin // AB 250226
                    if user_setup.Get(UserId) and not user_setup."Audit Changed" then
                        Error('Audit already done contact your administrator');
                end;
                if Rec.Audited = true then
                    Validate("Audit Status", "Audit Status"::Audited);
                if user_setup.Get(UserId) then
                    "Audited By" := user_setup."User ID";
                "Audit Date" := Today;

            end;
        }
        field(50004; "Audit Status"; Option)
        {
            OptionMembers = " ","Audited";
        }
        field(50005; "Audited By"; Text[100]) { }
        field(50006; "Audit Date"; Date) { }
        field(50009; IsGen; Boolean) { }
        field(50010; "Loc From"; Code[20])
        {
            //FieldClass = FlowField;
            //CalcFormula = lookup("Staging_E-mist_Trans_Header"."Location Code" where("Document No." = field("Document No.")));
        }
        field(50011; "Loc To"; Code[20])
        {
            // FieldClass = FlowField;
            /// CalcFormula = lookup("Staging_E-mist_Trans_Header"."Location Code (Recepient)" where("Document No." = field("Document No.")));
        }
        field(50059; "Doc Type"; Code[20]) { }
        field(50060; "Vehicle No."; Code[20]) { }
        field(50061; IBT; Boolean) { }
        field(50063; "Emp Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('EMPLOYEE'),
                                                          Blocked = CONST(false));

        }
        field(50064; "SECURITY-CUSTOMER"; Code[20])
        {
            TableRelation = "Dimension Value".code where("Dimension Code" = const('SECURITY-CUSTOMER'), Blocked = const(false));

        }
        field(50065; "SECURITY-RENT"; Code[20])
        {
            TableRelation = "Dimension Value".code where("Dimension Code" = const('SECURITY-RENT'), Blocked = const(false));

        }
        field(50066; "SECURITY-TELEPHONE"; Code[20])
        {
            TableRelation = "Dimension Value".code where("Dimension Code" = const('SECURITY-TELEPHONE'), Blocked = const(false));

        }
        field(50067; "SECURITY-OTHERS"; Code[20])
        {
            TableRelation = "Dimension Value".code where("Dimension Code" = const('SECURITY-OTHERS'), Blocked = const(false));

        }
        field(50068; "SECURITY-COURT"; Code[20])
        {
            TableRelation = "Dimension Value".code where("Dimension Code" = const('SECURITY-COURT'), Blocked = const(false));

        }
        field(50069; "PREPAID"; Code[20])
        {
            TableRelation = "Dimension Value".code where("Dimension Code" = const('PREPAID'), Blocked = const(false));

        }
        field(50070; "WIP"; Code[20])
        {
            TableRelation = "Dimension Value".code where("Dimension Code" = const('WIP'), Blocked = const(false));

        }
        field(50071; "FIN-YEAR"; Code[20])
        {
            TableRelation = "Dimension Value".code where("Dimension Code" = const('FIN-YEAR'), Blocked = const(false));

        }
        field(50072; "FD"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('FD'),
                                                          Blocked = CONST(false));
        }
        field(50073; "Audit Remark"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50074; "Receiving Date"; Date)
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