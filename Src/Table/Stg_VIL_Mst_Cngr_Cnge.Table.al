table 50010 Stg_VIL_Mst_Cngr_Cnge
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "ConsiConseId"; Code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(2; Name; Text[200]) { }
        field(3; "Address Id"; Code[5])
        {
            TableRelation = Stg_CustomerAddressMaster."Address Id";
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                Stg_CustAddressMaster: Record Stg_CustomerAddressMaster;
            begin
                if not Stg_CustAddressMaster.Get(Rec."Address Id") then
                    Error('Address ID %1 does not exist', Rec."Address Id");
            end;
        }
        field(4; "isActive"; Boolean) { }
        field(5; "Updated By"; Code[50])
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
        field(6; "Updated On"; DateTime) { }
        field(7; CreatedBy; Code[50])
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
        field(8; CreatedOn; DateTime) { }
        field(9; Processed; Boolean) { }
        field(25; Error; Boolean)
        {
        }
        field(26; "Error Message"; Text[1024])
        {
        }
        field(27; "Cngr Created"; Boolean) { }
        field(28; "Cngr No."; Code[20]) { }
    }

    keys
    {
        key(Key1; ConsiConseId)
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