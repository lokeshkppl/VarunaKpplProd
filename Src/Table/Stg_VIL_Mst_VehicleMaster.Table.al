table 50007 Stg_VIL_Mst_VehicleMaster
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
            // TableRelation = "Dimension Value".Code where("Dimension Code" = const('VEHICLE'),
            // Blocked = const(false));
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
        field(13; Processed; Boolean) { }
        field(15; Error; Boolean)
        {
        }
        field(16; "Error Message"; Text[1024])
        {
        }
        field(17; "Dim Created"; Boolean) { }
        field(18; "Dim No."; Code[20]) { }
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