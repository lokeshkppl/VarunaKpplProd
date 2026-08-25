pageextension 50080 GenJournalPageEXT extends "General Journal"
{
    layout
    {
        // Add changes to page layout here
        modify(ShortcutDimCode7)
        {
            ApplicationArea = all;
        }
        modify(ShortcutDimCode8)
        {
            ApplicationArea = all;
        }
        modify("Document No.")
        {
            Editable = IsEditable;
        }
        modify(ShortcutDimCode3)
        {
            ApplicationArea = all;
        }
        modify(ShortcutDimCode4)
        {
            ApplicationArea = all;
        }
        modify(ShortcutDimCode5)
        {
            ApplicationArea = all;
        }
        modify(ShortcutDimCode6)
        {
            ApplicationArea = all;
        }
        addafter("Shortcut Dimension 2 Code")
        {
            field("Division Code"; Rec."Division Code")
            {
                ApplicationArea = all;
            }
            field("Zone Code"; Rec."Zone Code")
            {
                ApplicationArea = all;
            }
            field("Vehicle No."; Rec."Vehicle No.")
            {
                ApplicationArea = all;

                trigger OnValidate()
                var
                //         myInt: Integer;
                //         TempDim: Record "Dimension Set Entry" temporary;
                //         DimMgt: Codeunit DimensionManagement;
                //         NewDimSetID: Integer;
                //         DefaultDimension: Record "Default Dimension";
                begin
                    //         If Rec."Vehicle No." <> '' then begin

                    //             // Add VEHICLE dimension entry
                    //             TempDim.Init();
                    //             TempDim.Validate("Dimension Code", 'VEHICLE');
                    //             TempDim.Validate("Dimension Value Code", Rec."Vehicle No.");
                    //             TempDim."Dimension Set ID" := 0;
                    //             TempDim.Insert();

                    //             // Merge with existing dimensions (if any)
                    //             NewDimSetID := DimMgt.GetDimensionSetID(TempDim);

                    //             // Assign the new Dimension Set ID to the line
                    //             Rec."Dimension Set ID" := NewDimSetID;
                    //         end;
                    ShortcutDimCode[6] := Rec."Vehicle No.";
                end;


            }
            field("Emp Code"; Rec."Emp Code")
            {
                Caption = 'EMPLOYEE';
                ApplicationArea = ALL;
            }
            field("SECURITY-CUSTOMER"; Rec."SECURITY-CUSTOMER")
            {
                ApplicationArea = all;
            }
            field("SECURITY-RENT"; Rec."SECURITY-RENT")
            {
                ApplicationArea = all;
            }
            field("SECURITY-TELEPHONE"; Rec."SECURITY-TELEPHONE")
            {
                ApplicationArea = all;
            }
            field("SECURITY-OTHERS"; Rec."SECURITY-OTHERS")
            {
                ApplicationArea = all;
            }
            field("SECURITY-COURT"; Rec."SECURITY-COURT")
            {
                ApplicationArea = all;
            }
            field(PREPAID; Rec.PREPAID)
            {
                ApplicationArea = all;
            }
            field(WIP; Rec.WIP)
            {
                ApplicationArea = all;
            }
            field("FIN-YEAR"; Rec."FIN-YEAR")
            {
                ApplicationArea = all;
            }
            field(FD; Rec.FD) { ApplicationArea = all; }
            field("Driver Code"; Rec."Driver Code")
            {
                ApplicationArea = all;
                trigger OnValidate()
                begin
                    ShortcutDimCode[7] := Rec."Driver Code";
                end;
            }
            // field("Manual Driver Code"; Rec."Manual Driver Code")
            // {
            //     ApplicationArea = all;
            // }
        }

    }

    actions
    {
        // Add changes to page actions here
        addafter(Dimensions)
        {
            // action("JV Uploader")
            // {
            //     Image = Import;
            //     ApplicationArea = all;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;
            //     RunObject = XMLport 50005;
            //     trigger OnAction()
            //     begin
            //         CurrPage.Update();
            //     end;
            // }
            // action("JV Export")
            // {
            //     Image = Export;
            //     ApplicationArea = all;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;
            //     trigger OnAction()
            //     var
            //         TempBlob: Codeunit "Temp Blob";
            //         INSTR: InStream;
            //         Outstr: Text;
            //         FileOutStream: OutStream;
            //     begin
            //         TempBlob.CREATEOUTSTREAM(FileOutStream);
            //         Xmlport.Export(Xmlport::"Gen Journal Export", FileOutStream);
            //         TempBlob.CREATEINSTREAM(INSTR);
            //         Outstr := 'General Journal.csv';
            //         DownloadFromStream(INSTR, '', '', '', Outstr);

            //     end;
            // }

        }

    }

    var
        myInt: Integer;
        a: Record "Dimension Set Entry";

        IsEditable: Boolean;

    trigger OnAfterGetCurrRecord()
    begin
        if Rec."Journal Batch Name" = 'IBT CASH' then
            IsEditable := false
        else
            IsEditable := true;
    end;

    trigger OnOpenPage()
    var
        DimensionsetTree: Record "Dimension Set Tree Node";
    begin
    end;


}