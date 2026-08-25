report 50018 "Daily UAT Report"
{
    ApplicationArea = All;
    Caption = 'Daily UAT Report';
    UsageCategory = Administration;
    ProcessingOnly = true;
    dataset
    {
        dataitem(Integer; "Integer")
        {
            DataItemTableView = sorting(Number) where(Number = const(1));

            trigger OnPreDataItem()
            begin

            end;

            trigger OnAfterGetRecord()
            begin
                //user Group Start
                Rec_User.Reset();
                if Rec_User.FindSet() then
                    repeat
                        TabCountCust := 0;
                        TabCountVendor := 0;
                        TabCountItem := 0;
                        TabCountGL := 0;
                        TabCountPB := 0;
                        TabCountRouting := 0;
                        TabCountRPO := 0;
                        TabCountFPO := 0;
                        TabCountSO := 0;
                        TabCountSS := 0;
                        TabCountSI := 0;
                        TabCountSCM := 0;
                        TabCountSRO := 0;
                        TabCountPSI := 0;
                        TabCountPO := 0;
                        TabCountPR := 0;
                        TabCountPI := 0;
                        TabCountPPI := 0;
                        TabCountPR := 0;
                        TabCountPPCM := 0;
                        TabCountTO := 0;
                        TabCountTS := 0;
                        TabCountTR := 0;

                        // Customer
                        Rec_Customer.Reset();
                        Rec_Customer.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) AND (ToDate <> 0D) then
                            Rec_Customer.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));// 00:00:00.000 to 23:59:59.999
                        if Rec_Customer.Count > 0 then begin
                            TableNo := Rec_Customer.RecordId.TableNo;
                            TabCountCust := Rec_Customer.Count;
                        end;

                        //Vendor
                        Rec_Vendor.Reset();
                        Rec_Vendor.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) AND (ToDate <> 0D) then
                            Rec_Vendor.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));
                        if Rec_Vendor.Count > 0 then begin
                            TableNo := Rec_Vendor.RecordId.TableNo;
                            TabCountVendor := Rec_Vendor.Count;
                        end;

                        //Item
                        Rec_Item.Reset();
                        Rec_Item.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) AND (ToDate <> 0D) then
                            Rec_Item.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));
                        IF Rec_Item.Count > 0 then begin
                            TabCountItem := Rec_Item.Count;
                        end;

                        //G/L Account
                        Rec_GlAccount.Reset();
                        Rec_GlAccount.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) AND (ToDate <> 0D) then
                            Rec_GlAccount.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));
                        if Rec_GlAccount.Count > 0 then begin
                            TabCountGL := Rec_GlAccount.Count;
                        end;

                        //--------------------Production Start------------------
                        //production BOM
                        Rec_ProductionBom.Reset();
                        Rec_ProductionBom.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) AND (ToDate <> 0D) then
                            Rec_ProductionBom.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));
                        if Rec_ProductionBom.Count > 0 then begin
                            TabCountPB := Rec_ProductionBom.Count;
                        end;

                        //Routing 
                        Rec_Routing.Reset();
                        Rec_Routing.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) AND (ToDate <> 0D) then
                            Rec_Routing.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));
                        if Rec_Routing.Count > 0 then begin
                            TabCountRouting := Rec_Routing.Count;
                        end;

                        //RPO
                        Rec_RPO.Reset();
                        Rec_RPO.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) AND (ToDate <> 0D) then
                            Rec_RPO.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));
                        Rec_RPO.SetFilter(Status, '%1', Rec_RPO.Status::Released);
                        if Rec_RPO.Count > 0 then begin
                            TabCountRPO := Rec_RPO.Count
                        end;

                        //FPO
                        Rec_RPO.Reset();
                        Rec_RPO.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) AND (ToDate <> 0D) then
                            Rec_RPO.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));
                        Rec_RPO.SetFilter(Status, '%1', Rec_RPO.Status::Finished);
                        if Rec_RPO.Count > 0 then begin
                            TabCountFPO := Rec_RPO.Count
                        end;

                        //---------------------------Production END---------------------

                        //--------------------------Start Sales-------------------------
                        //Sales Order
                        Rec_SalesHeader.Reset();
                        Rec_SalesHeader.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) AND (ToDate <> 0D) then
                            Rec_SalesHeader.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));
                        Rec_SalesHeader.SetFilter("Document Type", '%1', Rec_SalesHeader."Document Type"::Order);
                        if Rec_SalesHeader.Count > 0 then begin
                            TabCountSO := Rec_SalesHeader.Count;
                        end;

                        //Sales Shipment
                        Rec_SalesShipmentHeader.Reset();
                        Rec_SalesShipmentHeader.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) AND (ToDate <> 0D) then
                            Rec_SalesShipmentHeader.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));
                        if Rec_SalesShipmentHeader.Count > 0 then begin
                            TabCountSS := Rec_SalesShipmentHeader.Count;
                        end;

                        //Sales Invoice
                        Rec_SalesHeader.Reset();
                        Rec_SalesHeader.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) AND (ToDate <> 0D) then
                            Rec_SalesHeader.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));
                        Rec_SalesHeader.SetFilter("Document Type", '%1', Rec_SalesHeader."Document Type"::Invoice);
                        if Rec_SalesHeader.Count > 0 then begin
                            TabCountSI := Rec_SalesHeader.Count;
                        end;

                        //Sales Credit Memo
                        Rec_SalesHeader.Reset();
                        Rec_SalesHeader.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) AND (ToDate <> 0D) then
                            Rec_SalesHeader.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));
                        Rec_SalesHeader.SetFilter("Document Type", '%1', Rec_SalesHeader."Document Type"::"Credit Memo");
                        if Rec_SalesHeader.Count > 0 then begin
                            TabCountSCM := Rec_SalesHeader.Count;
                        end;

                        //Sales Return Order
                        Rec_SalesHeader.Reset();
                        Rec_SalesHeader.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) AND (ToDate <> 0D) then
                            Rec_SalesHeader.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));
                        Rec_SalesHeader.SetFilter("Document Type", '%1', Rec_SalesHeader."Document Type"::"Return Order");
                        if Rec_SalesHeader.Count > 0 then begin
                            TabCountSRO := Rec_SalesHeader.Count;
                        end;

                        //Posted Sales Invoice
                        Rec_SalesInvHeader.Reset();
                        Rec_SalesInvHeader.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) AND (ToDate <> 0D) then
                            Rec_SalesInvHeader.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));
                        if Rec_SalesInvHeader.Count > 0 then begin
                            TabCountPSI := Rec_SalesInvHeader.Count
                        end;
                        //--------------------------END SALES-----------------------

                        //----------------------Start Purchase----------------
                        //purchase Order
                        Rec_PurchaseHeader.Reset();
                        Rec_PurchaseHeader.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) and (ToDate <> 0D) then
                            Rec_PurchaseHeader.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));
                        Rec_PurchaseHeader.SetFilter("Document Type", '%1', Rec_PurchaseHeader."Document Type"::Order);
                        if Rec_PurchaseHeader.Count > 0 then begin
                            TabCountPO := Rec_PurchaseHeader.Count;
                        end;

                        //Purchase Receipt
                        Rec_PurchRcptHeader.Reset();
                        Rec_PurchRcptHeader.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) AND (ToDate <> 0D) then
                            Rec_PurchRcptHeader.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));
                        if Rec_PurchRcptHeader.Count > 0 then begin
                            TabCountPR := Rec_PurchRcptHeader.Count;
                        end;

                        //Purchase Invoice
                        Rec_PurchaseHeader.Reset();
                        Rec_PurchaseHeader.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) and (ToDate <> 0D) then
                            Rec_PurchaseHeader.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));
                        Rec_PurchaseHeader.SetFilter("Document Type", '%1', Rec_PurchaseHeader."Document Type"::Invoice);
                        if Rec_PurchaseHeader.Count > 0 then begin
                            TabCountPI := Rec_PurchaseHeader.Count;
                        end;

                        //Posted Purchase Invoice
                        Rec_PurchInvHeader.Reset();
                        Rec_PurchInvHeader.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) AND (ToDate <> 0D) then
                            Rec_PurchInvHeader.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));
                        if Rec_PurchInvHeader.Count > 0 then begin
                            TabCountPPI := Rec_PurchInvHeader.Count;
                        end;

                        //Purchase Credit Memo
                        Rec_PurchaseHeader.Reset();
                        Rec_PurchaseHeader.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) and (ToDate <> 0D) then
                            Rec_PurchaseHeader.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));
                        Rec_PurchaseHeader.SetFilter("Document Type", '%1', Rec_PurchaseHeader."Document Type"::"Credit Memo");
                        if Rec_PurchaseHeader.Count > 0 then begin
                            TabCountPCM := Rec_PurchaseHeader.Count;
                        end;


                        //Purchase Return Order
                        Rec_PurchaseHeader.Reset();
                        Rec_PurchaseHeader.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) and (ToDate <> 0D) then
                            Rec_PurchaseHeader.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));
                        Rec_PurchaseHeader.SetFilter("Document Type", '%1', Rec_PurchaseHeader."Document Type"::"Return Order");
                        if Rec_PurchaseHeader.Count > 0 then begin
                            TabCountPR := Rec_PurchaseHeader.Count;
                        end;

                        //Posted Purchase Credit Memo
                        Rec_PurchCrMemoHdr.Reset();
                        Rec_PurchCrMemoHdr.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) AND (ToDate <> 0D) then
                            Rec_PurchCrMemoHdr.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));
                        if Rec_PurchCrMemoHdr.Count > 0 then begin
                            TabCountPPCM := Rec_PurchCrMemoHdr.Count;
                        end;

                        //----------------------END Purchase------------------
                        //-----------------------Transfer Start--------------
                        Rec_TransferHeader.Reset();
                        Rec_TransferHeader.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) AND (ToDate <> 0D) then
                            Rec_TransferHeader.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));
                        if Rec_TransferHeader.Count > 0 then begin
                            TabCountTO := Rec_TransferHeader.Count;
                        end;

                        //Posted Trnasfer Shipment
                        Rec_TransferShipmentHeader.Reset();
                        Rec_TransferShipmentHeader.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) AND (ToDate <> 0D) then
                            Rec_TransferShipmentHeader.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));
                        if Rec_TransferShipmentHeader.Count > 0 then begin
                            TabCountTS := Rec_TransferShipmentHeader.Count;
                        end;

                        //Posted Transfer Receipt
                        Rec_TransferReceiptHeader.Reset();
                        Rec_TransferReceiptHeader.SetRange(SystemCreatedBy, Rec_User."User Security ID");
                        if (FromDate <> 0D) AND (ToDate <> 0D) then
                            Rec_TransferReceiptHeader.SetRange(SystemCreatedAt, CreateDateTime(FromDate, 235959.999T));
                        if Rec_TransferReceiptHeader.Count > 0 then begin
                            TabCountTR := Rec_TransferReceiptHeader.Count;
                        end;
                        //--------------Transfer END-------------------------
                        UserId := Rec_User."User Name";
                        if (TabCountCust <> 0) or (TabCountVendor <> 0) or (TabCountGL <> 0) or (TabCountPB <> 0) or (TabCountRouting <> 0) or
                        (TabCountRPO <> 0) or (TabCountFPO <> 0) or (TabCountSO <> 0) or (TabCountSS <> 0) or (TabCountSI <> 0) or
                                                (TabCountSCM <> 0) or (TabCountSRO <> 0) or (TabCountPSI <> 0) or (TabCountPO <> 0) or (TabCountPR <> 0) or
                                                 (TabCountPI <> 0) or (TabCountPPI <> 0) or (TabCountPR <> 0) or (TabCountPPCM <> 0) or (TabCountTO <> 0) or (TabCountTS <> 0) or (TabCountTR <> 0)
                         then
                            MakeexcelBody();

                    until Rec_User.Next() = 0;
                //user group end
            end;
        }

    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    field(FromDate; FromDate)
                    {
                        ApplicationArea = all;
                        Visible = true;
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
    }
    trigger OnPreReport()
    begin
        TempExcelBuffer.Reset();
        TempExcelBuffer.DELETEALL();

        MakeHeader();
    end;

    trigger OnPostReport()
    begin
        CreateExcelBook();
    end;

    local procedure MakeHeader()
    var
        myInt: Integer;
    begin
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn('Date', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text); //1
        TempExcelBuffer.AddColumn(FromDate, false, '', false, false, false, '', TempExcelBuffer."cell type"::Date);//1
        TempExcelBuffer.NewRow;
        //TempExcelBuffer.AddColumn('Table Id', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text); //2
        TempExcelBuffer.AddColumn('USER ID', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//3
        TempExcelBuffer.AddColumn('Customer', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//4
        TempExcelBuffer.AddColumn('Vendor', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//5
        TempExcelBuffer.AddColumn('Item / Retail Items', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//6
        TempExcelBuffer.AddColumn('G/l Account', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//7
        TempExcelBuffer.AddColumn('Production BOM', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//8
        TempExcelBuffer.AddColumn('Routing', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//9
        TempExcelBuffer.AddColumn('Released Prod. Order', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//10
        TempExcelBuffer.AddColumn('Finished Prod. Order', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//11
        TempExcelBuffer.AddColumn('Sales Order', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//12
        TempExcelBuffer.AddColumn('Sales Shipment', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//13
        TempExcelBuffer.AddColumn('Sales Invoice', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//14
        TempExcelBuffer.AddColumn('Sales Credit Memo', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//15
        TempExcelBuffer.AddColumn('Sales Return', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//16
        TempExcelBuffer.AddColumn('Potsed Sales Invoice', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//17
        TempExcelBuffer.AddColumn('Purchase Order', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//18
        TempExcelBuffer.AddColumn('Purchase Receipt', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//19
        TempExcelBuffer.AddColumn('Purchase Invoice', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//20
        TempExcelBuffer.AddColumn('Posted Puchase Invoice', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//21
        TempExcelBuffer.AddColumn('Purchase Credit Memo', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//22
        TempExcelBuffer.AddColumn('Purchase Return Order', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//23
        TempExcelBuffer.AddColumn('Posted Purch Credit Memo', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//24
        TempExcelBuffer.AddColumn('Transfer Order', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//25
        TempExcelBuffer.AddColumn('Posted Transfer Receipt', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//26
        TempExcelBuffer.AddColumn('Posted Transfer Shipment', FALSE, '', TRUE, FALSE, TRUE, '', TempExcelBuffer."Cell Type"::Text);//27

    end;

    local procedure MakeexcelBody()
    begin
        TempExcelBuffer.NewRow;
        //TempExcelBuffer.AddColumn(TableNo, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//2
        TempExcelBuffer.AddColumn(UserId, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//3
        TempExcelBuffer.AddColumn(TabCountCust, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//4
        TempExcelBuffer.AddColumn(TabCountVendor, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//5
        TempExcelBuffer.AddColumn(TabCountItem, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//6
        TempExcelBuffer.AddColumn(TabCountGL, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//7
        TempExcelBuffer.AddColumn(TabCountPB, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//8
        TempExcelBuffer.AddColumn(TabCountRouting, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//9
        TempExcelBuffer.AddColumn(TabCountRPO, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//10
        TempExcelBuffer.AddColumn(TabCountFPO, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//11
        TempExcelBuffer.AddColumn(TabCountSO, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//12
        TempExcelBuffer.AddColumn(TabCountSS, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//13
        TempExcelBuffer.AddColumn(TabCountSI, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//14
        TempExcelBuffer.AddColumn(TabCountSCM, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//16
        TempExcelBuffer.AddColumn(TabCountSRO, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//17
        TempExcelBuffer.AddColumn(TabCountPSI, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//18
        TempExcelBuffer.AddColumn(TabCountPO, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//19
        TempExcelBuffer.AddColumn(TabCountPR, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//20
        TempExcelBuffer.AddColumn(TabCountPI, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//21
        TempExcelBuffer.AddColumn(TabCountPPI, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//22
        TempExcelBuffer.AddColumn(TabCountPCM, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//23
        TempExcelBuffer.AddColumn(TabCountPR, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//24
        TempExcelBuffer.AddColumn(TabCountTO, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//25
        TempExcelBuffer.AddColumn(TabCountTS, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//26
        TempExcelBuffer.AddColumn(TabCountTR, false, '', false, false, false, '', TempExcelBuffer."cell type"::Number);//27

    end;


    Local procedure CreateExcelBook();
    begin
        TempExcelBuffer.CreateNewBook('DailyUATTracker');
        TempExcelBuffer.WriteSheet('DailyUATTracker', CompanyName, UserId);
        TempExcelBuffer.CloseBook();
        TempExcelBuffer.SetFriendlyFilename('Daily UAT Tracker');
        TempExcelBuffer.OpenExcel();
    end;

    var
        FromDate: Date;
        ToDate: Date;
        TableNo: Integer;
        TabCountCust: Integer;//1
        TabCountVendor: Integer;//2
        TabCountItem: Integer;//3
        TabCountGL: Integer;//4
        TabCountPB: Integer;//5
        TabCountRouting: Integer;//6
        TabCountRPO: Integer;//7
        TabCountFPO: Integer;//8
        TabCountSO: Integer;//9
        TabCountSS: Integer;//10
        TabCountSI: Integer;//11
        TabCountSCM: Integer;//11
        TabCountSRO: Integer;//11
        TabCountPSI: Integer;//12
        TabCountPO: Integer;//13
        TabCountPR: Integer;//14
        TabCountPI: Integer;//15
        TabCountPPI: Integer;//16
        TabCountPCM: Integer;//17
        TabCountPPCM: Integer;//18
        TabCountTO: Integer;//19
        TabCountTR: Integer;//20
        TabCountTS: Integer;//21
        Rec_User: Record User;
        UserId: Text;
        CustomerDate: Date;
        TempExcelBuffer: Record "Excel Buffer" temporary;
        Rec_Customer: Record Customer;
        Rec_Vendor: Record Vendor;
        Rec_Item: Record Item;
        Rec_GlAccount: Record "G/L Account";
        Rec_ProductionBom: Record "Production BOM Header";
        Rec_Routing: Record "Routing Header";
        Rec_RPO: Record "Production Order";
        Rec_SalesHeader: Record "Sales Header";
        Rec_SalesShipmentHeader: Record "Sales Shipment Header";
        Rec_SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        Rec_ReturnReceiptHeader: Record "Return Receipt Header";
        Rec_SalesInvHeader: Record "Sales Invoice Header";
        Rec_PurchaseHeader: Record "Purchase Header";
        Rec_PurchRcptHeader: Record "Purch. Rcpt. Header";
        Rec_PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr.";
        Rec_PurchInvHeader: Record "Purch. Inv. Header";
        Rec_TransferHeader: Record "Transfer Header";
        Rec_TransferShipmentHeader: Record "Transfer Shipment Header";
        Rec_TransferReceiptHeader: Record "Transfer Receipt Header";
}
