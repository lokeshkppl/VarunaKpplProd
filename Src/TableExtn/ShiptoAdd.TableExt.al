tableextension 50108 "ShipToAdd TableExt" extends "Ship-to Address"
{
    fields
    {
        field(50000; "Registered On"; Date) { }
        field(50002; Active; Boolean)
        {
        }
        field(50001; "Address_line3"; Text[250]) { }
        field(50003; "IsBillingAddress"; Boolean) { }
        field(50004; "Gst Exempt"; Text[50]) { }
        field(50005; "ActiveFlag"; Boolean) { }
        field(50006; "Updated By"; Code[50])
        {
            TableRelation = "User Master"."User Id";
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                UserMaster: Record "User Master";
            begin  // AB_KPPL  150925

               // if not UserMaster.Get(rec."Updated By") then
                //    Error('User Id %1 does not exits', Rec."Updated By");
            end;
        }
        field(50007; "Updated On"; DateTime) { }
        field(50008; CreatedBy; Code[50])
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
        field(50009; CreatedOn; DateTime) { }
        field(50010; "City Id"; Code[10]) { }
        field(50011; "Cust Id"; Integer) { }
        field(50012; "Country Id"; Integer)
        {
            trigger OnValidate()
            var
                Countyregion: Record "Country/Region";
            begin
                Countyregion.Reset();
                Countyregion.SetRange("Country Id", "Country Id");
                if Countyregion.FindFirst() then
                    Validate("Country/Region Code", Countyregion.Code);
            end;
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