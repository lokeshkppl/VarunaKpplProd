report 50200 "Asset Register Audit History"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = 'Src/ReportLayout/50200AssetRegisterAudit.rdl';
    dataset
    {

        dataitem("Purch. Rcpt. Header"; "Purch. Rcpt. Header")
        {
            column(StoreLocation; CompInfo."Location Code") { }
            column(VendorName; VendorName) { }
            column(Vendocode; Vendocode) { }
            dataitem("Purch. Rcpt. Line"; "Purch. Rcpt. Line")
            {
                DataItemLink = "Document No." = field("No.");
                DataItemLinkReference = "Purch. Rcpt. Header";
                RequestFilterFields = Type, "No.";
                // DataItemTableView = where(Type = filter("Fixed Asset"));
                column(No_; "No.") { }

                column(AssignToComp; CompInfo.Name) { }
                column(VINumber; VINumber) { }
                column(Odate; Odate) { }
                column(Order_No_; "Order No.") { }
                column(Order_Date; "Order Date") { }
                column(Sno; Sno) { }


                column(FASubClass; FASubClass)
                {

                }
                column(Description; Description)
                {

                }
                column(GRNNo; "Document No.")
                {
                }
                column(Receipt_Date; "Posting Date")
                {

                }


                column(FADesc; FADesc)
                {

                }
                column(FAPostingGroup; FAPostingGroup)
                {

                }
                column(Location_Code; "Location Code")
                {

                }

                column(AssignDate; AssignDate)
                {

                }
                column(AssignLocation; AssignLocation)
                {

                }
                column(ItemStatus; ItemStatus)
                {

                }
                column(StockStatus; StockStatus)
                {

                }
                column(BookValue; BookValue)
                {

                }
                column(SerialNo; SerialNo)
                {

                }
                column(AssetCode; AssetCode)
                {

                }

                column(PhysicalLocation; PhysicalLocation)
                {

                }
                column(EmployeeStatus; EmployeeStatus)
                {

                }
                column(EmpCodeName; EmpCodeName)
                {

                }
                column(AssigntoDept; AssigntoDept)
                {

                }

                column(Rate; "Unit Cost (LCY)")
                {

                }
                column(TotalTaxableValue; TotalTaxableValue)
                {

                }
                column(FADim; FADim)
                {

                }
                column(Desc2Part1; Desc2Part1)
                {

                }
                column(ModelNo; ModelNo) { }
                column(Desc2Part2; Desc2Part2)
                {

                }
                column(DisposedDate; DisposedDate)
                {

                }
                column(ZoneOfEmp; ZoneOfEmp) { }
                column(PODimension; PODimension)
                {

                }
                column(AssetOwnership; AssetOwnership) { }
                column(AuditBy; AuditBy) { }
                column(AuditRemarks; AuditRemarks) { }
                column(AuditDate; AuditDate) { }
                column(PhysicalLocation2; PhysicalLocation2) { }

                //>>Purch Rcpt Line Triggers
                trigger OnPreDataItem()
                begin
                    // Sno := 0;
                    BookValue := 0;
                    Desc2Part1 := '';
                    Desc2Part2 := '';
                    String := '';
                    AssetOwnership := '';
                    AuditBy := '';
                    AuditDate := 0D;
                    AuditRemarks := '';
                    ModelNo := '';
                    DisposedDate := 0D;
                end;

                trigger OnAfterGetRecord()
                var
                    RecDV: Record "Dimension Value";
                begin
                    IF "Purch. Rcpt. Line".Type <> "Purch. Rcpt. Line".Type::"Fixed Asset" then
                        CurrReport.Skip();

                    Sno := Sno + 1;


                    FARec.Reset();
                    FARec.SetRange("No.", "Purch. Rcpt. Line"."No.");
                    IF FARec.FindFirst() then begin
                        FADesc := FARec.Description;
                        FAPostingGroup := FARec."FA Posting Group";
                        FASubClass := FARec."FA Subclass Code";
                        AssetOwnership := FARec."Asset Ownership";
                        ModelNo := FARec."Model No.";
                    end;

                    String := FADesc;
                    Desc2Part1 := SelectStr(1, String);
                    Desc2Part2 := "Description 2";

                    Clear(AssignLocation);
                    Clear(PhysicalLocation);
                    Clear(EmpCodeName);
                    Clear(PODimension);
                    Clear(EmployeeStatus);

                    FAMovementRec.Reset();
                    IF FAMovementRec.FindSet() THEN begin
                        FAMovementRec.SetCurrentKey("Created DataTime");
                        FAMovementRec.Ascending(false);
                        if FAMovementRec.FindFirst then begin
                            FAMovementRec.Reset();
                            FAMovementRec.SetRange("FA No.", "Purch. Rcpt. Line"."No.");
                            IF FAMovementRec.FindSet() then begin
                                AssetCode := FAMovementRec."FA No.";
                                PhysicalLocation := FAMovementRec."To Location";
                                EmpCodeName := FAMovementRec."To Employee";
                                PODimension := FAMovementRec."To Department";
                                FADim := FAMovementRec."From Employee";

                                SerialNo := FAMovementRec."Serial Number";
                                AssignTomovement := FAMovementRec."To Employee";
                                AssignDate := FAMovementRec."Assign Date";
                                AssignLocation := FAMovementRec."To Location";
                                AssigntoDept := FAMovementRec."To Department";
                                //>>Added on 11 02 2025
                                StockStatus := FAMovementRec."Stock Status";



                            end;
                        end;
                    end;




                    FALedgerEntry.Reset();
                    FALedgerEntry.SetRange("FA No.", "Purch. Rcpt. Line"."No.");
                    IF not FALedgerEntry.FindFirst() then
                        ItemStatus := ItemStatus::Disposed
                    else
                        ItemStatus := ItemStatus::Good;


                    FALedgerEntry.Reset();
                    FALedgerEntry.SetRange("FA No.", "Purch. Rcpt. Line"."No.");
                    FALedgerEntry.SetRange("FA Posting Category", FALedgerEntry."FA Posting Category"::Disposal);
                    If FALedgerEntry.FindFirst() then begin
                        DisposedDate := FALedgerEntry."FA Posting Date";
                    end;


                    FALedgerEntry.Reset();
                    FALedgerEntry.SetCurrentKey(SystemModifiedAt);
                    FALedgerEntry.SetRange("FA No.", "Purch. Rcpt. Line"."No.");
                    FALedgerEntry.SetRange("FA Audited", true);
                    If FALedgerEntry.FindFirst() then begin
                        AuditBy := FALedgerEntry."FA Audited By";
                        AuditDate := FALedgerEntry."FA Audited Date";
                        AuditRemarks := FALedgerEntry."FA Remarks";
                    end;



                    Clear(TotalTaxableValue);
                    FALedgerEntry.Reset();
                    FALedgerEntry.SetRange("FA No.", "Purch. Rcpt. Line"."No.");
                    FALedgerEntry.SetRange("FA Posting Type", FALedgerEntry."FA Posting Type"::"Acquisition Cost");
                    FALedgerEntry.SetRange("Part of Book Value", true);
                    FALedgerEntry.SetRange("Document Type", FALedgerEntry."Document Type"::Invoice);
                    If FALedgerEntry.FindFirst() then begin

                        TotalTaxableValue := Format(FALedgerEntry.Amount);

                    end;



                    // //>>PurchaseLine
                    // PurchaseLine.Reset();
                    // PurchaseLine.SetRange("Document No.", "Purch. Rcpt. Line"."Order No.");
                    // PurchaseLine.SetRange("No.", "Purch. Rcpt. Line"."No.");
                    // // PurchaseLine.SetRange("Line No.", "Purch. Rcpt. Line"."Line No.");
                    // If PurchaseLine.FindFirst() then
                    //     TotalTaxableValue := Format(PurchaseLine."Line Amount") + '/' + PurchaseLine."Document No.";


                    // IF TotalTaxableValue <> '' then begin
                    //     RecPLA.Reset();
                    //     RecPLA.SetRange("Document No.", "Purch. Rcpt. Line"."Order No.");
                    //     RecPLA.SetRange("No.", "Purch. Rcpt. Line"."No.");
                    //     If RecPLA.FindFirst() then
                    //         TotalTaxableValue := Format(RecPLA."Line Amount") //+ '/' + RecPLA."Document No.";

                    // end;



                    VINumber := '';
                    Odate := 0D;
                    PPI.Reset();
                    PPI.SetRange("Order No.", "Purch. Rcpt. Header"."Order No.");
                    if PPI.FindFirst() then begin
                        VINumber := PPI."Vendor Invoice No.";
                        Odate := PPI."Order Date";

                    end;


                    RecDV.Reset();
                    // Clear(EmpCodeName);
                    Clear(ZoneOfEmp);
                    // RecDV.SetRange(Code, EmpCodeName);
                    // RecDV.SetFilter("Dimension Code", 'EMPLOYEE');
                    // if RecDV.FindSet() then
                    //     EmpCodeName := RecDV.Name;

                    RecDV.Reset();
                    RecDV.SetRange(Code, FADim);
                    RecDV.SetFilter("Dimension Code", 'EMPLOYEE');
                    if RecDV.FindSet() then
                        ZoneOfEmp := RecDV.Name;

                    // Message(PhysicalLocation);

                    PPI2.Reset();
                    Clear(PhysicalLocation2);
                    PPI2.SetRange("Order No.", "Purch. Rcpt. Header"."Order No.");
                    if PPI2.FindSet() then begin
                        if PhysicalLocation <> '' then
                            PhysicalLocation2 := PhysicalLocation
                        else
                            PhysicalLocation2 := PPI2."Location Code";

                    end;


                    RecFABV.Reset();

                    Clear(BookValue);
                    RecFABV.SetRange("FA No.", "Purch. Rcpt. Line"."No.");
                    IF RecFABV.FindSet() then begin
                        RecFABV.CalcFields("Book Value");
                        BookValue := RecFABV."Book Value";
                    end;



                end;
            }
            //>>Purch Rcpt Hdr Triggers
            trigger OnAfterGetRecord()
            var
                myInt: Integer;
                PPI: Record "Purch. Inv. Header";
            begin
                Vendocode := '';
                VendorName := '';
                PODimension := '';


                PurchaseHeader.Reset();
                PurchaseHeader.SetRange("No.", "Purch. Rcpt. Header"."Order No.");
                IF PurchaseHeader.FindFirst() then begin
                    Vendocode := PurchaseHeader."Buy-from Vendor No.";
                    VendorName := PurchaseHeader."Buy-from Vendor Name";
                    PODimension := PurchaseHeader."Shortcut Dimension 1 Code";
                end else begin

                    PPI.Reset();
                    PPI.SetRange("Order No.", "Purch. Rcpt. Header"."Order No.");
                    IF PPI.FindFirst() then begin
                        Vendocode := PPI."Buy-from Vendor No.";
                        VendorName := PPI."Buy-from Vendor Name";
                        PODimension := PPI."Shortcut Dimension 1 Code";
                    end;
                end;
            end;
        }
    }


    var
        Sno: Integer;
        CompInfo: Record "Company Information";
        Odate: Date;
        Model: Text;
        AuditRemarks: Text;
        PPI2: Record "Purch. Inv. Header";
        PPI: Record "Purch. Inv. Header";
        AssetOwnership: Text[100];
        VINumber: Code[20];
        recFA_Audit_custom: Record FA_Audit_custom_record;
        AuditBy: Text[100];
        Vendocode: Code[20];
        fadepbook: Record 5612;
        AuditDate: Date;
        FAMovementRec: Record "FA Movement";
        PhysicalLocation2: Text;
        FARec: Record "Fixed Asset";
        RecFABV: Record 5612;
        FADesc: text[100];
        FAPostingGroup: Code[20];
        FASubClass: Code[10];
        AssetCode: Code[20];
        ManuFacturer: Text[100];
        ModelNo: Text[250];
        Strlen: Integer;
        SerialNo: Code[20];
        PhysicalLocation: Text[100];
        AssignTomovement: text[100];
        AssignDate: Date;
        StockStatus: Option Issued,"In Stock",Scrap,Disposed,Lost,"Lot & Recovery";
        VendorName: Text[250];
        ZoneOfEmp: Text;
        PurchaseHeader: Record "Purchase Header";
        AssignLocation: text[100];
        AssigntoDept: Text[20];
        FALedgerEntry: Record "FA Ledger Entry";
        ItemStatus: Option "Good","Disposed";
        BookValue: Decimal;
        // Emp: Text[250];
        EmployeeRec: Record Employee;
        EmpCodeName: Text[250];
        EmployeeStatus: Enum "Employee Status";
        PODimension: Code[20];
        PurchaseLine: Record "Purchase Line";
        TotalTaxableValue: Text[250];
        PONumber: Code[20];
        Desc2Part1: Text[40];
        Desc2Part2: Text[250];
        FADim: Text[50];
        String: Text[250];
        DisposedDate: Date;
        I: Integer;
        RecPLA: Record "Purchase Line Archive";

    trigger OnPreReport()
    begin
        CompInfo.get;
    end;
}