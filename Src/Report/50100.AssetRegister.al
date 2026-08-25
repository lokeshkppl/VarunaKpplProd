report 50150 "Asset Register"
{
    // UsageCategory = ReportsAndAnalysis;
    // ApplicationArea = All;
    DefaultLayout = RDLC;
    
    RDLCLayout = 'Src/ReportLayout/50100AssetRegister.rdl';
    dataset
    {

        dataitem("Purch. Rcpt. Header"; "Purch. Rcpt. Header")
        {

            column(AssignToComp; CompInfo.Name)
            {

            }
            
            column(Sno;Sno)
            {

            }
            
            column(StoreLocation; CompInfo."Location Code")
            {

            }
            column(VendorName; VendorName)
            {

            }

            column(Order_No_; "Order No.")
            {

            }
            column(Order_Date; "Order Date")
            {

            }
            dataitem("Purch. Rcpt. Line"; "Purch. Rcpt. Line")
            {
                DataItemLink = "Document No." = field("No.");
                DataItemLinkReference = "Purch. Rcpt. Header";
                column(No_; "No.")
                {

                }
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
                column(Desc2Part2; Desc2Part2)
                {

                }
                column(DisposedDate; DisposedDate)
                {

                }
                column(PODimension; PODimension)
                {

                }

                //>>Purch Rcpt Line Triggers
                trigger OnPreDataItem()
                begin
                    Sno := 0;
                    BookValue := 0;
                    Desc2Part1 := '';
                    Desc2Part2 := '';
                    String := '';
                end;

                trigger OnAfterGetRecord()
                begin
                    IF "Purch. Rcpt. Line".Type <> Type::"Fixed Asset" then
                        CurrReport.Skip();
                    Sno := Sno + 1;

                    FARec.Reset();
                    FARec.SetRange("No.", "Purch. Rcpt. Line"."No.");
                    IF FARec.FindFirst() then begin
                        FADesc := FARec.Description;
                        FAPostingGroup := FARec."FA Posting Group";
                        FASubClass := FARec."FA Subclass Code";
                        PhysicalLocation := "Location Code";
                        FADim := FAMovementRec."To Location";

                        // Desc2Part1
                        // Desc2Part1 :=
                    end;
                    String := FADesc;
                    Desc2Part1 := SelectStr(1, String);
                    Desc2Part2 := "Description 2";

                    FAMovementRec.Reset();
                    FAMovementRec.SetRange("FA No.", "Purch. Rcpt. Line"."No.");
                    IF FAMovementRec.FindFirst() then begin
                        AssetCode := FAMovementRec."FA No.";
                        SerialNo := FAMovementRec."Serial Number";
                        AssignTomovement := FAMovementRec."To Employee";
                        AssignDate := FAMovementRec."Assign Date";
                        AssignLocation := FAMovementRec."To Location";
                        AssigntoDept := FAMovementRec."To Department";
                        //>>Added on 11 02 2025
                        StockStatus := FAMovementRec."Stock Status";
                        //<<Added on 11 02 2025
                        EmployeeRec.Reset();
                        EmployeeRec.SetRange("No.", FAMovementRec."To Employee");
                        IF EmployeeRec.FindFirst() then begin
                            EmpCodeName := EmployeeRec."No." + '|' + EmployeeRec.FullName();
                            EmployeeStatus := EmployeeRec.Status;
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
                            BookValue := BookValue + FALedgerEntry.Amount;
                        until FALedgerEntry.Next() = 0;

                    FALedgerEntry.Reset();
                    FALedgerEntry.SetRange("FA No.", "Purch. Rcpt. Line"."No.");
                    FALedgerEntry.SetFilter("FA Posting Type", '%1', FALedgerEntry."FA Posting Type"::"Book Value on Disposal");
                    If FALedgerEntry.FindFirst() then
                        DisposedDate := FALedgerEntry."Posting Date";

                    //>>PurchaseLine
                    PurchaseLine.Reset();
                    PurchaseLine.SetRange("Document No.", "Purch. Rcpt. Line"."Order No.");
                    PurchaseLine.SetRange("No.", "Purch. Rcpt. Line"."No.");
                    If PurchaseLine.FindFirst() then
                        TotalTaxableValue := Format(PurchaseLine."Line Amount") + '/' + PurchaseLine."Document No.";

                        IF TotalTaxableValue<>'' then

                    RecPLA.Reset();
                    RecPLA.SetRange("Document No.", "Purch. Rcpt. Line"."Order No.");
                    RecPLA.SetRange("No.", "Purch. Rcpt. Line"."No.");
                    If RecPLA.FindFirst() then
                        TotalTaxableValue := Format(RecPLA."Line Amount") + '/' + RecPLA."Document No.";


                end;
            }
            //>>Purch Rcpt Hdr Triggers
            trigger OnAfterGetRecord()
            var
                myInt: Integer;
            begin
                PurchaseHeader.Reset();
                PurchaseHeader.SetRange("No.", "Purch. Rcpt. Header"."Order No.");
                IF PurchaseHeader.FindFirst() then begin
                    VendorName := PurchaseHeader."Buy-from Vendor No." + '' + PurchaseHeader."Buy-from Vendor Name";
                    PODimension := PurchaseHeader."Shortcut Dimension 1 Code";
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

        FAMovementRec: Record "FA Movement";
        FARec: Record "Fixed Asset";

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
        RecPLA:Record "Purchase Line Archive";
}