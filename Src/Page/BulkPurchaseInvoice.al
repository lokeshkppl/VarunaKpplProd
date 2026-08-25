page 50262 "Bulk Purchase Invoice Data"
{
    PageType = List;
    ApplicationArea = All;
    SourceTable = "Bulk Purchase Invoice Data";
    SourceTableView = sorting("Entry No.");
    UsageCategory = Lists;
    InsertAllowed = true;
    ModifyAllowed = true;
    // DeleteAllowed = false;
    layout
    {
        area(content)
        {
            repeater(General)
            {
               
                field("Vendor Code"; Rec."Vendor Code")
                {
                    ToolTip = 'Specifies the value of the Vendor Code field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the value of the  Posting Date  field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("GL Code"; Rec."GL Code")
                {
                    ToolTip = 'Specifies the value of the  Ship-to Code field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the External Document No. field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the value of the Item No.  field.', Comment = '%';
                    ApplicationArea = All;
                }

                field("Unit Price "; Rec."Unit Price")
                {
                    ToolTip = 'Specifies the value of the Unit Price  field.', Comment = '%';
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Location; Rec.Location)
                {
                    ToolTip = 'Specifies the value of the Location field.', Comment = '%';
                    ApplicationArea = All;
                }
              
                field("GST Group"; Rec."GST Group")
                {
                    ToolTip = 'Specifies the value of the Buy Ship Location field.', Comment = '%';
                    ApplicationArea = All;
                }

                //->KPPL-S-2301217

                field("HSN/SAC Code"; Rec."HSN/SAC Code")
                {
                    ApplicationArea = all;
                }
              
                field("TDS Section"; Rec."TDS Section")
                {
                    ToolTip = 'Specifies the value of the Bin Code field.', Comment = '%';
                    ApplicationArea = All;
                }
              
                field(Processed; Rec.Verified)
                {
                    ToolTip = 'Specifies the value of the Validated field.', Comment = '%';
                    Caption = 'Data Verified';
                    ApplicationArea = All;
                }

                field(Error; Rec.Error)
                {
                    ToolTip = 'Specifies the value of the Error field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Error Message"; Rec."Error Message")
                {
                    ToolTip = 'Specifies the value of the Error Message field.', Comment = '%';
                    ApplicationArea = All;
                }

                field("Purchase Invoice No."; Rec."Purchase Invoice No.")
                {
                    ToolTip = 'Specifies the value of the Sales Order No. field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Purchase Invoice Line No."; Rec."Purchase Invoice Line No.")
                {
                    ToolTip = 'Specifies the value of the Sales Order Line No. field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("PI Created"; Rec."PI Created")
                {
                    ToolTip = 'Specifies the value of the SO Created field.', Comment = '%';
                    ApplicationArea = All;
                }


            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Export)
            {
                Caption = 'Export Template';

                Image = Export;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                //  RunObject = xmlport "Export Sales Cr. Memo";
                trigger OnAction()
                var
                    TempBlob: Codeunit "Temp Blob";
                    INSTR: InStream;
                    Outstr: Text;
                    FileOutStream: OutStream;
                begin
                    TempBlob.CREATEOUTSTREAM(FileOutStream);
                    Xmlport.Export(Xmlport::"Export Purchase Invoice", FileOutStream);
                    TempBlob.CREATEINSTREAM(INSTR);
                    Outstr := 'Export PI Template.csv';
                    DownloadFromStream(INSTR, '', '', '', Outstr);

                end;
            }

            action(Import)
            {
                Caption = 'Import Data';

                Image = Import;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                RunObject = xmlport "Upload PI Data";


                trigger OnAction()
                var
                begin

                    ValidateData;
                    CurrPage.Update();
                end;
            }
            action(Reprocess)
            {
                Caption = 'Ready for Reprocess';
                ApplicationArea = All;
                Image = Replan;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    BulkPI: Record "Bulk Purchase Invoice Data";
                begin
                    CurrPage.SetSelectionFilter(BulkPI);
                    // BulkPI.SetRange(Verified, True);
                    if BulkPI.FindSet() then begin
                        repeat
                            BulkPI.Error := False;
                            BulkPI."Error Message" := '';
                            BulkPI.Modify();
                        until BulkPI.Next() = 0;
                    end;
                    CurrPage.Update();
                end;
            }
            action(CreatePI)
            {
                Caption = 'Purhase Invoice Process';
                ApplicationArea = All;
                Image = Order;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Report "Bulk Purchase Invoice Creation";
            }
        }
    }

    var
        myInt: Integer;

    local procedure ValidateData()
    var
        Qty: Decimal;
        ResponseError: Boolean;
        ErrorMessage: Text;
        Vendor: Record Vendor;
        GLAccount: Record "G/L Account";
        ShipAddress: Record "Ship-to Address";
        Location: Record Location;
        Bin: Record Bin;
        BulkPI: Record "Bulk Purchase Invoice Data";
        Window: Dialog;
        Text001: Label 'Data Validating  #1##########';
        BinMandatory: Boolean;
        PriceList: Record "Price List Line";
        DimValue: Record "Dimension Value";//KPPL-S-2301217
        GenLedSetup: Record "General Ledger Setup";//KPPL-S-2301217
    begin
        Window.OPEN(Text001);
        BulkPI.RESET;
        BulkPI.SetRange(Verified, false);
        BulkPI.SetRange(Error, false);
        BulkPI.SetRange("PI Created", false);
        // BulkPI.SetRange("SO Posted", false);
        if BulkPI.FindSet() then begin
            repeat
                Clear(ErrorMessage);
                Clear(BinMandatory);
                Window.UPDATE(1, BulkPI."Entry No.");

                //Vendor
                if BulkPI."Vendor Code" = '' then
                    ErrorMessage := 'Vendor Code must have a value.;'
                else begin
                    if NOT Vendor.GET(BulkPI."Vendor Code") then
                        ErrorMessage := 'Vendor Code ' + BulkPI."Vendor Code" + ' does not exist.;'
                    else begin
                        // BulkPI."Vendor Price Group" := Vendor."Vendor Price Group";
                        //ShipCode
                        // if BulkPI."Ship-to Code" <> '' then begin
                        //     if NOT ShipAddress.GET(BulkPI."Vendor Code", BulkPI."Ship-to Code") then
                        //         ErrorMessage := 'Ship-to Code ' + BulkPI."Ship-to Code" + ' does not exist for the Vendor ' + BulkPI."Vendor Code" + '.;';
                        // end;
                    end;
                end;

                //Item
                if BulkPI."GL Code" = '' then
                    ErrorMessage := ErrorMessage + 'GL Code must have a value.;'
                else
                    if NOT GLAccount.GET(BulkPI."GL Code") then
                        ErrorMessage := ErrorMessage + 'GL Code ' + BulkPI."GL Code" + ' does not exist.;';

                //LotNo



                //Location
                if BulkPI.Location = '' then
                    ErrorMessage := ErrorMessage + 'Location Code must have a value.;'
                else begin
                    if NOT Location.GET(BulkPI.Location) then
                        ErrorMessage := ErrorMessage + 'Location Code  ' + BulkPI.Location + ' does not exist.;'
                    else begin
                        BinMandatory := Location."Bin Mandatory";
                    end;
                end;

             

                if ErrorMessage <> '' then begin
                    BulkPI.Error := True;
                    BulkPI."Error Message" := CopyStr(ErrorMessage, 1, STRLEN(ErrorMessage) - 1);
                end
                else
                    BulkPI.Verified := True;

                BulkPI.Modify();
            until BulkPI.Next() = 0;
        end;
        Window.Close();
    end;


}