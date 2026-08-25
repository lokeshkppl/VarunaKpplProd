Report 50055 "Varuna Purchase Order"
{
    ApplicationArea = all;
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = 'Src/ReportLayout/VarunaPurchaseOrder.rdl';
    DefaultLayout = RDLC;

    dataset
    {
        dataitem("Purchase Header"; "Purchase Header")
        {
            column(TdsAmount; tdsamount) { }
            column(PO_ID; "Purchase Header"."No.")
            {
            }
            column(Requisition_No_; "Requisition No.") { }
            column(Req; reqdate) { }
            column(PO_Date; "Purchase Header"."Order Date")
            {
            }
            column(Delivery_Location; Location.Name)
            {
            }
            column(Delivery_Address; Location.Address)
            {
            }

            column(Delivery_Address2; Location."Address 2")
            {
            }
            column(Delivery_PostCode; Location."Post Code")
            {
            }
            column(Delivery_City; Location.City)
            {
            }
            column(Company_GSTNo; Location."GST Registration No.")
            {
            }
            column(Purchase_Group; PurchaseGroup)
            {
            }
            column(BuyfromVendorName_PurchaseHeader; "Purchase Header"."Buy-from Vendor Name")
            {
            }
            column(BuyfromAddress_PurchaseHeader; "Purchase Header"."Buy-from Address")
            {
            }
            column(BuyfromAddress2_PurchaseHeader; "Purchase Header"."Buy-from Address 2")
            {
            }
            column(BuyfromCity_PurchaseHeader; "Purchase Header"."Buy-from City")
            {
            }
            column(PaytoPostCode_PurchaseHeader; "Purchase Header"."Buy-from Post Code")
            {
            }
            column(BuyfromVendorNo_PurchaseHeader; "Purchase Header"."Buy-from Vendor No.")
            {
            }
            column(Vendor_GSTNo; VendorGstNo)
            {
            }
            column(Project_Code; "Purchase Header"."Shortcut Dimension 1 Code")
            {
            }
            column(Month_Code; "Purchase Header"."Shortcut Dimension 2 Code")
            {
            }
            column(QuoteNo_PurchaseHeader; "Purchase Header"."Quote No.")
            {
            }
            column(PaymentTermsCode_PurchaseHeader; "Purchase Header"."Payment Terms Code")
            {
            }
            column(Company_Picture; CompanyInfo.Picture)
            {
            }
            column(Company_Name; CompanyInfo.Name)
            {
            }
            column(Company_CorporateOfficeAddress; CompanyInfo."Corporate Office Address")
            {
            }
            column(Company_RegOfficeAddress; CompanyInfo."Reg. Office Address")
            {
            }
            column(Company_ContactDetails; CompanyInfo."Contact Details")
            {
            }
            column(Company_RegistrationNo; CompanyInfo."CIN No")
            {
            }
            column(AmountInWords_1; AmountInWords[1])
            {
            }
            column(AmountInWords_2; AmountInWords[2])
            {
            }
            column(RequisitionNo_PurchaseHeader; "Purchase Header"."Requisition No.")
            {
            }
            column(ExpectedReceiptDate_PurchaseHeader; "Purchase Header"."Expected Receipt Date")
            {
            }
            column(Comment_1; CommentTxt[1])
            {
            }
            column(Comment_2; CommentTxt[2])
            {
            }
            column(Comment_3; CommentTxt[3])
            {
            }
            column(Comment_4; CommentTxt[4])
            {
            }
            column(LocationCode_PurchaseHeader; "Purchase Header"."Location Code")
            {
            }
            column(GeneratedBy; GeneratedBy)
            {
            }
            column(ApprovedBy; ApprovedBy)
            {
            }
            column(ApprovedBy2; ApprovedBy2) { }
            column(Vendor_Invoice_No_; "Vendor Invoice No.") { }
            column(Invoice_Posting_Date; "Invoice Posting Date") { }

            column(Prepayment__; "Prepayment %") { }
            column(IfscCode; IfscCode) { }


            dataitem("Purchase Line"; "Purchase Line")
            {
                DataItemLink = "Document Type" = field("Document Type"), "Document No." = field("No.");
                column(ItemCategoryCode_PurchaseLine; "Item Category Code") { }
                column(HSNSACCode_PurchaseLine; "Purchase Line"."HSN/SAC Code")
                {
                }
                // column(GST_PurchaseLine; "Purchase Line"."GST %")
                // {
                // }
                column(No_PurchaseLine; "Purchase Line"."No.")
                {
                }
                column(Description_PurchaseLine; "Purchase Line".Description)
                {
                }
                column(UnitofMeasure_PurchaseLine; "Unit of Measure") { }
                column(Quantity_PurchaseLine; "Purchase Line".Quantity)
                {
                }
                column(DirectUnitCost_PurchaseLine; "Direct Unit Cost") { }
                column(VAT_PurchaseLine; "VAT %") { }
                column(Amount_PurchaseLine; Amount) { }
                column(LineAmount_PurchaseLine; "Purchase Line"."Line Amount")
                {
                }
                column(SL_No; SNo)
                {
                }
                column(GSTComponentCode1; 'CGST Amount :')
                {
                }
                column(GSTComponentCode2; 'SGST Amount :')
                {
                }
                column(GSTComponentCode3; 'IGST Amount :')
                {
                }
                column(GSTComponentCode4; GSTComponentCode[4] + 'Amount :')
                {
                }
                column(GSTCompAmount1; Abs(GSTCompAmount[1]))
                {
                }
                column(GSTCompAmount2; Abs(GSTCompAmount[2]))
                {
                }
                column(GSTCompAmount3; Abs(GSTCompAmount[3]))
                {
                }
                column(GSTCompAmount4; Abs(GSTCompAmount[4]))
                {
                }
                column(GSTRatePer; GST_Rate) { }
                column(TempAmount; TempAmount) { }
                column(GrnNO; GrnNO) { }
                column(GrnDate; GrnDate) { }
                column(ReverseCharge; ReverseCharge) { }
                column(CGST; CGST) { }
                column(SGST; SGST) { }
                column(IGST; IGST) { }
                column(TotGSTAmt; TotGSTAmt) { }
                column(TotalAmt; TotalAmt) { }



                trigger OnAfterGetRecord();
                begin

                    IGST := 0;
                    SGST := 0;
                    CGST := 0;
                    GST_Rate := 0;
                    TotGSTAmt := 0;
                    SNo += 1;
                    GST_Rate := GetGSTRate("Purchase Line", 'IGST');

                    if "GST Jurisdiction Type" = "GST Jurisdiction Type"::Intrastate then begin
                        CGST += GetComponentAmount("Purchase Line".RecordId, 'CGST');
                        SGST += GetComponentAmount("Purchase Line".RecordId, 'SGST');
                        GST_Rate := Round(GetGSTRate("Purchase Line", 'CGST') * 2);
                    end else begin
                        IGST += GetComponentAmount("Purchase Line".RecordId, 'IGST');
                        GST_Rate := GetGSTRate("Purchase Line", 'IGST');
                    end;
                    GSTCESS += GetComponentAmount("Purchase Line".RecordId, 'CESS');
                    TotGSTAmt := CGST + SGST + IGST + GSTCESS;

                    TotalAmt := LineAmt + CGST + SGST + IGST + GSTCESS;

                    Clear(GrnNO);
                    Clear(GrnDate);
                    Clear(ReverseCharge);
                    PurchRcptHeader.Reset();
                    PurchRcptHeader.SetRange("Order No.", "Purchase Line"."Document No.");
                    if PurchRcptHeader.FindFirst() then begin
                        GrnNO := PurchRcptHeader."No.";
                        GrnDate := PurchRcptHeader."Posting Date";

                    end;

                    GstGroup.Reset();
                    GstGroup.SetRange(Code, "Purchase Line"."GST Group Code");
                    if GstGroup.FindFirst() then begin
                        ReverseCharge := GstGroup."Reverse Charge";
                    end;


                end;

            }
            trigger OnAfterGetRecord();
            var
                lPurchaseLine: Record "Purchase Line";
                lTotalGSTAmt: Decimal;
            begin
                Clear(TdsAmount);
                TdsAmount := Get_TDS_Amount("Purchase Header");
                if Location.Get("Purchase Header"."Location Code") then;

                ReqDate := 0D;

                Req.Reset();
                Req.SetRange("No.", "Purchase Header"."Requisition No.");
                if Req.FindFirst() then
                    ReqDate := Req."Document Date";


                // if PurchaseGroup.Get("Purchase Header"."Purchase Group") then;
                PurchaseGroup := '';
                DValue.Reset();
                DValue.SetRange(Code, "Purchase Header"."Purchase Group");
                if DValue.FindFirst() then begin
                    PurchaseGroup := DValue.Name;
                end;

                if Vendor.Get("Purchase Header"."Buy-from Vendor No.") then;
                IfscCode := Vendor."Vendor Ifsc Code";
                "Purchase Header".CalcFields("Purchase Header"."Amount Including VAT");
                Check.InitTextVariable;
                Check.FormatNoText(AmountInWords, "Purchase Header"."Amount Including VAT" + lTotalGSTAmt, "Purchase Header"."Currency Code");
                i := 1;
                PurchCommentLine.Reset;
                PurchCommentLine.SetRange("Document Type", "Purchase Header"."Document Type");
                PurchCommentLine.SetRange("No.", "Purchase Header"."No.");
                if PurchCommentLine.FindSet then
                    repeat
                        CommentTxt[i] := PurchCommentLine.Comment;
                        i += 1;
                    until PurchCommentLine.Next = 0;
                //++06-03-2023
                if "Purchase Header"."Created By" <> '' then
                    GeneratedBy := "Purchase Header"."Created By"
                else
                    GeneratedBy := UserId;
                ApprovalEntry.Reset;
                ApprovalEntry.SetRange("Document Type", "Purchase Header"."Document Type");
                ApprovalEntry.SetRange("Document No.", "Purchase Header"."No.");
                ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
                if ApprovalEntry.FindFirst then
                    ApprovedBy := ApprovalEntry."Approver ID";

                VendorGstNo := '0';
                if "Purchase Header"."Order Address GST Reg. No." <> '' then
                    VendorGstNo := "Purchase Header"."Order Address GST Reg. No."
                else
                    VendorGstNo := "Purchase Header"."Vendor GST Reg. No.";
            end;



        }
    }

    requestpage
    {
        SaveValues = false;
        layout
        {
        }

    }
    local procedure GetComponentAmount(PLRecord: RecordId; Component: Text): Decimal
    var
        TaxTransactionValue: Record "Tax Transaction Value";
        TaxComponent: Record "Tax Component";
        RecRef: RecordRef;
    begin
        TempAmount := 0;
        // RecRef.GetTable(Variant);
        // if Variant.FindSet() then
        // repeat
        TaxComponent.SetRange(Name, Component);
        if TaxComponent.FindFirst() then begin
            TaxTransactionValue.SetRange("Tax Record ID", PLRecord);
            TaxTransactionValue.SetRange("Value ID", TaxComponent.id);
            TaxTransactionValue.CalcSums(Amount);
            TempAmount += TaxTransactionValue.Amount;
        end;
        // until RecRef.NEXT() = 0;

        exit(TempAmount);
    end;

    procedure Get_TDS_Amount(Ph: Record "Purchase Header"): Decimal
    var
        TaxInfomation: Record "Tax Transaction Value";
        Purchaseline: Record "Purchase Line";
        TaxTypeObjHelper: Codeunit "Tax Type Object Helper";
        ComponentAmt: Decimal;
        CGSTAount: Decimal;
        SGSTAmount: Decimal;
        IGSTAmount: Decimal;
    begin
        CGSTAount := 0;
        SGSTAmount := 0;
        IGSTAmount := 0;
        ComponentAmt := 0;
        Purchaseline.Reset();
        Purchaseline.SetFilter("Document No.", '%1', ph."No.");
        if Purchaseline.FindFirst() then
            repeat
                TaxInfomation.Reset();
                TaxInfomation.SetFilter("Tax Record ID", '%1', Purchaseline.RecordId);
                TaxInfomation.SetFilter("Value Type", '%1', TaxInfomation."Value Type"::COMPONENT);
                TaxInfomation.SetRange("Visible on Interface", true);
                if TaxInfomation.FindFirst() then
                    repeat
                        ComponentAmt := TaxTypeObjHelper.GetComponentAmountFrmTransValue(TaxInfomation);
                        if TaxInfomation.GetAttributeColumName = 'TDS' then begin
                            CGSTAount += ComponentAmt;
                            //  TaxInfomation.Amount;
                        end;
                    until TaxInfomation.Next() = 0;
            until Purchaseline.Next() = 0;

        exit(CGSTAount);
    end;

    local procedure GetGSTRate(PurchLine: record "Purchase Line"; CompCode: Code[10]): Decimal;
    var
        TaxTransactionValue: Record "Tax Transaction Value";
        TaxComponent: Record "Tax Component";
        DataTypeMgmt: Codeunit "Data Type Management";
        RecRef: RecordRef;
        TaxTypeObjHelper: Codeunit "Tax Type Object Helper";
    begin

        // DataTypeMgmt.GetRecordRef(RecVarient, RecRef);
        TaxComponent.SetRange(Name, CompCode);
        if TaxComponent.FindFirst() then begin
            TaxTransactionValue.SetRange("Tax Record ID", PurchLine.RecordId);
            TaxTransactionValue.SetRange("Tax Type", TaxComponent."Tax Type");
            TaxTransactionValue.SetRange("Value Type", TaxTransactionValue."Value Type"::COMPONENT);
            TaxTransactionValue.SetRange("Value ID", TaxComponent.ID);
            TaxTransactionValue.SetFilter(Percent, '<>%1', 0);
            if TaxTransactionValue.FindFirst() then
                //  TaxTransactionValue.CalcSums(Percent);

                GSTRatePer := TaxTransactionValue.Percent;
            //   TdsAmount := TaxTransactionValue.Amount;
            exit(GSTRatePer);
        end;

    end;



    var
        IfscCode: Text[20];
        GstGroup: Record "GST Group";
        ReverseCharge: Boolean;
        PurchRcptHeader: Record "Purch. Rcpt. Header";
        GrnNO: code[20];
        GrnDate: Date;
        Location: Record Location;
        CompanyInfo: Record "Company Information";
        PurchaseGroup: Text;
        ReqDate: Date;

        Vendor: Record Vendor;
        SNo: Integer;
        AmountInWords: array[2] of Text[80];
        Check: Report Check;
        PurchCommentLine: Record "Purch. Comment Line";
        CommentTxt: array[5] of Text[100];
        i: Integer;
        GeneratedBy: Code[50];
        ApprovedBy: Code[50];
        ApprovedBy2: Code[50];
        ApprovalEntry: Record "Approval Entry";
        GSTManagement: Codeunit "GST Posting Management";
        PurchLine: Record "Purchase Line";
        GSTCompAmount: array[20] of Decimal;
        RecDimes: Record Dimension;
        DValue: Record "Dimension Value";
        TdsAmount: Decimal;

        GSTComponentCode: array[20] of Code[10];
        IsGSTApplicable: Boolean;
        j: Integer;
        GSTComponent: Record "GST Component Distribution";
        Req: Record "Purchase Requisition Header";
        DetailedGSTEntryBuffer: Record "Detailed GST Ledger Entry";
        GST_Rate: Decimal;
        GSTRatePer: Decimal;
        TempAmount: Decimal;
        CGST: Decimal;
        SGST: Decimal;
        IGST: Decimal;
        TotGSTAmt: Decimal;
        GSTCESS: Decimal;
        TotalAmt: Decimal;
        LineAmt: Decimal;
        VendorGstNo: Code[20];

    trigger OnPreReport()
    begin
        CompanyInfo.get;
        CompanyInfo.CalcFields(Picture);
    end;
}
