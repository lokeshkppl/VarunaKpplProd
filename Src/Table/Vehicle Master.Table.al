table 50227 "Vehicle Master"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Vehicle_Id"; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(12; "Vehicle_TypeId"; Code[50])
        {
            DataClassification = ToBeClassified;

        }
        field(2; VEHNO; Code[20])
        {

        }
        field(3; "Vehicle Size"; Text[250]) { }
        field(4; "Vehicle Model"; Code[10]) { }
        field(5; "Veh_Manuf_Year"; Text[20]) { }
        field(6; "ConrtlbranchId"; Code[10]) { }
        field(7; "Veh_HUB"; Code[10]) { }
        field(8; ACTIVEFLAG; Boolean) { }
        field(9; "Updated By"; Code[50]) { }
        field(10; "Updated On"; DateTime) { }
        field(11; Vendor_Own; Text[30]) { }
    }

    keys
    {
        key(Key1; Vehicle_Id)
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