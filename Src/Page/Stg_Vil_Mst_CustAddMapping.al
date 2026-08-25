page 50026 Stg_Vil_mst_Cust_Add_Mapping
{
    ApplicationArea = All;
    Caption = 'Stg_Vil_mst_Cust_Add_Mapping';
    PageType = List;
    UsageCategory = Lists;
    SourceTable = Stg_Vil_mst_Cust_Add_Mapping;

    DeleteAllowed = false;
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
                field(Processed; Rec.Processed) { Visible = false; }
                field(Error; Rec.Error) { ApplicationArea = all; }

                field("Error Message"; Rec."Error Message") { ApplicationArea = all; }
                field("Address Created"; Rec."Address Created")
                {
                    ApplicationArea = all;
                }
                field("Address No."; Rec."Address No.")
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
            action("Process Entry")
            {
                Image = Process;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                var
                    Integration: Codeunit "Staning Table Data Process";
                begin
                    Integration.ProcessCustAddMapTransaction();
                end;
            }

            action("Re-Process Entry")
            {
                Image = Replan;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                var
                    Integration: Codeunit "Staning Table Data Process";
                    Stg_Vil_mst_Cust_Add_Mapping: Record "Stg_Vil_mst_Cust_Add_Mapping";
                begin
                    CurrPage.SetSelectionFilter(Stg_Vil_mst_Cust_Add_Mapping);
                    if Stg_Vil_mst_Cust_Add_Mapping.FindSet() then begin
                        repeat
                            if Stg_Vil_mst_Cust_Add_Mapping."Address Created" then
                                Error('Reprocessing is not possible once the Address has been Created.');
                            if not Stg_Vil_mst_Cust_Add_Mapping.Error then
                                Error('Please process the entries first.');
                            Stg_Vil_mst_Cust_Add_Mapping.Error := false;
                            Stg_Vil_mst_Cust_Add_Mapping."Error Message" := '';
                            Stg_Vil_mst_Cust_Add_Mapping.Modify();
                        until Stg_Vil_mst_Cust_Add_Mapping.Next() = 0;
                        Integration.ProcessCustAddMapTransaction();
                    end;
                    CurrPage.Update();
                end;
            }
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


