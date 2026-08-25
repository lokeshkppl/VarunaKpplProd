tableextension 50008 PostCodeExt extends "Post Code"
{
    fields
    {
        // Add changes to table fields here
        field(50000; "SubCityID"; Code[10])
        {
            DataClassification = ToBeClassified;

        }
        field(50001; StateId; Code[20])
        {
            //TableRelation = Stg_VIL_Mst_State.StateId;
            // ValidateTableRelation = false;
            trigger OnValidate()
            var
                Stg_VIL_Mst_State: Record Stg_VIL_Mst_State;
            begin
                //Stg_VIL_Mst_State.SetRange("State Code", Rec.StateId);
                // if not Stg_VIL_Mst_State.FindFirst() then
                //  Error('State Id %1 does not exits', Rec.StateId);
            end;
        }
        field(50002; "State Name"; Text[100]) { }
        field(50003; "City ID"; Code[20]) { }
        field(50004; Branch; Integer)
        { }
        field(50005; "Cluster ID"; Integer)
        { }
        field(50006; "Fleet City ID"; Code[10]) { }
        field(50007; "Sub Cluster Id"; Integer)
        { }
        field(50008; Region; Integer)
        { }

        field(50009; Pinid; Integer)
        {
            DataClassification = ToBeClassified;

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