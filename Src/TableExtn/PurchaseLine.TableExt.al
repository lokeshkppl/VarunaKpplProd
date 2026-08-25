tableextension 50208 "Purchase Line TableExt" extends "Purchase Line"
{
    fields
    {
        // Add changes to table fields here
        modify("Insurance No.")
        {
            trigger OnBeforeValidate()
            var
                PurchLineRec: Record "Purchase Line";
                PostedPurchLine: Record "Purch. Inv. Line";
                FiscalYearStart: Date;
                FiscalYearEnd: Date;
                AccountingPeriod: Record "Accounting Period";
                Insurence: Record Insurance;
                GLAccount: Record "G/L Account";
            begin
                // Check only if Type is G/L Account
                if Type <> Type::"G/L Account" then
                    exit;
                if GLAccount.Get("No.") and not GLAccount."Insurance Gl" then
                    Error('GL Account is not used in Insurance GL');// Comment by AB
                // Initialize a filter on current document and G/L Account No.
                // PurchLineRec.Reset();
                // PurchLineRec.SetRange("Document Type", "Document Type");
                // PurchLineRec.SetRange("Document No.", "Document No.");
                // PurchLineRec.SetRange(Type, Type::"G/L Account");
                // PurchLineRec.SetRange("Insurance No.", "Insurance No.");
                // PurchLineRec.SetFilter("Line No.", '<>%1', "Line No."); // Exclude current line
                // if PurchLineRec.FindFirst() then
                //     Error('The Insurance No. %1 is already used on another line in this document.', "Insurance No.");
                PurchLineRec.Reset();
                PurchLineRec.SetRange("Insurance No.", "Insurance No.");
                PurchLineRec.SetFilter("Document No.", '<>%1', "Document No."); // Exclude current document
                PurchLineRec.SetFilter("Document Type", '%1', "Document Type"); // Optional: limit to same type (e.g., Invoice)

                if PurchLineRec.FindFirst() then
                    Error('Insurance Code "%1" already exists in another purchase document (%2). Each insurance must be unique per document.',
                         "Insurance No.", PurchLineRec."Document No.");

                // Search for duplicate in posted purchase lines
                if Insurence.Get(Rec."Insurance No.") then;
                PostedPurchLine.Reset();
                PostedPurchLine.SetRange("Insurance No.", "Insurance No.");
                //PostedPurchLine.SetRange("Posting Date", FiscalYearStart, FiscalYearEnd);
                if PostedPurchLine.FindFirst() and (Insurence."Expiration Date" > Today) then
                    Error('Insurance Code "%1" has already been used in posted purchase document %2 within the same financial year.',
                          "Insurance No.", PostedPurchLine."Document No.");
                if Insurence.Get("Insurance No.") then begin
                    Insurence.TestField("Vehicle No");
                    Rec.Validate("Vehicle No.", Insurence."Vehicle No");
                end;
            end;

        }
        modify("No.")
        {
            trigger OnAfterValidate()
            var
                FA: Record "Fixed Asset";
                FADepreceationBook: Record "FA Depreciation Book";
            begin
                if Type = Type::"Fixed Asset" then begin
                    FA.Get("No.");
                    FADepreceationBook.SetRange("FA No.", FA."No.");
                    if FADepreceationBook.FindFirst() then begin
                        FADepreceationBook.TestField("Depreciation Book Code");
                        FADepreceationBook.TestField("Depreciation Method");
                        FADepreceationBook.TestField("FA Posting Group");
                        FADepreceationBook.TestField("Declining-Balance %");
                    end else
                        Error('FA Depreciation Book does not exist');
                    "FA Sub Class 1" := FA."FA Sub Class 1";
                    "FA Sub Class 2" := FA."FA Sub Class 2";
                    "Asset Old No." := FA."Asset Old No.";
                    "Asset Old Description" := FA."Asset Old Description";
                end;
            end;
        }
        modify("GST Group Code")
        {
            trigger OnBeforeValidate()
            var
                PurchaseHeader: Record "Purchase Header";
            begin
                if PurchaseHeader.Get(Rec."Document Type", Rec."Document No.") and (PurchaseHeader.status = PurchaseHeader.status::Released) and ("GST Group Code" <> '') then
                    Error('Document %1 already released', rec."Document No.");
            end;
        }
        modify("HSN/SAC Code")
        {
            trigger OnBeforeValidate()
            var
                PurchaseHeader: Record "Purchase Header";
            begin
                if PurchaseHeader.Get(Rec."Document Type", Rec."Document No.") and (PurchaseHeader.status = PurchaseHeader.status::Released) and ("HSN/SAC Code" <> '') then
                    Error('Document %1 already released', rec."Document No.");
            end;
        }
        field(50503; "Reimbursable"; Option)
        {
            OptionMembers = " ",,Yes,No;
        }

        field(50504; "Shortcut Dimension 3 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3),
                                                          Blocked = const(false));
            Caption = 'Department Code';
        }
        // field(50048; "Department Code"; Code[20])
        // {
        //     TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3),
        //                                                   Blocked = const(false));
        // }
        field(50008; "IsGen"; Boolean) { }
        field(50058; "Loc Rec"; Code[20]) { }
        modify("Direct Unit Cost")
        {
            trigger OnAfterValidate()
            var
                PurSetup: Record "Purchases & Payables Setup";
            begin
                if Rec.Type = Rec.Type::"Fixed Asset" then begin
                    PurSetup.Get;
                    Rec."Salvage Value" := -(Rec."Line Amount" * PurSetup."Salvage Value") / 100;
                end;
            end;
        }
        field(50059; "Doc Type"; Code[20]) { }
        field(50060; "Vehicle No."; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Dimension Code" = const('VEHICLE'),
                                                           Blocked = const(false));
            trigger OnValidate()
            var
                PurchLineRec: Record "Purchase Line";
                PostedPurchLine: Record "Purch. Inv. Line";
                DefaultDimension: Record "Dimension Set Entry";
                DimensionValue: Record 349;
                PurchaseLine: Record "Purchase Line";
                DimMgt: Codeunit "DimensionManagement";
                NewDimSetID: Integer;
                DimValue: Record "Dimension Value";
                TempDimSetEntry: Record "Dimension Set Entry" temporary;
                VehicleDimCode: Code[20];
                VehicleNoCode: Code[20];
            begin
                Rec.TestField("Vehicle No.");
                // Check only if Type is G/L Account
                if Type <> Type::"G/L Account" then
                    exit;

                // Initialize a filter on current document and G/L Account No.
                // PurchLineRec.Reset();// Comment by AB 100725
                // PurchLineRec.SetRange("Document Type", "Document Type");
                // PurchLineRec.SetRange("Document No.", "Document No.");
                // PurchLineRec.SetRange(Type, Type::"G/L Account");
                // PurchLineRec.SetRange("Vehicle No.", "Vehicle No.");
                // PurchLineRec.SetFilter("Line No.", '<>%1', "Line No."); // Exclude current line
                // if PurchLineRec.FindFirst() then
                //     Error('The Vehicle No. %1 is already used on another line in this document.', "Vehicle No.");

                PurchLineRec.Reset();
                PurchLineRec.SetRange("Vehicle No.", "Vehicle No.");
                PurchLineRec.SetFilter("Document No.", '<>%1', "Document No."); // Exclude current document
                PurchLineRec.SetFilter("Document Type", '%1', "Document Type"); // Optional: limit to same type (e.g., Invoice)

                if PurchLineRec.FindFirst() then
                    Error('Vehicle No. "%1" already exists in another purchase document (%2). Each Vehicle must be unique per document.',
                         "Vehicle No.", PurchLineRec."Document No.");

                PostedPurchLine.Reset();
                PostedPurchLine.SetRange("Insurance No.", "Insurance No.");
                PostedPurchLine.SetRange("Vehicle No.", "Vehicle No.");

                if PostedPurchLine.FindSet() then
                    repeat
                        Error('Insurance Code "%1",Vehicle No. "%2" has already been used in posted purchase document %2 within the same financial year.',
                              "Insurance No.", "Vehicle No.", PostedPurchLine."Document No.");
                    until PostedPurchLine.Next() = 0;

                //Update dimemsion set entry
                // PurchaseLine.SetRange("Document Type", Rec."Document Type");
                // PurchaseLine.SetRange("Document No.", Rec."Document No.");
                // if PurchaseLine.FindSet() then begin
                //     repeat
                //         if PurchaseLine."Dimension Set ID" <> 0 then begin
                //             DefaultDimension.Reset();
                //             DefaultDimension.SetRange("Dimension Set ID", PurchaseLine."Dimension Set ID");
                //             DefaultDimension.SetRange("Dimension Code", 'VEHICLE');

                //             if not DefaultDimension.FindFirst() then begin
                //                 DefaultDimension.Init();
                //                 if DimensionValue.Get('VEHICLE', PurchaseLine."Vehicle No.") then; // Safe check
                //                 DefaultDimension."Dimension Code" := 'VEHICLE';
                //                 DefaultDimension."Dimension Value Code" := PurchaseLine."Vehicle No.";
                //                 DefaultDimension."Dimension Value Name" := DimensionValue.Name;
                //                 DefaultDimension."Dimension Set ID" := PurchaseLine."Dimension Set ID";
                //                 DefaultDimension.Insert(true);
                //             end else begin
                //                 if DimensionValue.Get('VEHICLE', PurchaseLine."Vehicle No.") then;
                //                 DefaultDimension."Dimension Value Code" := PurchaseLine."Vehicle No.";
                //                 DefaultDimension."Dimension Value Name" := DimensionValue.Name;
                //                 DefaultDimension.Modify(true);
                //             end;
                //         end;
                //     until PurchaseLine.Next() = 0;
                // end;
                VehicleDimCode := 'VEHICLE';

                // Filter lines for current document
                // PurchaseLine.SetRange("Document Type", Rec."Document Type");
                // PurchaseLine.SetRange("Document No.", Rec."Document No.");

                // if PurchaseLine.FindSet() then begin
                //     repeat
                if Rec."Dimension Set ID" <> 0 then begin
                    DefaultDimension.Reset();
                    DefaultDimension.SetRange("Dimension Set ID", Rec."Dimension Set ID");
                    DefaultDimension.SetRange("Dimension Code", 'VEHICLE');

                    if not DefaultDimension.FindFirst() then begin
                        DefaultDimension.Init();
                        if DimensionValue.Get('VEHICLE', Rec."Vehicle No.") then; // Safe check
                        DefaultDimension."Dimension Set ID" := Rec."Dimension Set ID";
                        DefaultDimension."Dimension Code" := 'VEHICLE';
                        DefaultDimension.Validate("Dimension Value Code", Rec."Vehicle No.");
                        DefaultDimension.Insert(true);
                    end else begin
                        if DimensionValue.Get('VEHICLE', Rec."Vehicle No.") then;
                        DefaultDimension.Validate("Dimension Value Code", Rec."Vehicle No.");
                        DefaultDimension.Modify(true);
                    end;

                    // TempDimSetEntry.Reset();
                    // TempDimSetEntry.DeleteAll();

                    // // Load existing dimensions into temp table
                    // // DimMgt.GetDimensionSet(TempDimSetEntry, Rec."Dimension Set ID");

                    // // Remove existing VEHICLE dimension
                    // if TempDimSetEntry.Get(VehicleDimCode) then
                    //     TempDimSetEntry.Delete();

                    // // Convert Vehicle No. (Integer) to Code[20]
                    // VehicleNoCode := Format(Rec."Vehicle No.");

                    // // Add VEHICLE dimension
                    // if DimensionValue.Get(VehicleDimCode, VehicleNoCode) then begin
                    //     TempDimSetEntry.Init();
                    //     TempDimSetEntry."Dimension Code" := VehicleDimCode;
                    //     TempDimSetEntry."Dimension Value Code" := VehicleNoCode;
                    //     TempDimSetEntry."Dimension Value Name" := DimensionValue.Name;
                    //     TempDimSetEntry.Insert();
                    // end;

                    // // Comment by AB
                    // // Generate new Dimension Set ID and update the line
                    // // NewDimSetID := DimMgt.GetDimensionSetID(TempDimSetEntry);

                    // // if PurchaseLine."Dimension Set ID" <> NewDimSetID then begin
                    // //     PurchaseLine."Dimension Set ID" := NewDimSetID;
                    // //     PurchaseLine.Modify(true);
                    // // end;
                end;
                // until PurchaseLine.Next() = 0;
            end;
            // end;

        }
        field(50113; Zone; Code[20])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                ValidateShortcutDimCode(8, Zone);
            end;
        }
        field(50114; Division; Code[20])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                ValidateShortcutDimCode(7, Division);
            end;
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
        field(60002; "FA Sub Class 1"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(60003; "FA Sub Class 2"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(60004; "Asset Old No."; Code[20])
        {
        }
        field(60005; "Asset Old Description"; text[50])
        {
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
    procedure UpdateVehicleDimensionForLines(DocumentType: Enum "Purchase Document Type"; DocumentNo: Code[20])
    var
        PurchaseLine: Record "Purchase Line";
        TempDimSetEntry: Record "Dimension Set Entry" temporary;
        DimensionValue: Record "Dimension Value";
        DimMgt: Codeunit "DimensionManagement";
        NewDimSetID: Integer;
        VehicleDimCode: Code[20];
        VehicleNoCode: Code[20];
    begin
        VehicleDimCode := 'VEHICLE';

        PurchaseLine.SetRange("Document Type", DocumentType);
        PurchaseLine.SetRange("Document No.", DocumentNo);

        if PurchaseLine.FindSet() then
            repeat
                // Clear temporary table and load existing dimensions
                TempDimSetEntry.Reset();
                TempDimSetEntry.DeleteAll();
                DimMgt.GetDimensionSet(TempDimSetEntry, PurchaseLine."Dimension Set ID");

                // Remove existing VEHICLE dimension
                if TempDimSetEntry.Get(VehicleDimCode) then
                    TempDimSetEntry.Delete();

                // Convert Vehicle No. from Integer to Code
                VehicleNoCode := Format(PurchaseLine."Vehicle No.");

                // Add VEHICLE dimension only if valid
                if VehicleNoCode <> '' then begin
                    if DimensionValue.Get(VehicleDimCode, VehicleNoCode) then begin
                        TempDimSetEntry.Init();
                        TempDimSetEntry."Dimension Code" := VehicleDimCode;
                        TempDimSetEntry."Dimension Value Code" := VehicleNoCode;
                        TempDimSetEntry."Dimension Value Name" := DimensionValue.Name;
                        TempDimSetEntry.Insert();
                    end;
                end;

                // Generate new Dimension Set ID
                NewDimSetID := DimMgt.GetDimensionSetID(TempDimSetEntry);

                // Apply it back to the line
                if PurchaseLine."Dimension Set ID" <> NewDimSetID then begin
                    PurchaseLine."Dimension Set ID" := NewDimSetID;
                    PurchaseLine.Modify(true);
                end;
            until PurchaseLine.Next() = 0;
    end;

    var
        myInt: Integer;
}