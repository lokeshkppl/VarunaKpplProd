table 50023 "FA Movement"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Document No."; Code[20])
        {

            trigger OnValidate()
            var
            begin
                if "Document No." <> xRec."Document No." then begin
                    FASetup.Get();
                    NoSeriesMgt.TestManual(FASetup."FA Movement No.");
                end;
            end;
        }
        field(2; "FA No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Fixed Asset"."No.";
            trigger OnValidate()
            var
                Rec_FixedAsset: Record "FA Depreciation Book";
                Rec_FA: Record "Fixed Asset";
            begin
                Rec_FixedAsset.Reset();
                Rec_FixedAsset.SetRange("FA No.", "FA No.");
                if Rec_FixedAsset.FindFirst() then begin
                    Rec_FixedAsset.CalcFields("Book Value");
                    Rec.Validate("Book Value", Rec_FixedAsset."Book Value");
                end;
                Rec_FA.Reset();
                Rec_FA.SetRange("No.", "FA No.");
                if Rec_FA.FindFirst() then
                    Validate("FA Description", Rec_FA.Description);
            end;

        }

        field(3; "Serial Number"; Code[20]) { }
        field(4; "Transaction Type"; Option)
        {
            OptionMembers = " ","Assign","Transfer";
            trigger OnValidate()
            var
                FAMovementLedger: Record "FA Movement Ledger";
            begin
                if "Transaction Type" = "Transaction Type"::Transfer then begin
                    FAMovementLedger.Reset();
                    FAMovementLedger.SetRange("FA No.", "FA No.");
                    FAMovementLedger.Ascending(false);
                    if FAMovementLedger.FindFirst() then begin

                        Rec.Validate("From Department", FAMovementLedger."To Department");
                        Rec.Validate("From Employee", FAMovementLedger."To Employee");
                        Rec.Validate("From Location", FAMovementLedger."To Location");
                        Rec.Validate("From Project", FAMovementLedger."To Project");
                        Rec.Validate("Assign Date", FAMovementLedger."Assign Date");
                        "Transfer Date" := Today;
                    end;
                end;
                if "Transaction Type" = "Transaction Type"::Assign then
                    "Assign Date" := Today;

            end;
        }
        field(5; "Transfer Date"; Date) { }
        field(6; "Assign Date"; Date) { }
        field(7; "From Location"; Code[20]) { TableRelation = Location.Code; }
        field(8; "From Department"; Code[20]) { TableRelation = "Dimension Value".Code where("Dimension Code" = const('DEPARTMENT')); }
        field(9; "From Employee"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Dimension Code" = const('EMPLOYEE'));
        }
        field(10; "From Project"; Code[20]) { TableRelation = "Dimension Value".Code where("Dimension Code" = const('PROJECT')); }
        field(11; "To Location"; Code[20]) { TableRelation = Location.Code; }
        field(12; "To Department"; Code[20]) { TableRelation = "Dimension Value".Code where("Dimension Code" = const('DEPARTMENT')); }
        field(13; "To Employee"; Code[20]) { TableRelation = "Dimension Value".Code where("Dimension Code" = const('EMPLOYEE')); }
        field(14; "To Project"; Code[20]) { TableRelation = "Dimension Value".Code where("Dimension Code" = const('PROJECT')); }
        field(15; "Book Value"; Integer) { }
        field(16; "Created By"; Code[50]) { }
        field(17; "Created DataTime"; DateTime) { }
        field(18; "Modified By"; Code[50]) { }
        field(19; "Modified DataTime"; DateTime) { }
        field(20; "FA Post"; Boolean) { }
        field(22; "Stock Status"; Option)
        {
            OptionMembers = Issued,"In Stock",Scrap,Disposed,Lost,"Lot & Recovery";

        }
        field(23; "Item Status"; Option)
        {
            OptionMembers = " ",Good,Defective;
        }
        field(24; "FA Description"; Text[250]) { }
    }

    keys
    {
        key(Key1; "Document No.", "FA No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
        fixedAsset: Record "Fixed Asset";

    // trigger OnInsert()
    // var

    // begin
    //     if "Document No." = '' then begin
    //         FASetup.Get();
    //         FASetup.TestField("FA Movement No.");
    //         NoSeriesMgt.InitSeries(FASetup."FA Movement No.", xRec."Document No.", 0D, "Document No.", FASetup."FA Movement No.");
    //     end;
    //     "Created By" := UserId;
    //     "Created DataTime" := CurrentDateTime;
    // end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;



    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
        FASetup: Record "FA Setup";
}