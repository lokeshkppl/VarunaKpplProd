table 50012 Stg_VIL_Mst_VendorMaster
{
    DataClassification = ToBeClassified;
    LookupPageId = Stg_VIL_Mst_VendorMaster;
    DrillDownPageId = Stg_VIL_Mst_VendorMaster;

    fields
    {
        field(1; "Vendor Id"; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Vendor Type Id"; Integer)
        {
            TableRelation = Stg_VIL_General_Master."Gen ID";
            trigger OnValidate()
            var
                Genmaster: Record "Stg_VIL_General_Master";
            begin
                Genmaster.Reset();
                Genmaster.SetRange("Gen ID", "Vendor Type Id");
                if not Genmaster.FindFirst() then
                    Error('Gen id %1 does not exist in Gen Master. Gen id cannot be inserted.', "Vendor Type Id");
            end;
        }
        field(3; "Vendor Code"; Code[20]) { }
        field(4; "Vendor Name"; Text[100]) { }
        field(5; "PAN No"; Code[20]) { }
        field(6; "Default Address 1"; Text[100]) { }
        field(7; "Default Address 2"; Text[100]) { }
        field(43; "Default Address 3"; Text[100]) { }
        field(8; IsActive; Boolean) { }
        field(9; "ISPanNo"; Boolean) { }
        field(10; "TDS Rate"; Decimal) { }
        field(11; "Last Entry Date"; DateTime) { }
        field(12; "Account No"; Text[30]) { }
        field(13; "Ifsc Code"; Text[20]) { }
        field(14; "Marchent Type"; Code[20]) { }
        field(15; "Marchent Code"; Code[20]) { }
        field(16; RIL_MID; Text[50]) { }
        field(17; "VIL_MID"; Text[50]) { }
        field(18; BIO_MID; Text[50]) { }
        field(19; NPL_MID; Text[50]) { }
        field(20; "Credit Nature"; Text[250]) { }
        field(21; "Credit Period"; Code[10]) { }
        field(22; "Mode Of Payment"; Code[10]) { }
        field(23; "Country Id"; Integer)
        {
            TableRelation = Stg_VIL_Mst_Country."Country Id";
            trigger OnValidate()
            var
                Stg_VIL_Mst_Country: Record "Stg_VIL_Mst_Country";
            begin
                Stg_VIL_Mst_Country.Reset();
                Stg_VIL_Mst_Country.SetRange("Country Id", Rec."Country Id");
                if not Stg_VIL_Mst_Country.FindFirst() then
                    Error('Country id %1 does not exist in Country Master. Country id cannot be inserted.', "Country Id");
            end;
        }
        field(24; "State Id"; Code[10])
        {
            TableRelation = Stg_VIL_Mst_State."State Code";
            trigger OnValidate()
            var
                Stg_VIL_Mst_State: Record "Stg_VIL_Mst_State";
            begin
                if "State Id" = '' then
                    Error('State shold not be Blank');

                Stg_VIL_Mst_State.Reset();
                Stg_VIL_Mst_State.SetRange("State Code", Rec."State Id");
                if not Stg_VIL_Mst_State.FindFirst() then
                    Error('State id %1 does not exist in State Master. State id cannot be inserted.', "State Id");
            end;
        }
        field(25; "Phone Number"; Text[30]) { }
        field(26; rcm_fcm; Text[5]) { }
        field(27; "Registrationtype"; Text[250])
        {

            // OptionMembers = " ",Registered,Composite,Unregistered,Import,Exempted,SEZ;
            trigger OnValidate()
            var
                AllowedValues: array[7] of Text[50];
                i: Integer;
                IsValid: Boolean;
            begin
                // Define allowed values in a loop
                AllowedValues[1] := ' ';
                AllowedValues[2] := 'Registered';
                AllowedValues[3] := 'Composite';
                AllowedValues[4] := 'Unregistered';
                AllowedValues[5] := 'Import';
                AllowedValues[6] := 'Exempted';
                AllowedValues[7] := 'SEZ';
                IsValid := false;

                for i := 1 to ArrayLen(AllowedValues) do begin
                    if RegistrationType = AllowedValues[i] then begin
                        IsValid := true;
                        break;
                    end;
                end;
                // Show error if invalid
                if not IsValid then
                    Error('Invalid Registration Type. Allowed values: " ", Registered, Composite, Unregistered, Import, Exempted, SEZ.');
                if Registrationtype = '' then
                    Error('Registrationtype can not be blank');

            end;

        }
        field(28; "VendorDiscount"; Decimal) { }
        field(29; "Bank Name"; Text[100]) { }
        field(30; "Beneficiary Name"; Text[100]) { }
        field(31; "Payment Term"; Code[10]) { }
        field(32; Latitude; Text[20]) { }
        field(33; Longitude; Text[20]) { }
        field(34; "Gstin"; Code[20])
        {
            trigger OnValidate()
            var
                StateCodeRegNo: Code[2]; // Stores the first two characters of the state code registration number
                PANNumber: Code[10]; // Stores the PAN number
                State_rec: Record State;
            begin
                State_rec.Reset();
                State_rec.SetRange(Code, Rec."State Id");
                if State_rec.FindFirst() then
                    StateCodeRegNo := CopyStr(State_rec."State Code (GST Reg. No.)", 1, 2);

                // Extract first 2 characters from GSTIN for comparison
                if CopyStr("GSTIN", 1, 2) <> StateCodeRegNo then
                    Error('The first two digits of GSTIN must match the State Code Registration No (%1).', StateCodeRegNo);

                PANNumber := CopyStr("GSTIN", 3, 10);
                if PANNumber <> "PAN No" then
                    Error('The 3rd to 12th characters of GSTIN must match the PAN No (%1).', "PAN No");

                if Registrationtype IN ['Registered,Composite,Exempted, SEZ'] then begin
                    if "Gstin" = '' then
                        Error('GSTIN should not be blank.');
                end;
                if "Gstin" <> '' then begin
                    if "PAN No" = '' then
                        Error('PAN No must have a value');
                end;

            end;
        }
        field(35; regMSMED; Boolean) { }
        field(36; "Assesse Code"; Code[10]) { }
        field(37; "TDS Section"; Code[20]) { }
        field(38; VENDORBRCD; Text[500]) { }
        field(39; "Updated By"; Code[50])
        {
            TableRelation = Stg_VIL_Mst_Users."User Id";
            trigger OnValidate()
            var
                Stg_VIL_Mst_Users: Record "Stg_VIL_Mst_Users";
            begin
                //  if not CityMasterRec.Get("City ID") then
                Stg_VIL_Mst_Users.Reset();
                Stg_VIL_Mst_Users.SetRange("User Id", "Updated By");
                if not Stg_VIL_Mst_Users.FindFirst() then
                    Error('User id %1 does not exist in User Master. user id cannot be inserted.', "Updated By");
            end;

        }
        field(40; "Updated On"; DateTime) { }
        field(41; Processed; Boolean) { }
        field(42; Error; Boolean)
        {
        }
        field(444; "Error Message"; Text[1024])
        {
        }
        field(45; "Vendor Created"; Boolean) { }
        field(46; "Vendor No."; Code[20]) { }
        field(47; "Emist_vendCode"; Code[20]) { }
        field(48; City; Code[10])
        {
            TableRelation = "Sub City".SubCityID;
        }
        field(49; "PAN Status"; Text[30])
        {
            //  OptionMembers = " ",PANAPPLIED,PANNOTAVAILABLE,PANINVALID;
            trigger OnValidate()
            var
                AllowedValues: array[4] of Text[50];
                i: Integer;
            begin
                // Define allowed values in a loop
                AllowedValues[1] := ' ';
                AllowedValues[2] := 'PANAPPLIED';
                AllowedValues[3] := 'PANNOTAVAILABLE';
                AllowedValues[4] := 'PANINVALID';

                if "PAN No" = '' then begin
                    if "PAN Status" = '' then
                        Error('PAN Status cannot be blank when PAN No is blank.');
                end;
            end;

        }
        field(50; "IsPanLinkedAdhar"; Boolean)
        {

        }
        field(51; msme_wef; Date) { }
        field(52; Department ; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(53; VendorPostingGroup  ; Text[50])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Vendor Id")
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
        vendor: Record Vendor;

    trigger OnInsert()
    var
        VendorMaster: Record "Stg_VIL_Mst_VendorMaster";
    begin
        if Rec."Vendor No." <> '' then begin
            VendorMaster.Reset();
            VendorMaster.SetRange("Vendor No.", Rec."Vendor No.");
            if VendorMaster.FindFirst() then
                Error('Vendor No. %1 already exists. Duplicate entries are not allowed.', Rec."Vendor No.");
        end;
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