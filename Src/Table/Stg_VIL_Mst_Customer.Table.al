table 50003 "Stg_VIL_Mst_Customer"
{
    DataClassification = ToBeClassified;
    DrillDownPageId = Stg_VIL_Mst_Customer;
    LookupPageId = Stg_VIL_Mst_Customer;
    fields
    {
        field(1; "Customer ID"; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Customer Group ID"; Integer) { }
        field(3; "Customer No."; Code[20]) { }
        field(4; "Customer Name"; Text[100]) { }
        field(5; "Customer Category"; Code[25]) { }
        field(6; "Updated By"; Code[50]) { }
        field(7; "Updated Date And Time"; DateTime) { }
        field(8; "E-mail ID"; Text[500]) { }
        field(9; CustActive; Boolean) { }
        field(10; Address; Text[100]) { }
        field(11; "Address 1"; Text[100]) { }
        field(12; "Address 2"; Text[50]) { }
        field(13; City; Text[30])
        {
            trigger OnValidate()
            begin
                if City = '' then
                    Error('City must have a value');
            end;
        }
        field(14; "Post Code"; Code[20]) { }
        field(15; "PAN No."; Code[20])
        {
            trigger OnValidate()
            begin

            end;
        }
        field(16; Industry; Integer) { }
        field(17; "Entred By"; Code[50]) { }
        field(18; "Entred Date And Time"; DateTime) { }
        field(19; "Customer Type"; Integer)
        {
            trigger OnValidate()
            var
                Rec_GenMaster: Record "General Master";
                CustomerType: Text[50];
            begin
                if "Customer Type" = 0 then
                    Error('Customer type Should not blank');

                Rec_GenMaster.Reset();
                Rec_GenMaster.SetRange("Gen ID", Rec."Customer Type");
                if Rec_GenMaster.FindFirst() then begin
                    if not (Rec."Customer Type" IN [11971, 13588, 525, 524, 14617]) then
                        Error('You cannot proceed without a valid Customer Type: %1', Rec."Customer Type");
                end;

                if "Customer Type" IN [11971, 13588, 525] then begin
                    if "GSTN No." = '' then
                        Error('GSTIN should not be blank: %1', Rec."Customer Type");
                end;

            end;
        }
        field(20; "Customer Category Type"; Integer) { }
        field(21; "Inactive Reason"; Text[250]) { }
        field(22; "Is Main Customer"; Boolean) { }
        field(23; "Customer Black List"; Boolean) { }
        field(24; "Customer Black List Reason"; Text[250]) { }
        field(25; "GSTN No."; Code[20])
        {
            trigger OnValidate()
            var
                StateCodeRegNo: Code[2]; // Stores the first two characters of the state code registration number
                PANNumber: Code[10]; // Stores the PAN number
                State_rec: Record State;
            begin
                if Rec."Customer Type" <> 14617 then begin
                    State_rec.Reset();
                    State_rec.SetRange(Code, Rec.StateId);
                    if State_rec.FindFirst() then
                        StateCodeRegNo := CopyStr(State_rec."State Code (GST Reg. No.)", 1, 2);

                    // Extract first 2 characters from GSTIN for comparison
                    if CopyStr("GSTN No.", 1, 2) <> StateCodeRegNo then
                        Error('The first two digits of GSTIN must match the State Code Registration No (%1).', StateCodeRegNo);


                    if StrLen("GSTN No.") >= 12 then begin
                        PANNumber := CopyStr("GSTN No.", 3, 10);
                        if PANNumber <> "PAN No." then
                            Error('The 3rd to 12th characters of GSTIN must match the PAN No (%1).', "PAN No.");
                    end else
                        Error('Invalid GSTIN. It must be at least 12 characters long.');
                end;
            end;
        }
        field(26; "T.A.N No."; Code[10]) { }
        field(27; "T.I.N No."; Code[11]) { }
        field(28; Updated; Boolean) { }
        field(29; "Created By"; Code[50]) { }
        field(30; "Created Date And Time"; DateTime) { }
        field(31; Processed; Boolean) { }
        field(32; "KAM"; Text[50]) { }
        field(33; "Head KAM"; Text[50]) { }
        field(34; "Super KAM"; Text[50]) { }
        field(35; StateId; Code[20])
        {
            TableRelation = Stg_VIL_Mst_State.StateId;
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                Stg_VIL_Mst_State: Record Stg_VIL_Mst_State;
            begin
                if Rec."Customer Type" <> 14617 then begin
                    if StateId = '' then
                        Error('State must have a value');
                    Stg_VIL_Mst_State.SetRange("State Code", Rec.StateId);
                    if not Stg_VIL_Mst_State.FindFirst() then
                        Error('State Id %1 does not exits', Rec.StateId);
                end;
            end;
        }
        field(36; "TBB"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(37; "To-Pay"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(38; "Paid"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(39; "FOC"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(45; "Scrap"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(44; "Mobile No."; Text[30]) { }
        field(49; "PAN Status"; Text[30])
        {
            //  OptionMembers = " ",PANAPPLIED,PANNOTAVAILABLE,PANINVALID;
            trigger OnValidate()
            var
                AllowedValues: array[4] of Text[50];
                i: Integer;
            begin
                // Define allowed values in a loop
                if Rec."Customer Type" <> 14617 then begin
                    AllowedValues[1] := ' ';
                    AllowedValues[2] := 'PANAPPLIED';
                    AllowedValues[3] := 'PANNOTAVAILABLE';
                    AllowedValues[4] := 'PANINVALID';

                    if "PAN No." = '' then begin
                        if "PAN Status" = '' then
                            Error('PAN Status cannot be blank when PAN No is blank.');
                    end;
                end;
            end;
        }
        field(40; Error; Boolean)
        {
        }
        field(41; "Error Message"; Text[1024])
        {
        }
        field(42; "Cust. Created"; Boolean) { }
        field(43; "Cust. No."; Code[20]) { }
        field(50; paymentterm; Integer) { }

    }

    keys
    {
        key(Key1; "Customer ID", "Customer No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}