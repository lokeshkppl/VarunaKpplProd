table 50025 Stg_Vil_mst_Cust_Add_Mapping
{
    Caption = 'Stg_Vil_mst_Cust_Add_Mapping';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "AddressID"; Code[20])
        {
            Caption = 'Address ID';
            TableRelation = Stg_CustomerAddressMaster."Address Id";
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                Stg_VIL_Mst_Adress: Record Stg_CustomerAddressMaster;
            begin
                Stg_VIL_Mst_Adress.SetRange("Address Id", Rec.AddressID);
                if not Stg_VIL_Mst_Adress.FindFirst() then
                    Error('Adress Id %1 does not exits', Rec.AddressID);
            end;
        }
        field(2; "Customer ID"; Integer)
        {
            TableRelation = Stg_VIL_Mst_Customer."Customer ID";
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                Stg_VIL_Mst_Customer: Record Stg_VIL_Mst_Customer;
            begin
                Stg_VIL_Mst_Customer.SetRange("Customer ID", Rec."Customer ID");
                if not Stg_VIL_Mst_Customer.FindFirst() then
                    Error('Customer Id %1 does not exits', Rec."Customer ID");
            end;
        }
        field(3; "Cngr_Cnge_ID"; Code[20])
        {
            TableRelation = Stg_VIL_Mst_Cngr_Cnge.ConsiConseId;
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                Stg_VIL_Mst_Cngr_Cnge: Record Stg_VIL_Mst_Cngr_Cnge;
            begin
                Stg_VIL_Mst_Cngr_Cnge.SetRange(ConsiConseId, Rec.Cngr_Cnge_ID);
                if not Stg_VIL_Mst_Cngr_Cnge.FindFirst() then
                    Error('ConsiConse Id %1 does not exits', Rec.Cngr_Cnge_ID);
            end;
        }
        field(4; Processed; Boolean) { }
        field(25; Error; Boolean)
        {
        }
        field(26; "Error Message"; Text[1024])
        {
        }
        field(27; "Address Created"; Boolean) { }
        field(28; "Address No."; Code[20]) { }
    }
    keys
    {
        key(PK; AddressID)
        {
            Clustered = true;
        }
    }
}
