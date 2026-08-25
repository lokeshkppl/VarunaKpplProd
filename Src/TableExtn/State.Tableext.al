tableextension 50007 StateExt extends State
{
    fields
    {
        // Add changes to table fields here
        field(50000; "StateId"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Country Id"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "ActiveFlag"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "Updated By"; Code[30])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                UserMaster: Record Stg_VIL_Mst_Users;
            begin
                if not UserMaster.Get(rec.CreatedBy) then
                    Error('User Id %1 does not exits', Rec.CreatedBy);
            end;
        }
        field(50004; "Updated On"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "CreatedBy"; Code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "User Master"."User Id";
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                UserMaster: Record Stg_VIL_Mst_Users;
            begin
                if not UserMaster.Get(rec.CreatedBy) then
                    Error('User Id %1 does not exits', Rec.CreatedBy);
            end;
        }
        field(50006; CreatedOn; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(50007; "Gstin"; Code[20])
        {
            // TableRelation = "GST Registration Nos.".Code;
        }
        field(50100; HideValidationFlag; Boolean)
        {
            Caption = 'Hide Validation Flag';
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
    procedure GetHideValidationFlag(): Boolean
    begin
        exit(HideValidationFlag);
    end;

    var
        myInt: Integer;
}