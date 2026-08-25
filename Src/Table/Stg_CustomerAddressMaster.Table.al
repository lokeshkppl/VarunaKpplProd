table 50011 Stg_CustomerAddressMaster
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Address Id"; Code[10])
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Cust Id"; Integer)
        {
            // TableRelation = Stg_VIL_Mst_SubCity.SubCityID;
            // ValidateTableRelation = false;
            // trigger OnValidate()
            // var
            //     Stg_VIL_Mst_SubCity: Record Stg_VIL_Mst_SubCity;
            // begin
            //     Stg_VIL_Mst_SubCity.SetRange(SubCityID, Rec."City Id");
            //     if not Stg_VIL_Mst_SubCity.FindFirst() then
            //         Error('City ID %1 does not exist', Rec."City Id");
            // end;
        }
        field(3; "Address_line1"; Text[100]) { }
        field(4; "Address_line2"; Text[50]) { }
        field(5; "Address_line3"; Text[250]) { }
        field(6; "City Id"; Code[10])
        {
            TableRelation = Stg_VIL_Mst_SubCity."SubCityID";
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                Stg_Mst_City: Record 50002;
            begin
                Stg_Mst_City.Reset();
                Stg_Mst_City.SetRange("SubCityID", Rec."City Id");
                if not Stg_Mst_City.FindFirst() then
                    Error('City ID %1 does not exist', Rec."City Id");
            end;
        }
        field(7; "Pin Code"; Code[10]) { }
        field(8; "State Id"; Code[50])
        {
            TableRelation = Stg_VIL_Mst_State."State Code";
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                Stg_Mst_State: Record Stg_VIL_Mst_State;
            begin
                Stg_Mst_State.SetRange("State Code", Rec."State Id");
                if not Stg_Mst_State.FindFirst() then
                    Error('State ID %1 does not exist', Rec."State Id");
            end;
        }
        field(9; "Country Id"; Integer)
        {
            TableRelation = Stg_VIL_Mst_Country."Country Id";
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                Stg_Mst_Country: Record Stg_VIL_Mst_Country;
            begin
                Stg_Mst_Country.SetRange("Country Id", Rec."Country Id");
                if not Stg_Mst_Country.FindFirst() then
                    Error('Country ID %1 does not exist', Rec."Country Id");
            end;
        }
        field(10; "Phone"; Text[30]) { }
        field(11; "Email"; Text[80]) { }
        field(12; "IsBillingAddress"; Boolean) { }
        field(13; "Gstin"; Code[20]) { }
        field(14; "Registered On"; Date) { }
        field(15; "Gst Exempt"; Text[50]) { }
        field(16; "ActiveFlag"; Boolean) { }
        field(17; "Updated By"; Code[50])
        {
            TableRelation = "User Master"."User Id";
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                UserMaster: Record "User Master";
            begin
                if not UserMaster.Get(rec."Updated By") then
                    Error('User Id %1 does not exits', Rec."Updated By");
            end;
        }
        field(18; "Updated On"; DateTime) { }
        field(19; CreatedBy; Code[50])
        {
            TableRelation = "User Master"."User Id";
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                UserMaster: Record "User Master";
            begin
                if not UserMaster.Get(rec.CreatedBy) then
                    Error('User Id %1 does not exits', Rec.CreatedBy);
            end;
        }
        field(20; CreatedOn; DateTime) { }
        field(21; Processed; Boolean) { }
        field(25; Error; Boolean)
        {
        }
        field(26; "Error Message"; Text[1024])
        {
        }
        field(27; "Address Created"; Boolean) { }
        field(28; "Address No."; Code[20]) { }
        field(29; "TAN No."; Code[20]) { }
    }

    keys
    {
        key(Key1; "Address Id")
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
        shipad: Record "Ship-to Address";

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    var
        UserMaster: Record "User Setup";
    begin
         UserMaster.Get(UserId);
         if not UserMaster."Customer Address Deletion" then
            Error('You dont have rights to delete the record')
    end;

    trigger OnRename()
    begin

    end;

}