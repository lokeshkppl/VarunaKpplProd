table 50225 "Driver Master"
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
        field(2; "Driver Name"; Text[100]) { }
        field(3; "Driver Location"; Code[20]) { }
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