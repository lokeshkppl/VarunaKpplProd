tableextension 50110 "Venodr TableExt" extends Vendor
{
    fields
    {

        field(50002; "Vendor Type Id"; Integer)
        {
            // TableRelation = Stg_VIL_Mst_VendorMaster."Vendor Type Id" where("Vendor Id" = field("Vendor ID"), "Vendor Code" = field("No."));
        }
        field(50003; IsActive; Boolean) { }
        field(50004; "ISPanNo"; Boolean) { }
        field(50005; "vendor Bank Account No"; Text[30]) { }
        field(50006; "Vendor Ifsc Code"; Text[20]) { }
        field(50007; "Bank Name"; Text[100]) { }
        field(50008; "Beneficiary Name"; Text[100]) { }
        field(50009; "MSME Registered"; Boolean) { }
        field(50010; "Marchent Type"; Code[20])
        {// TableRelation = Stg_VIL_Mst_VendorMaster."Marchent Type" where("Vendor Id" = field("Vendor ID"), "Vendor Code" = field("No.")); 
        }
        field(50011; "Marchent Code"; Code[20]) { }
        field(50012; "RIL_MID"; Text[50]) { }
        field(50013; "VIL_MID"; Text[50]) { }
        field(50014; "BIO_MID"; Text[50]) { }
        field(50015; "NPL_MID"; Text[50]) { }
        field(50016; "Credit Nature"; Text[50]) { }
        field(50017; "Credit Period"; Code[20]) { }
        field(50018; "Mode Of Payment"; Code[20]) { }
        field(50019; "Latitude"; Text[50]) { }
        field(50020; "Longitude"; Text[50]) { }
        field(50021; "regMSMED"; Text[50]) { }
        field(50022; "VENDORBRCD"; Text[500]) { }
        field(50023; "Updated By"; Code[50])
        {
            TableRelation = Stg_VIL_Mst_Users."User Id";
            trigger OnValidate()
            var
                Stg_VIL_Mst_Users: Record "Stg_VIL_Mst_Users";
            begin
                // //  if not CityMasterRec.Get("City ID") then
                // Stg_VIL_Mst_Users.Reset();
                // Stg_VIL_Mst_Users.SetRange("User Id", "Updated By");
                // if not Stg_VIL_Mst_Users.FindFirst() then
                //     Error('User id %1 does not exist in User Master. user id cannot be inserted.', "Updated By");
            end;
        }
        field(50001; "VendorDiscount"; Decimal) { }
        field(50024; rcm_fcm; Text[5]) { }
        field(50025; "Vendor ID"; Integer)
        {
            TableRelation = Stg_VIL_Mst_VendorMaster."Vendor Id" where("Vendor Code" = field("No."));
        }
        field(50026; "Country Id"; Integer) { }
        field(50027; OwnerId; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(50028; _15GSubmitted; Boolean) { }
        field(50029; Pkownerdtlid; Integer) { }
        field(50030; fk_ownerid; Integer) { }
        field(50031; "Holder Name"; Text[100]) { }
        field(50032; "From Date"; Date) { }
        field(50033; "To Date"; Date) { }
        field(50034; "NDC Date"; Date)
        {
            Caption = 'NDC as on Date';
            Description = 'Date when the No Dues Certificate was issued or received';
            Editable = true;
            DataClassification = CustomerContent;
            trigger OnValidate()
            var
                TotalAmount: Decimal;
                diff: Decimal;
            begin
                // if ("NDC Date" <= 0D) then
                //     Error('Please select a valid future date.');

                // Recalculate NDC Amount based on As On Date
                TotalAmount := CalculateVendorLedgerTotal(Rec."No.", Rec."NDC Date");
                Rec."NDC Amount" := TotalAmount;
                Rec."Vendor Balance as on NDC Date" := TotalAmount;
                diff := (Rec."NDC Amount" - Rec."Vendor Balance as on NDC Date");
                Rec.DIfference := diff;
            end;
        }

        field(50035; "NDC Amount"; Decimal)
        {
            Caption = 'NDC Amount';
            Description = 'Amount reflected in the No Dues Certificate';

        }
        field(50036; "NDC Certificate No."; Decimal)
        {
            Caption = 'NDC No.';
        }
        field(50037; "Reason"; Text[250]) { }
        field(50047; "Emist_vendCode"; Code[20])
        {

        }
        field(50048; "IsPanLinkedAdhar"; Boolean)
        {

        }
        field(50049; "Vendor Balance as on NDC Date"; Decimal)
        {
            DataClassification = CustomerContent;
            Editable = true;
            trigger OnValidate()
            var
                myInt: Integer;
                diff: Decimal;
            begin
                if Rec."Vendor Balance as on NDC Date" > 0 then
                    Error('Amont should be negative');
                if (Rec."NDC Amount" <> 0) and (Rec."Vendor Balance as on NDC Date" <> 0) then begin
                    diff := Abs(Rec."NDC Amount" + Rec."Vendor Balance as on NDC Date");
                    Rec.DIfference := diff;
                end;
            end;

        }
        field(50050; DIfference; Decimal)
        {

        }
        field(50051; msme_wef; Date) { }
        field(50052; "Ben Vendor Status"; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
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
    procedure CalculateVendorLedgerTotal(VendorNo: Code[20]; AsOfDate: Date): Decimal
    var
        VendorLedgerEntry: Record "Vendor Ledger Entry";
        TotalDueAmount: Decimal;
    begin
        TotalDueAmount := 0;

        // Ensure VendorNo is not empty
        if VendorNo = '' then
            exit(0);

        VendorLedgerEntry.SetRange("Vendor No.", VendorNo);
        VendorLedgerEntry.SetRange(Open, true); // Only consider unpaid entries
        VendorLedgerEntry.SetFilter("Due Date", '<=%1', AsOfDate); // Only consider entries due as of the selected date

        // Sum up the "Remaining Amount"
        if VendorLedgerEntry.FindSet() then
            repeat
                VendorLedgerEntry.CalcFields("Remaining Amount");
                TotalDueAmount += VendorLedgerEntry."Remaining Amount";
            until VendorLedgerEntry.Next() = 0;

        exit(TotalDueAmount);
    end;


    var
        myInt: Integer;
        GeneralLedgerEntries: Page "General Ledger Entries";
}