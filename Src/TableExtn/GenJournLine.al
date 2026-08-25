tableextension 50004 GenJourLineEXT extends "Gen. Journal Line"
{
    fields
    {

        field(50005; "vendor Bank Account No"; Text[30]) { }
        field(50006; "Vendor Ifsc Code"; Text[20]) { }
        field(50007; IBT; Boolean) { }
        field(50008; "IsGen"; Boolean) { }
        field(50058; "Loc Rec"; Code[20]) { }
        field(50059; "Doc Type"; Code[20]) { }
        field(50060; "Division Code"; Code[20]) { }
        field(50061; "Zone Code"; Code[20]) { }
        field(50062; "Vehicle No."; Code[20])
        {
            Caption = 'Vehicle No.';
            TableRelation = "Dimension Value".code where("Dimension Code" = filter('VEHICLE'));
            trigger OnValidate()
            var
                DimMgt: Codeunit DimensionManagement;
                TempDimSetEntry: Record "Dimension Set Entry";
                DimSetEntry: Record "Dimension Set Entry";
                NewDimSetID: Integer;
            begin
                ValidateShortcutDimCode(6, "Vehicle No.");
                // IF "Vehicle No." <> '' THEN BEGIN
                //     TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                //     TempDimSetEntry.SETRANGE("Dimension Code", 'VEHICLE');
                //     IF NOT TempDimSetEntry.FINDFIRST THEN BEGIN
                //         TempDimSetEntry.INIT;
                //         TempDimSetEntry."Dimension Set ID" := Rec."Dimension Set ID";
                //         TempDimSetEntry."Dimension Code" := 'VEHICLE';
                //         TempDimSetEntry.VALIDATE("Dimension Value Code", "Vehicle No.");
                //         TempDimSetEntry.Insert();
                //     END;
                // END else begin
                //     TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                //     TempDimSetEntry.SETRANGE("Dimension Code", 'VEHICLE');
                //     TempDimSetEntry.DeleteAll();
                // end;
                // IF "Vehicle No." <> '' THEN BEGIN
                //     TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                //     TempDimSetEntry.SETRANGE("Dimension Code", 'VEHICLE');
                //     IF NOT TempDimSetEntry.FINDFIRST THEN BEGIN
                //         TempDimSetEntry.INIT;
                //         TempDimSetEntry."Dimension Set ID" := Rec."Dimension Set ID";
                //         TempDimSetEntry."Dimension Code" := 'VEHICLE';
                //         TempDimSetEntry.VALIDATE("Dimension Value Code", "Vehicle No.");
                //         TempDimSetEntry.Insert();
                //     END;
                // END else begin
                //     TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                //     TempDimSetEntry.SETRANGE("Dimension Code", 'VEHICLE');
                //     TempDimSetEntry.DeleteAll();
                // end;


            end;
        }
        field(50063; "Emp Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('EMPLOYEE'),
                                                          Blocked = CONST(false));
            trigger OnValidate()
            var
                DimMgt: Codeunit DimensionManagement;
                TempDimSetEntry: Record "Dimension Set Entry";
                DimSetEntry: Record "Dimension Set Entry";
                NewDimSetID: Integer;
            begin

                IF "Emp Code" <> '' THEN BEGIN
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'EMPLOYEE');
                    IF NOT TempDimSetEntry.FINDFIRST THEN BEGIN
                        TempDimSetEntry.INIT;
                        TempDimSetEntry."Dimension Set ID" := Rec."Dimension Set ID";
                        TempDimSetEntry."Dimension Code" := 'EMPLOYEE';
                        TempDimSetEntry.VALIDATE("Dimension Value Code", "Emp Code");
                        TempDimSetEntry.Insert();
                    END;
                END else begin
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'EMPLOYEE');
                    TempDimSetEntry.DeleteAll();
                end;


            end;

        }
        field(50064; "SECURITY-CUSTOMER"; Code[20])
        {
            TableRelation = "Dimension Value".code where("Dimension Code" = const('SECURITY-CUSTOMER'), Blocked = const(false));
            trigger OnValidate()
            var
                DimMgt: Codeunit DimensionManagement;
                TempDimSetEntry: Record "Dimension Set Entry";
                DimSetEntry: Record "Dimension Set Entry";
                NewDimSetID: Integer;
            begin

                IF "SECURITY-CUSTOMER" <> '' THEN BEGIN
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'SECURITY-CUSTOMER');
                    IF NOT TempDimSetEntry.FINDFIRST THEN BEGIN
                        TempDimSetEntry.INIT;
                        TempDimSetEntry."Dimension Set ID" := Rec."Dimension Set ID";
                        TempDimSetEntry."Dimension Code" := 'SECURITY-CUSTOMER';
                        TempDimSetEntry.VALIDATE("Dimension Value Code", "SECURITY-CUSTOMER");
                        TempDimSetEntry.Insert();
                    END;
                END else begin
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'SECURITY-CUSTOMER');
                    TempDimSetEntry.DeleteAll();
                end;


            end;


        }
        field(50065; "SECURITY-RENT"; Code[20])
        {
            TableRelation = "Dimension Value".code where("Dimension Code" = const('SECURITY-RENT'), Blocked = const(false));
            trigger OnValidate()
            var
                DimMgt: Codeunit DimensionManagement;
                TempDimSetEntry: Record "Dimension Set Entry";
                DimSetEntry: Record "Dimension Set Entry";
                NewDimSetID: Integer;
            begin
                IF "SECURITY-RENT" <> '' THEN BEGIN
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'SECURITY-RENT');
                    IF NOT TempDimSetEntry.FINDFIRST THEN BEGIN
                        TempDimSetEntry.INIT;
                        TempDimSetEntry."Dimension Set ID" := Rec."Dimension Set ID";
                        TempDimSetEntry."Dimension Code" := 'SECURITY-RENT';
                        TempDimSetEntry.VALIDATE("Dimension Value Code", "SECURITY-RENT");
                        TempDimSetEntry.Insert();
                    END;
                END else begin
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'SECURITY-RENT');
                    TempDimSetEntry.DeleteAll();
                end;


            end;

        }
        field(50066; "SECURITY-TELEPHONE"; Code[20])
        {
            TableRelation = "Dimension Value".code where("Dimension Code" = const('SECURITY-TELEPHONE'), Blocked = const(false));
            trigger OnValidate()
            var
                DimMgt: Codeunit DimensionManagement;
                TempDimSetEntry: Record "Dimension Set Entry";
                DimSetEntry: Record "Dimension Set Entry";
                NewDimSetID: Integer;
            begin

                IF "SECURITY-TELEPHONE" <> '' THEN BEGIN
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'SECURITY-TELEPHONE');
                    IF NOT TempDimSetEntry.FINDFIRST THEN BEGIN
                        TempDimSetEntry.INIT;
                        TempDimSetEntry."Dimension Set ID" := Rec."Dimension Set ID";
                        TempDimSetEntry."Dimension Code" := 'SECURITY-TELEPHONE';
                        TempDimSetEntry.VALIDATE("Dimension Value Code", "SECURITY-RENT");
                        TempDimSetEntry.Insert();
                    END;
                END else begin
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'SECURITY-TELEPHONE');
                    TempDimSetEntry.DeleteAll();
                end;


            end;


        }
        field(50067; "SECURITY-OTHERS"; Code[20])
        {
            TableRelation = "Dimension Value".code where("Dimension Code" = const('SECURITY-OTHERS'), Blocked = const(false));
            trigger OnValidate()
            var
                DimMgt: Codeunit DimensionManagement;
                TempDimSetEntry: Record "Dimension Set Entry";
                DimSetEntry: Record "Dimension Set Entry";
                NewDimSetID: Integer;
            begin

                IF "SECURITY-OTHERS" <> '' THEN BEGIN
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'SECURITY-OTHERS');
                    IF NOT TempDimSetEntry.FINDFIRST THEN BEGIN
                        TempDimSetEntry.INIT;
                        TempDimSetEntry."Dimension Set ID" := Rec."Dimension Set ID";
                        TempDimSetEntry."Dimension Code" := 'SECURITY-OTHERS';
                        TempDimSetEntry.VALIDATE("Dimension Value Code", "SECURITY-RENT");
                        TempDimSetEntry.Insert();
                    END;
                END else begin
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'SECURITY-OTHERS');
                    TempDimSetEntry.DeleteAll();
                end;


            end;


        }
        field(50068; "SECURITY-COURT"; Code[20])
        {
            TableRelation = "Dimension Value".code where("Dimension Code" = const('SECURITY-COURT'), Blocked = const(false));
            trigger OnValidate()
            var
                DimMgt: Codeunit DimensionManagement;
                TempDimSetEntry: Record "Dimension Set Entry";
                DimSetEntry: Record "Dimension Set Entry";
                NewDimSetID: Integer;
            begin


                IF "SECURITY-COURT" <> '' THEN BEGIN
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'SECURITY-COURT');
                    IF NOT TempDimSetEntry.FINDFIRST THEN BEGIN
                        TempDimSetEntry.INIT;
                        TempDimSetEntry."Dimension Set ID" := Rec."Dimension Set ID";
                        TempDimSetEntry."Dimension Code" := 'SECURITY-COURT';
                        TempDimSetEntry.VALIDATE("Dimension Value Code", "SECURITY-COURT");
                        TempDimSetEntry.Insert();
                    END;
                END else begin
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'SECURITY-COURT');
                    TempDimSetEntry.DeleteAll();
                end;


            end;


        }
        field(50069; "PREPAID"; Code[20])
        {
            TableRelation = "Dimension Value".code where("Dimension Code" = const('PREPAID'), Blocked = const(false));
            trigger OnValidate()
            var
                DimMgt: Codeunit DimensionManagement;
                TempDimSetEntry: Record "Dimension Set Entry";
                DimSetEntry: Record "Dimension Set Entry";
                NewDimSetID: Integer;
            begin

                IF "PREPAID" <> '' THEN BEGIN
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'PREPAID');
                    IF NOT TempDimSetEntry.FINDFIRST THEN BEGIN
                        TempDimSetEntry.INIT;
                        TempDimSetEntry."Dimension Set ID" := Rec."Dimension Set ID";
                        TempDimSetEntry."Dimension Code" := 'PREPAID';
                        TempDimSetEntry.VALIDATE("Dimension Value Code", "PREPAID");
                        TempDimSetEntry.Insert();
                    END;
                END else begin
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'PREPAID');
                    TempDimSetEntry.DeleteAll();
                end;


            end;


        }
        field(50070; "WIP"; Code[20])
        {
            TableRelation = "Dimension Value".code where("Dimension Code" = const('WIP'), Blocked = const(false));
            trigger OnValidate()
            var
                DimMgt: Codeunit DimensionManagement;
                TempDimSetEntry: Record "Dimension Set Entry";
                DimSetEntry: Record "Dimension Set Entry";
                NewDimSetID: Integer;
            begin

                IF "WIP" <> '' THEN BEGIN
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'WIP');
                    IF NOT TempDimSetEntry.FINDFIRST THEN BEGIN
                        TempDimSetEntry.INIT;
                        TempDimSetEntry."Dimension Set ID" := Rec."Dimension Set ID";
                        TempDimSetEntry."Dimension Code" := 'WIP';
                        TempDimSetEntry.VALIDATE("Dimension Value Code", "WIP");
                        TempDimSetEntry.Insert();
                    END;
                END else begin
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'WIP');
                    TempDimSetEntry.DeleteAll();
                end;


            end;


        }
        field(50071; "FIN-YEAR"; Code[20])
        {
            TableRelation = "Dimension Value".code where("Dimension Code" = const('FIN-YEAR'), Blocked = const(false));
            trigger OnValidate()
            var
                DimMgt: Codeunit DimensionManagement;
                TempDimSetEntry: Record "Dimension Set Entry";
                DimSetEntry: Record "Dimension Set Entry";
                NewDimSetID: Integer;
            begin

                IF "FIN-YEAR" <> '' THEN BEGIN
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'FIN-YEAR');
                    IF NOT TempDimSetEntry.FINDFIRST THEN BEGIN
                        TempDimSetEntry.INIT;
                        TempDimSetEntry."Dimension Set ID" := Rec."Dimension Set ID";
                        TempDimSetEntry."Dimension Code" := 'FIN-YEAR';
                        TempDimSetEntry.VALIDATE("Dimension Value Code", "FIN-YEAR");
                        TempDimSetEntry.Insert();
                    END;
                END else begin
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'FIN-YEAR');
                    TempDimSetEntry.DeleteAll();
                end;


            end;


        }
        field(50072; "FD"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('FD'),
                                                          Blocked = CONST(false));
            trigger OnValidate()
            var
                DimMgt: Codeunit DimensionManagement;
                TempDimSetEntry: Record "Dimension Set Entry";
                DimSetEntry: Record "Dimension Set Entry";
                NewDimSetID: Integer;
            begin

                IF "FD" <> '' THEN BEGIN
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'FD');
                    IF NOT TempDimSetEntry.FINDFIRST THEN BEGIN
                        TempDimSetEntry.INIT;
                        TempDimSetEntry."Dimension Set ID" := Rec."Dimension Set ID";
                        TempDimSetEntry."Dimension Code" := 'FD';
                        TempDimSetEntry.VALIDATE("Dimension Value Code", "FD");
                        TempDimSetEntry.Insert();
                    END;
                END else begin
                    TempDimSetEntry.SETRANGE("Dimension Set ID", Rec."Dimension Set ID");
                    TempDimSetEntry.SETRANGE("Dimension Code", 'FD');
                    TempDimSetEntry.DeleteAll();
                end;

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
                RecDimV: Record "Dimension Value";
                RecDimV1: Record "Dimension Value";
                TemDimSetEnty: Record "Dimension Set Entry" temporary;

                Stg_Vildrivermaster: Record Stg_VIL_Mst_DriverMaster;
                DriverId: Code[20];
                ManualDriverid: Code[20];
            begin
                ValidateShortcutDimCode(5, "Driver Code");
                DriverId := '';
                DriverId := "Driver Code";
                Stg_Vildrivermaster.Reset();
                Stg_Vildrivermaster.SetRange("Driver Id", "Driver Code");
                if Stg_Vildrivermaster.FindFirst() then
                    Rec."Manual Driver Code" := Stg_Vildrivermaster.Manual_Driver_Code;
                if not RecDimV.Get('MANUAL DRIVER', Rec."Manual Driver Code") then begin
                    RecDimV1.Init();
                    RecDimV1.Validate("Dimension Code", 'MANUAL DRIVER');
                    RecDimV1.Insert();
                end;
                if Rec."Manual Driver Code" <> '' then begin
                    DimMan.GetDimensionSet(TemDimSetEnty, Rec."Dimension Set ID");
                    TemDimSetEnty.Init();
                    TemDimSetEnty.Validate("Dimension Code", 'MANUAL DRIVER');
                    TemDimSetEnty.Validate("Dimension Value Code", format(Rec."Manual Driver Code"));
                    TemDimSetEnty.Insert();
                    Rec."Dimension Set ID" := DimMan.GetDimensionSetID(TemDimSetEnty);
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
                RecDimV: Record "Dimension Value";
                RecDimV1: Record "Dimension Value";
            begin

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
        field(60006; "THC No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50000; "Integrated Mst"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Error"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Error Message"; Text[250])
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

    procedure GetNewDimensionSetID(ShortcutDim1: Code[20]; ShortcutDim2: Code[20]; ShortcutDim3: Code[20]): Integer
    var
        DimSetEntry: Record "Dimension Set Entry" temporary;
        DimMgt: Codeunit DimensionManagement;
        NewDimSetID: Integer;
    begin
        // Ensure dimensions are added correctly
        if ShortcutDim1 <> '' then begin
            DimSetEntry.Init();
            DimSetEntry.Validate("Dimension Code", 'PROJECT'); // Ensure correct Dimension Code
            DimSetEntry.Validate("Dimension Value Code", ShortcutDim1);
            DimSetEntry.Insert();
        end;

        if ShortcutDim2 <> '' then begin
            DimSetEntry.Init();
            DimSetEntry.Validate("Dimension Code", 'MONTH'); // Ensure correct Dimension Code
            DimSetEntry.Validate("Dimension Value Code", ShortcutDim2);
            DimSetEntry.Insert();
        end;

        if ShortcutDim3 <> '' then begin
            DimSetEntry.Init();
            DimSetEntry.Validate("Dimension Code", 'DEPARTMENT'); // Ensure correct Dimension Code
            DimSetEntry.Validate("Dimension Value Code", ShortcutDim3);
            DimSetEntry.Insert();
        end;

        // Generate Dimension Set ID
        NewDimSetID := DimMgt.GetDimensionSetID(DimSetEntry);

        if NewDimSetID = 0 then
            Error('Failed to generate a new Dimension Set ID.');

        exit(NewDimSetID);
    end;

    procedure UpdatePurchaseHeaderDimensions(var lGenline: Record "Gen. Journal Line"; DimSetIDP: Integer)
    var
        DimMgt: Codeunit DimensionManagement;
    begin
        if DimSetIDP <> 0 then begin
            DimMgt.UpdateGlobalDimFromDimSetID(lGenline."Dimension Set ID", lGenline."Shortcut Dimension 1 Code", lGenline."Shortcut Dimension 2 Code");
            lGenline.Modify;
        end;
    end;

    local procedure UpdateAllCustomDimensions()
    var
        DimMgt: Codeunit DimensionManagement;
        TempDimSetEntry: Record "Dimension Set Entry" temporary;
        NewDimSetID: Integer;
    begin
        // Load existing dimension set (if any)
        if "Dimension Set ID" <> 0 then
            DimMgt.GetDimensionSet(TempDimSetEntry, "Dimension Set ID");

        // Remove your 7 custom dimensions only
        TempDimSetEntry.SetFilter("Dimension Code",
            'EMPLOYEE|SECURITY-CUSTOMER|SECURITY-RENT|SECURITY-TELEPHONE|SECURITY-OTHERS|SECURITY-COURT|PREPAID|WIP|FIN-YEAR|FD');
        TempDimSetEntry.DeleteAll();
        TempDimSetEntry.Reset();

        // Insert only dimensions that have values
        InsertDimension(TempDimSetEntry, 'EMPLOYEE', "Emp Code");
        InsertDimension(TempDimSetEntry, 'SECURITY-CUSTOMER', "SECURITY-CUSTOMER");
        InsertDimension(TempDimSetEntry, 'SECURITY-RENT', "SECURITY-RENT");
        InsertDimension(TempDimSetEntry, 'SECURITY-TELEPHONE', "SECURITY-TELEPHONE");
        InsertDimension(TempDimSetEntry, 'SECURITY-OTHERS', "SECURITY-OTHERS");
        InsertDimension(TempDimSetEntry, 'SECURITY-COURT', "SECURITY-COURT");
        InsertDimension(TempDimSetEntry, 'PREPAID', "PREPAID");
        InsertDimension(TempDimSetEntry, 'WIP', "WIP");
        InsertDimension(TempDimSetEntry, 'FIN-YEAR', "FIN-YEAR");
        InsertDimension(TempDimSetEntry, 'FD', "FD");
        // Generate NEW dimension set ID
        NewDimSetID := DimMgt.GetDimensionSetID(TempDimSetEntry);

        // Validate to trigger BC standard logic
        Validate("Dimension Set ID", NewDimSetID);
    end;

    local procedure InsertDimension(
        var TempDimSetEntry: Record "Dimension Set Entry" temporary;
        DimCode: Code[20];
        DimValue: Code[20])
    begin
        if DimValue = '' then
            exit;

        TempDimSetEntry.Init();
        TempDimSetEntry."Dimension Code" := DimCode;
        TempDimSetEntry."Dimension Value Code" := DimValue;
        TempDimSetEntry.Insert();
    end;

    var
        myInt: Integer;
        Gl: Record "G/L Entry";
        DefaultDimension: Record "Dimension Set Entry";
        DimensionValue: Record 349;
        DimMgt: Codeunit "DimensionManagement";
        DimEntry: Record "Dimension Set Entry";
        NewDimSetID: Guid;
        DimtreeNode: Record "Dimension Set Tree Node";
        DimMan: Codeunit DimensionManagement;
        TemDimSetEnty: Record "Dimension Set Entry";

}