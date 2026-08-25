report 50300 "Audit History"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    //RDLCLayout = './rdlc/50100AssetRegiste.rdl';
    RDLCLayout = 'AssetRegister.rdl';
    dataset
    {

        dataitem("Purch. Rcpt. Header"; "Purch. Rcpt. Header")
        {


            column(AssignToComp; CompInfo.Name)
            {

            }
            column(WarrantyCard; WarrantyCard)
            {

            }
            column(WarrantyDate; WarrantyDate) { }
            column(DisposedAMount; DisposedAMount) { }



            column(StoreLocation; CompInfo."Location Code")
            {

            }
            column(VendorName; "Buy-from Vendor Name")
            {

            }
            column(VendorCode; "Buy-from Vendor No.")
            {

            }


            column(Order_No_; "Order No.") { }

            column(Order_Date; "Order Date") { }
            column(VenInvoiceNO; VenInvoiceNO) { }
            column(VenInvoiceDate; format(VenInvoiceDate)) { }

            dataitem("Purch. Rcpt. Line"; "Purch. Rcpt. Line")
            {
                DataItemLink = "Document No." = field("No.");
                DataItemLinkReference = "Purch. Rcpt. Header";
                RequestFilterFields = Type, "No.";
                column(No_; "No.")
                {

                }
                column(FASubClass; FASubClass)
                {

                }
                column(Description; Description)
                {

                }
                column(Location_CodePR; PhysicalLocation2) { }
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
                column(ZoneOfEmp; ZoneOfEmp)
                {

                }
                column(AssignToEMPName; AssignToEMPName)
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
                column(AuditBy; AuditBy) { }
                column(AuditDate; AuditDate) { }
                column(Desc2Part1; Desc2Part1)
                {

                }
                column(Desc2Part2; Desc2Part2)
                {

                }
                column(DisposedDate; DisposedDate)
                {

                }
                column(PODimension; PODimension)
                {

                }
                column(Sno; Sno)
                {

                }
                column(AssetOwnership; AssetOwnership) { }



                //>>Purch Rcpt Line Triggers
                trigger OnPreDataItem()
                begin


                end;

                trigger OnAfterGetRecord()
                begin


                    IF "Purch. Rcpt. Line".Type <> Type::"Fixed Asset" then
                        CurrReport.Skip();

                    Sno += 1;


                    FARec.Reset();
                    Clear(WarrantyCard);
                    Clear(WarrantyDate);
                    Clear(SerialNo);
                    Clear(Desc2Part2);
                    Clear(FADesc);
                    Clear(FAPostingGroup);
                    Clear(AssignTomovement);
                    Clear(FASubClass);
                    Clear(WarrantyCard);
                    Clear(WarrantyDate);
                    Clear(WarrantyDate);
                    Clear(SerialNo);
                    Clear(Desc2Part2);
                    Clear(AssetOwnership);
                    // BookValue := 0;
                    Desc2Part1 := '';
                    Desc2Part2 := '';
                    String := '';
                    AuditBy := '';
                    AuditDate := 0D;
                    AssignDate := 0D;
                    AssignLocation := '';
                    clear(StockStatus);
                    AssigntoDept := '';



                    FARec.SetRange("No.", "Purch. Rcpt. Line"."No.");
                    IF FARec.FindSet() then begin

                        FADesc := FARec.Description;
                        FAPostingGroup := FARec."FA Posting Group";
                        FASubClass := FARec."FA Subclass Code";
                        //PhysicalLocation := "Location Code";
                        //FADim := FAMovementRec."To Location";
                        WarrantyCard := FARec."Warranty No.";
                        WarrantyDate := FARec."Warranty Date";
                        SerialNo := FARec."Serial No.";
                        Desc2Part2 := FARec."Model No.";
                        AssetOwnership := FARec."Asset Ownership";


                        // Desc2Part1
                        // Desc2Part1 :=
                    end;
                    String := FADesc;
                    Desc2Part1 := SelectStr(1, String);
                    //Desc2Part2 := "Description 2";

                    FAMovementRec.Reset();
                    FAMovementRec.SetRange("FA No.", "Purch. Rcpt. Line"."No.");
                    IF FAMovementRec.FindFirst() then begin
                        AssetCode := FAMovementRec."FA No.";
                        //SerialNo := FAMovementRec."Serial Number";
                        AssignTomovement := FAMovementRec."To Employee";
                        AssignDate := FAMovementRec."Assign Date";
                        AssignLocation := FAMovementRec."To Location";
                        AssigntoDept := FAMovementRec."To Department";
                        //>>Added on 11 02 2025
                        StockStatus := FAMovementRec."Stock Status";
                        //<<Added on 11 02 2025
                        EmployeeRec.Reset();
                        Clear(EmpCodeName);

                        EmployeeRec.SetRange("No.", AssignTomovement);
                        IF EmployeeRec.FindSet() then begin
                            //EmpCodeName := EmployeeRec."No." + '|' + EmployeeRec.FullName();
                            //EmployeeStatus := EmployeeRec.Status;
                            // EmployeeStatus.stoc
                            // StockStatus

                        end;
                        // StockStatus:= FAMovementRec.stockStatus
                        // FAMovementRec.zoneofemp
                    end;
                    //>>
                    // String := "Description 2";
                    // ModelNo:= CopyStr("Description 2",'')
                    FALedgerEntry.Reset();
                    FALedgerEntry.SetRange("FA No.", "Purch. Rcpt. Line"."No.");
                    IF not FALedgerEntry.FindFirst() then
                        ItemStatus := ItemStatus::Disposed
                    else
                        ItemStatus := ItemStatus::Good;

                    FALedgerEntry.Reset();
                    FALedgerEntry.SetRange("FA No.", "Purch. Rcpt. Line"."No.");
                    IF FALedgerEntry.FindSet() then
                        repeat
                        //BookValue := BookValue + FALedgerEntry.Amount;
                        until FALedgerEntry.Next() = 0;


                    FALedgerEntry.Reset();
                    FALedgerEntry.SetCurrentKey(SystemModifiedAt);
                    FALedgerEntry.SetRange("FA No.", "Purch. Rcpt. Line"."No.");
                    FALedgerEntry.SetFilter("FA Posting Type", '%1', FALedgerEntry."FA Posting Type"::"Book Value on Disposal");
                    If FALedgerEntry.FindFirst() then begin
                        DisposedDate := FALedgerEntry."Posting Date";
                        DisposedAMount := FALedgerEntry.Amount;
                        AuditBy := FALedgerEntry."FA Audited By";
                        AuditDate := FALedgerEntry."FA Audited Date";
                    end;






                    //>>PurchaseLine
                    Clear(TotalTaxableValue);
                    PurchaseLine.Reset();
                    RecPLA.Reset();
                    PurchaseLine.Reset();
                    PurchaseLine.SetRange("Document No.", "Purch. Rcpt. Line"."Order No.");
                    PurchaseLine.SetRange("No.", "Purch. Rcpt. Line"."No.");
                    If PurchaseLine.FindFirst() then
                        TotalTaxableValue := Format(PurchaseLine."Line Amount");//+ '/' + PurchaseLine."Document No.";

                    IF TotalTaxableValue <> '' then
                        RecPLA.Reset();
                    RecPLA.SetRange("Document No.", "Purch. Rcpt. Line"."Order No.");
                    RecPLA.SetRange("No.", "Purch. Rcpt. Line"."No.");
                    If RecPLA.FindFirst() then
                        TotalTaxableValue := Format(RecPLA."Line Amount"); //+ '/' + RecPLA."Document No.";


                    Clear(VenInvoiceDate);
                    Clear(DocNO);
                    Clear(VenInvoiceNO);



                    PPI.Reset();
                    PPI.SetRange("Order No.", "Purch. Rcpt. Header"."Order No.");
                    if PPI.FindSet() then begin
                        VenInvoiceNO := PPI."Vendor Invoice No.";
                        VenInvoiceDate := PPI."Invoice Posting Date";




                    end;

                    Clear(AssignLocation);
                    Clear(PhysicalLocation);
                    Clear(EmpCodeName);
                    Clear(PODimension);
                    Clear(EmployeeStatus);
                    RecFAMovement.Reset();
                    IF RecFAMovement.FindSet() THEN begin

                        RecFAMovement.SetCurrentKey("Created DataTime");
                        RecFAMovement.Ascending(false);
                        if RecFAMovement.FindFirst then begin
                            RecFAMovement.Reset();
                            RecFAMovement.SetRange("FA No.", "Purch. Rcpt. Line"."No.");
                            IF RecFAMovement.FindSet() then begin
                                AssignLocation := RecFAMovement."From Location";
                                PhysicalLocation := RecFAMovement."To Location";
                                EmpCodeName := RecFAMovement."To Employee";
                                PODimension := RecFAMovement."To Department";
                                FADim := RecFAMovement."From Employee";
                            end;
                        end;
                    end;
                    RecDV.Reset();
                    Clear(AssignToEMPName);
                    Clear(ZoneOfEmp);
                    RecDV.SetRange(Code, EmpCodeName);
                    RecDV.SetFilter("Dimension Code", 'EMPLOYEE');
                    if RecDV.FindSet() then
                        AssignToEMPName := RecDV.Name;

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



                    IF EmpCodeName <> '' then
                        EmployeeStatus := 'Active';
                    RecFABV.Reset();

                    Clear(BookValue);
                    RecFABV.SetRange("FA No.", "Purch. Rcpt. Line"."No.");
                    IF RecFABV.FindSet() then
                        RecFABV.CalcFields("Book Value");
                    BookValue := RecFABV."Book Value";









                end;
            }
            //>>Purch Rcpt Hdr Triggers
            trigger OnAfterGetRecord()
            var
                myInt: Integer;
            begin
                PurchaseHeader.Reset();
                Clear(VendorName);
                Clear(VendorCode);
                PurchaseHeader.SetRange("No.", "Purch. Rcpt. Header"."Order No.");
                IF PurchaseHeader.FindFirst() then begin
                    VendorName := PurchaseHeader."Buy-from Vendor Name";
                    VendorCode := PurchaseHeader."Buy-from Vendor No."
                    // PODimension := PurchaseHeader."Shortcut Dimension 1 Code";
                end;
            end;

            trigger OnPreDataItem()
            begin
                CompInfo.get;
            end;

        }

    }

    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                group(GroupName)
                {

                }
            }
        }

        actions
        {
            area(processing)
            {
                action(LayoutName)
                {

                }
            }
        }
    }

    var
        Sno: Integer;
        CompInfo: Record "Company Information";
        RecFAMovement: Record "FA Movement Ledger";

        AuditDate: Date;
        FAMovementRec: Record "FA Movement";
        FARec: Record "Fixed Asset";
        WarrantyCard: code[100];
        WarrantyDate: Date;

        FADesc: text[100];
        FAPostingGroup: Code[20];
        FASubClass: Code[10];
        AssetCode: Code[20];
        ManuFacturer: Text[100];
        ModelNo: Text[250];

        Strlen: Integer;

        SerialNo: Code[20];
        PhysicalLocation: Text[100];
        PhysicalLocation2: Text[100];

        AssignTomovement: text[100];
        AssignDate: Date;
        StockStatus: Option Issued,"In Stock",Scrap,Disposed,Lost,"Lot & Recovery";
        VendorName: Text[250];
        AuditBy: Text[100];
        VendorCode: Code[30];
        PurchaseHeader: Record "Purchase Header";
        AssignLocation: text[100];
        AssigntoDept: Text[20];
        FALedgerEntry: Record "FA Ledger Entry";
        ItemStatus: Option "Good","Disposed";
        BookValue: Decimal;
        // Emp: Text[250];
        EmployeeRec: Record Employee;
        EmpCodeName: Text[250];
        EmployeeStatus: Text;
        PODimension: Code[20];
        PurchaseLine: Record "Purchase Line";
        AssetOwnership: Text[100];
        TotalTaxableValue: Text[250];
        PONumber: Code[20];
        Desc2Part1: Text[40];
        Desc2Part2: Text[250];
        FADim: Text[50];
        String: Text[250];
        DisposedDate: Date;
        I: Integer;
        RecPLA: Record "Purchase Line Archive";
        DisposedAMount: Decimal;
        PPI: Record "Purch. Inv. Header";
        PPI2: Record "Purch. Inv. Header";
        RecPIL: Record "Purch. Inv. Line";
        VenInvoiceDate: Date;
        VenInvoiceNO: Code[50];
        DocNO: CODE[20];
        RecFABV: Record 5612;
        RecDV: Record "Dimension Value";
        AssignToEMPName: Text[100];
        ZoneOfEmp: Text[100];
}