page 50090 "Customer Address Mapping"
{
    ApplicationArea = All;
    Caption = 'Customer Address Mapping';
    PageType = List;
    UsageCategory = Lists;
    SourceTable = "Customer Address Mapping";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(AddressID; Rec.AddressID)
                {
                    ToolTip = 'Specifies the value of the Address ID field.', Comment = '%';
                }

                field(Addname; Addname)//alka
                {
                    ApplicationArea = all;
                }
                field(Cngr_Cnge_ID; Rec.Cngr_Cnge_ID)
                {
                    ToolTip = 'Specifies the value of the Cngr_Cnge_ID field.', Comment = '%';
                }
                field(ConsName; ConsName)//alka
                {
                    ApplicationArea = all;
                }
                field("Customer ID"; Rec."Customer ID")
                {
                    ToolTip = 'Specifies the value of the Customer ID field.', Comment = '%';
                }
                field(Custname; Custname)//alka
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {

        }
    }
    trigger OnAfterGetRecord()
    begin
        Addname := '';
        Rec_ShipAdd.Reset();
        Rec_ShipAdd.SetRange(Code, Rec.AddressID);
        if Rec_ShipAdd.FindFirst() then begin
            Addname := Rec_ShipAdd.Name;
        end;

        ConsName := '';
        ConsCong.Reset();
        ConsCong.SetRange(ConsiConseId, Rec.Cngr_Cnge_ID);
        if ConsCong.FindFirst() then begin
            ConsName := ConsCong.Name;
        end;

        Custname := '';
        Rec_Cust.Reset();
        Rec_Cust.SetRange("Customer ID", Rec."Customer ID");
        if Rec_Cust.FindFirst() then begin
            Custname := Rec_Cust.Name;
        end;
    end;

    var
        Rec_ShipAdd: Record "Ship-to Address";
        Addname: Text;
        ConsCong: Record "Consigner Consignee Master";
        ConsName: Text;
        Rec_Cust: Record Customer;
        Custname: Text;
}





