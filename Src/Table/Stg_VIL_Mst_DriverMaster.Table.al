table 50005 Stg_VIL_Mst_DriverMaster
{
    DataClassification = ToBeClassified;

    fields
    {

        field(1; "Driver Id"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(29; "Driver Type_Id"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Driver Name"; Text[100])
        {
            // TableRelation = "Dimension Value".Code where("Dimension Code" = const('DRIVER'),
            //  Blocked = const(false));
        }
        field(3; "Driver Location"; Code[20])
        {

        }
        field(4; "License_No"; Text[100]) { }
        field(5; Telno; Text[100]) { }
        field(6; "Mobile No"; Text[30]) { }
        field(7; P_Address; Text[250]) { }
        field(8; P_City; Text[30]) { }
        field(9; P_Pincode; Code[15]) { }
        field(10; C_Address; Text[250]) { }
        field(11; C_City; Text[30]) { }
        field(12; C_Pincode; Code[15]) { }
        //field(13; Driver_Photo; Blob) { }
        field(14; Driver_Status; Text[50]) { }
        field(15; Manual_Driver_Code; Code[10]) { }
        field(16; "Payment Mode"; Code[10]) { }
        field(17; Happay_Name; Text[200]) { }
        field(18; Happay_UserId; Text[200]) { }
        field(19; Happay_WalletId; Text[200]) { }
        field(20; ZROCardNumber; Code[20]) { }
        field(21; ZROPhoneNumber; Text[30]) { }
        field(22; ACTIVEFLAG; Boolean)
        {

        }
        field(23; "EntryBy"; Code[50]) { }
        field(24; "EntryDate"; DateTime) { }
        field(25; "Updated By"; Code[50]) { }
        field(26; "Updated On"; DateTime) { }
        field(27; Updated; Boolean) { }
        field(28; Processed; Boolean) { }
        field(30; Error; Boolean)
        {
        }
        field(31; "Error Message"; Text[1024])
        {
        }
        field(32; "Driver Created"; Boolean) { }
        field(33; "Driver No"; Code[20]) { }

    }

    keys
    {
        key(Key1; "Driver Id")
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