tableextension 50206 "Purchase header tableExt" extends "Purchase Header"
{
    fields
    {
        // Add changes to table fields here
        // field(50010; "THC Document No."; Code[20])
        // {
        //     TableRelation = "THC Header"."THC No." where("THC No." = field("THC Document No."));
        // }
        // field(50011; "Manual THC No."; Code[50])
        // {
        //     Description = 'D-MSPL-0048_200020_PANKUV_03JAN2020';
        //     TableRelation = "THC Header"."Manual THC No." where("THC No." = field("THC Document No."));
        // }
        modify("Vehicle No.")
        {
            trigger OnAfterValidate()
            var
                DimMgt: Codeunit DimensionManagement;
                TempDimSetEntry: Record "Dimension Set Entry";
                DimSetEntry: Record "Dimension Set Entry";
                NewDimSetID: Integer;
            begin
                if "Dimension Set ID" <> 0 then
                    IF "Vehicle No." <> '' THEN BEGIN
                        TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                        TempDimSetEntry.SETRANGE("Dimension Code", 'VEHICLE');
                        IF NOT TempDimSetEntry.FINDFIRST THEN BEGIN
                            TempDimSetEntry.INIT;
                            TempDimSetEntry."Dimension Set ID" := Rec."Dimension Set ID";
                            TempDimSetEntry."Dimension Code" := 'VEHICLE';
                            TempDimSetEntry.VALIDATE("Dimension Value Code", "Vehicle No.");
                            TempDimSetEntry.Insert();
                        END else begin
                            TempDimSetEntry.VALIDATE("Dimension Value Code", "Vehicle No.");
                            TempDimSetEntry.Modify();
                        end;
                    END else begin
                        TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                        TempDimSetEntry.SETRANGE("Dimension Code", 'VEHICLE');
                        TempDimSetEntry.DeleteAll();
                    end;
            end;
        }
        modify("Shortcut Dimension 1 Code")
        {
            trigger OnAfterValidate()
            var
                Location: Record Location;
                DimensionValue: Record "Dimension Value";
                ZoneID: Integer;
                DivisionID: Integer;
                PL: Record "Purchase Line";
            begin
                if "Location Code" <> '' then begin
                    Location.Get("Location Code");
                    if Location.Zone_ID <> '' then begin
                        Evaluate(ZoneID, Location.Zone_ID);
                        DimensionValue.SetRange("Staging Code", ZoneID);
                        DimensionValue.SetRange("Dimension Code", 'ZONE');
                        if DimensionValue.FindFirst() then
                            Zone := DimensionValue.Code;
                        Validate(Zone);
                    end;
                    if Location."Devision Code" <> '' then begin
                        Evaluate(DivisionID, Location."Devision Code");
                        DimensionValue.SetRange("Staging Code", DivisionID);
                        DimensionValue.SetRange("Dimension Code", 'DIVISION');
                        if DimensionValue.FindFirst() then
                            Division := DimensionValue.Code;
                        Validate(Division);
                    end;
                end;

            end;
        }
        modify("Buy-from Vendor No.")
        {
            trigger OnBeforeValidate()
            var
                vendor: Record Vendor;
            begin
                if vendor.Get("Buy-from Vendor No.") then begin
                    // vendor.TestField("Beneficiary Name");
                    // vendor.TestField("vendor Bank Account No");
                    // vendor.TestField("Vendor Ifsc Code");
                    //vendor.TestField("Ben Vendor Status");alka joshi
                end;
            end;
        }
        field(50012; Type; Text[100])
        {
        }
        field(50020; "Purchase Group"; Code[20])
        {
            DataClassification = ToBeClassified;
            //TableRelation = "Purchase Group";
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3),
                                                          Blocked = const(false));
        }
        field(50025; "Requisition No."; Code[20])
        {

        }

        field(50030; "Vendor Contact"; Text[50])
        {
            Caption = 'Vendor Contact';
            Description = 'MDPL';
        }
        field(50031; "Vendor Phone No."; Text[30])
        {
            Caption = 'Vendor Phone No.';
            Description = 'MDPL';
            ExtendedDatatype = PhoneNo;
        }
        field(50032; "Vendor E-Mail"; Text[80])
        {
            Caption = 'Vendor E-Mail';
            Description = 'MDPL';
            ExtendedDatatype = EMail;
        }
        field(50033; "E-Way Bill Date"; Date)
        {
            DataClassification = ToBeClassified;
            Description = 'MDPL';
        }
        field(50034; "Created By"; Code[50])
        {
            Description = 'MDPL_060323';
            Editable = false;
            TableRelation = "User Setup";
        }
        field(50035; "Modified By"; Code[50])
        {
            Description = 'MDPL_060323';
            Editable = false;
            TableRelation = "User Setup";
        }
        field(50040; "MSME No."; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50045; "MSME"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50046; "Bill Submission Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50047; "Approved By"; Code[50])
        {
            Editable = false;
            TableRelation = "User Setup";
        }
        field(50048; "Department Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3),
                                                          Blocked = const(false));
        }
        field(50050; "Bill Submitted By"; Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = User."User Name";
            Editable = false;
        }
        field(50051; "Bill Receiving Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50052; "Bill Received By"; Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = User."User Name";
            Editable = false;
        }
        field(50053; "Paid Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50054; "Invoice Posting Date"; Date)
        {
            DataClassification = ToBeClassified;
            Caption = 'Vendor Invoice Date';
            trigger OnValidate()
            begin
                if (Rec."Invoice Posting Date" > Rec."Posting Date") and (Rec."Document Date" > Rec."Invoice Posting Date") then
                    Error('Please fill correct date');
            end;
        }
        field(50055; "PR Customer No."; Code[20])
        {
        }
        field(50056; IBT; Boolean)
        {
        }
        field(50058; "Loc Rec"; Code[20]) { }
        field(50059; "Payment Status"; Text[100]) { }
        field(50060; "Doc Type"; Code[30]) { }
        field(50061; "Tracking No."; Integer) { Editable = false; }
        field(50113; Zone; Code[20])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                DimMgt: Codeunit DimensionManagement;
                TempDimSetEntry: Record "Dimension Set Entry";
                DimSetEntry: Record "Dimension Set Entry";
                NewDimSetID: Integer;
            begin
                if "Dimension Set ID" <> 0 then
                    IF Zone <> '' THEN BEGIN
                        TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                        TempDimSetEntry.SETRANGE("Dimension Code", 'ZONE');
                        IF NOT TempDimSetEntry.FINDFIRST THEN BEGIN
                            TempDimSetEntry.INIT;
                            TempDimSetEntry."Dimension Set ID" := Rec."Dimension Set ID";
                            TempDimSetEntry."Dimension Code" := 'ZONE';
                            TempDimSetEntry.VALIDATE("Dimension Value Code", Zone);
                            TempDimSetEntry.Insert();
                        END else begin
                            TempDimSetEntry.VALIDATE("Dimension Value Code", Zone);
                            TempDimSetEntry.Modify();
                        end;
                    END else begin
                        TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                        TempDimSetEntry.SETRANGE("Dimension Code", 'ZONE');
                        TempDimSetEntry.DeleteAll();
                    end;
            end;
        }
        field(50114; Division; Code[20])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                DimMgt: Codeunit DimensionManagement;
                TempDimSetEntry: Record "Dimension Set Entry";
                DimSetEntry: Record "Dimension Set Entry";
                NewDimSetID: Integer;
            begin
                if "Dimension Set ID" <> 0 then
                    IF DIVISION <> '' THEN BEGIN
                        TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                        TempDimSetEntry.SETRANGE("Dimension Code", 'DIVISION');
                        IF NOT TempDimSetEntry.FINDFIRST THEN BEGIN
                            TempDimSetEntry.INIT;
                            TempDimSetEntry."Dimension Set ID" := Rec."Dimension Set ID";
                            TempDimSetEntry."Dimension Code" := 'DIVISION';
                            TempDimSetEntry.VALIDATE("Dimension Value Code", DIVISION);
                            TempDimSetEntry.Insert();
                        END else begin
                            TempDimSetEntry.VALIDATE("Dimension Value Code", DIVISION);
                            TempDimSetEntry.Modify();
                        end;
                    END else begin
                        TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                        TempDimSetEntry.SETRANGE("Dimension Code", 'DIVISION');
                        TempDimSetEntry.DeleteAll();
                    end;
            end;
        }
        field(50115; "Created By Uploader"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(60000; "Driver Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('DRIVER'),
                                                          Blocked = CONST(false));
            trigger OnValidate()
            var
                DimMgt: Codeunit DimensionManagement;
                TempDimSetEntry: Record "Dimension Set Entry";
                DimSetEntry: Record "Dimension Set Entry";
                NewDimSetID: Integer;
            begin
                IF "Driver Code" <> '' THEN BEGIN
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'DRIVER');
                    IF NOT TempDimSetEntry.FINDFIRST THEN BEGIN
                        TempDimSetEntry.INIT;
                        TempDimSetEntry."Dimension Set ID" := Rec."Dimension Set ID";
                        TempDimSetEntry."Dimension Code" := 'DRIVER';
                        TempDimSetEntry.VALIDATE("Dimension Value Code", "Driver Code");
                        TempDimSetEntry.Insert();
                    END;
                END else begin
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'DRIVER');
                    TempDimSetEntry.DeleteAll();
                end;
            end;
        }
        field(60001; "Manual Driver Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('MANUAL DRIVER'),
                                                          Blocked = CONST(false));
            trigger OnValidate()
            var
                DimMgt: Codeunit DimensionManagement;
                TempDimSetEntry: Record "Dimension Set Entry";
                DimSetEntry: Record "Dimension Set Entry";
                NewDimSetID: Integer;
            begin
                IF "Driver Code" <> '' THEN BEGIN
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'MANUAL DRIVER');
                    IF NOT TempDimSetEntry.FINDFIRST THEN BEGIN
                        TempDimSetEntry.INIT;
                        TempDimSetEntry."Dimension Set ID" := Rec."Dimension Set ID";
                        TempDimSetEntry."Dimension Code" := 'MANUAL DRIVER';
                        TempDimSetEntry.VALIDATE("Dimension Value Code", "Manual Driver Code");
                        TempDimSetEntry.Insert();
                    END;
                END else begin
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'MANUAL DRIVER');
                    TempDimSetEntry.DeleteAll();
                end;
            end;
        }
        field(50000; "Integrated Mst"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(60002; "Error"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(60003; "Error Message"; Text[250])
        {
            DataClassification = ToBeClassified;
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
    procedure GetPR()
    var
        l_recDocHeader: Record "Purchase Requisition Header";
        l_recDocLine: Record "Purchase Requisition Line";
        l_recPurchLine: Record 39;
        l_intLineNo: Integer;
        l_recDocDim: Record 480;
        l_recDimEntrySet: Record 480;
        l_cduDimMgt: Codeunit 408;
        BaseCodeunit: COdeunit EventSubscriber;
        PurReqline: Page 50268;
    begin
        l_recPurchLine.RESET;
        l_recPurchLine.SETRANGE("Document Type", "Document Type");
        l_recPurchLine.SETRANGE("Document No.", "No.");
        IF l_recPurchLine.FINDLAST THEN
            l_intLineNo := l_recPurchLine."Line No."
        ELSE
            l_intLineNo := 0;

        l_recDocLine.RESET;
        l_recDocLine.SETRANGE("Vendor No.", "Buy-from Vendor No.");
        l_recDocLine.SETRANGE(Status, l_recDocLine.Status::Released);
        IF "Buy-from Vendor No." <> '' THEN
            l_recDocLine.SETRANGE("Vendor No.", "Buy-from Vendor No.");

        PurReqline.SetTableView(l_recDocLine);
        PurReqline.LookupMode := true;
        PurReqline.SetRecord(l_recDocLine);
        IF PurReqline.RunModal() = Action::LookupOK then BEGIN
            PurReqline.SetSelectionFilter(l_recDocLine);
            l_recDocLine.SetRange("Status", l_recDocLine."Status"::Released);
            REPEAT
                l_intLineNo += 10000;
                l_recPurchLine.INIT;
                l_recPurchLine."Document Type" := "Document Type";
                l_recPurchLine."Document No." := "No.";
                l_recPurchLine."Line No." := l_intLineNo;

                CASE l_recDocLine.Type OF
                    l_recDocLine.Type::"Charge (Item)":
                        l_recPurchLine.VALIDATE(Type, l_recPurchLine.Type::"Charge (Item)");
                    l_recDocLine.Type::"G/L Account":
                        l_recPurchLine.VALIDATE(Type, l_recPurchLine.Type::"G/L Account");
                    l_recDocLine.Type::"Fixed Asset":
                        l_recPurchLine.VALIDATE(Type, l_recPurchLine.Type::"Fixed Asset");
                //->KPPL-WO-2300101 // AB 240226
                // l_recDocLine.Type::"Item":
                //     l_recPurchLine.VALIDATE(Type, l_recPurchLine.Type::Item);
                //<-KPPL-WO-2300101
                END;

                l_recPurchLine.VALIDATE("No.", l_recDocLine."No.");
                l_recPurchLine.VALIDATE(Quantity, l_recDocLine.Quantity);
                l_recPurchLine.VALIDATE("Direct Unit Cost", l_recDocLine."Unit Cost (LCY)");
                l_recPurchLine.Description := l_recDocLine.Description;
                l_recPurchLine."Description 2" := l_recDocLine."Description 2";
                l_recPurchLine.INSERT(TRUE);
                l_recPurchLine.MODIFY(TRUE);
            UNTIL l_recDocLine.NEXT = 0;
        END;
    END;

    var
        myInt: Integer;

    trigger OnInsert()
    var
    begin
        "Created By" := UserId;
        "Invoice Posting Date" := WorkDate();

        if "Document Type" = "Document Type"::Order then
            Error('Manual creation of Purchase Orders is not allowed.');
    end;


    trigger OnModify()
    begin
        "Modified By" := UserId;
    end;
}