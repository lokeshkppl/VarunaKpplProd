tableextension 50010 InsurenceEXT extends Insurance
{
    fields
    {
        // Add changes to table fields here
        field(50000; "Vehicle No"; Code[20]) // AB
        {
            TableRelation = "Dimension Value".Code where("Dimension Code" = const('VEHICLE'),
                                                           Blocked = const(false));

            trigger OnValidate()
            var
                DefaultDimension: Record "Default Dimension";
                DimensionValue: Record "Dimension Value";
                Insurence: Record Insurance;
            begin
                Insurence.SetRange("Vehicle No", Rec."Vehicle No");
                Insurence.SetRange("Effective Date", Rec."Effective Date");
                Insurence.SetRange("Expiration Date", Rec."Expiration Date");
                Insurence.SetFilter("No.", '<>%1', Rec."No.");
                if Insurence.FindFirst() then
                    Error('An Insurance Card already exists for the same Vehicle No. with the same Effective and Expiry Dates.');
                DefaultDimension.Reset();
                DefaultDimension.SetRange("Table ID", 5628);
                DefaultDimension.SetRange("Dimension Code", 'VEHICLE');
                DefaultDimension.SetRange("No.", Rec."No.");
                if not DefaultDimension.FindFirst() then begin
                    DefaultDimension.Init();
                    if DimensionValue.Get('VEHICLE', Rec."Vehicle No") then; // Safe check
                    DefaultDimension."Dimension Code" := 'VEHICLE';
                    DefaultDimension."No." := Rec."No.";
                    DefaultDimension.Validate("Dimension Value Code", Rec."Vehicle No");
                    DefaultDimension."Table ID" := 5628;
                    DefaultDimension.Insert(true);
                end else begin
                    if DimensionValue.Get('VEHICLE', Rec."Vehicle No") then begin
                        DefaultDimension.Validate("Dimension Value Code", Rec."Vehicle No");
                        DefaultDimension.Modify(true);
                    end;

                end;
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
    trigger OnInsert()
    var
        InsuranceCardRec: Record Insurance;
    begin// AB_KPPL 180825
        // if "Insurance Type" = 'INSURANCE' then begin
        //     InsuranceCardRec.Reset();
        //     InsuranceCardRec.SetRange("Insurance Type", 'INSURANCE');
        //     InsuranceCardRec.SetRange("Vehicle No", "Vehicle No");
        //     InsuranceCardRec.SetRange("Effective Date", "Effective Date");
        //     InsuranceCardRec.SetRange("Expiration Date", "Expiration Date");
        //     if InsuranceCardRec.FindFirst() then
        //         Error('An Insurance Card already exists for the same Vehicle No. with the same Effective and Expiry Dates.');

        // end;
    end;

    var
        myInt: Integer;
}