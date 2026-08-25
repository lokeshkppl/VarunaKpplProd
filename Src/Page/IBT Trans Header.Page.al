page 50032 "IBT Trans Header"
{
    ApplicationArea = All;
    Caption = 'IBT Transaction';
    PageType = Card;
    SourceTable = "IBT Trans Header";
    SourceTableView = where(IsGen = const(false));

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Dcument No."; Rec."Dcument No.")
                {
                    ToolTip = 'Specifies the value of the Dcument No. field.', Comment = '%';
                    Editable = false;
                }
                // field("Posted Invoice No."; Rec."Posted Invoice No.")
                // {
                //     ToolTip = 'Specifies the value of the Posted Invoice No. field.', Comment = '%';
                //     Editable = false;
                // }
                field("Project Code"; Rec."Project Code")
                {
                    ToolTip = 'Specifies the value of the Project Code field.', Comment = '%';
                    Editable = false;
                }
                field("Transfer From"; Rec."Transfer From")
                {
                    ToolTip = 'Specifies the value of the Transfer From field.', Comment = '%';
                    Editable = false;
                }
                field("Transfer To"; Rec."Transfer To")
                {
                    ToolTip = 'Specifies the value of the Transfer To field.', Comment = '%';
                    Editable = false;
                }
                //  field("Vendor No."; Rec."Vendor No.") { ApplicationArea = all; }
                field("Posting Date"; Rec."Posting Date") { ApplicationArea = all; Editable = false; }
            }
            field(Acknowledgment; Rec.Acknowledgment)
            {
                Editable = true;
                ApplicationArea = all;
            }
            part("IBT Trans Line"; "IBT Trans Line")
            {
                SubPageLink = "Dcument No." = field("Dcument No.");
            }
        }

    }
    actions
    {

        area(processing)
        {
            action(PostIBTTransaction)
            {
                Caption = 'Post';
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;
                trigger OnAction()
                var
                    IBTPosting: Codeunit "IBT Trans. Posting";
                begin
                    IBTPosting.PostIBTTransaction(Rec);
                end;
            }
        }
    }
    // trigger OnOpenPage()
    // var
    //     PurchInvHeader: Record "Purch. Inv. Header";
    //     PurchInvLine: Record "Purch. Inv. Line";
    //     TransHeader: Record "IBT Trans Header";
    //     TransLine: Record "IBT Trans Line";
    //     HeaderID: Code[20];
    // begin
    //     PurchInvHeader.Reset();
    //     PurchInvHeader.SetRange(IBT, true);
    //     if PurchInvHeader.FindSet() then begin
    //         repeat
    //             // 2. Check if the transaction already exists
    //             TransHeader.Reset();
    //             TransHeader.SetRange("Dcument No.", PurchInvHeader."No.");
    //             if not TransHeader.FindFirst() then begin
    //                 // 3. Insert into Trans Header
    //                 TransHeader.Init();
    //                 TransHeader.Validate("Dcument No.", PurchInvHeader."Pre-Assigned No.");
    //                 TransHeader.Validate("Posted Invoice No.", PurchInvHeader."No.");
    //                 TransHeader.Validate("Posting Date", PurchInvHeader."Posting Date");
    //                 TransHeader.Validate("Transfer From", PurchInvHeader."Location Code");
    //                 TransHeader.Validate("Transfer To", PurchInvHeader."Loc Rec");
    //                 TransHeader.Validate("Project Code", PurchInvHeader."Shortcut Dimension 1 Code");
    //                 TransHeader.Insert();
    //             end;
    //             HeaderID := TransHeader."Dcument No."; // Store Header ID for Lines

    //             Clear(CGSTVal);
    //             Clear(IGSTVal);
    //             Clear(SGSTVal);

    //             GSTLedgerEntry.Reset;
    //             GSTLedgerEntry.SetCurrentkey("Document No.", "Posting Date");
    //             GSTLedgerEntry.SetRange("Document No.", PurchInvHeader."No.");
    //             GSTLedgerEntry.SetRange("Entry Type", GSTLedgerEntry."entry type"::"Initial Entry");
    //             if GSTLedgerEntry.FindSet then
    //                 repeat
    //                     if GSTLedgerEntry."GST Component Code" = 'CGST' then
    //                         CGSTVal += Abs(GSTLedgerEntry."GST Amount");
    //                     // GstPer:=GSTLedgerEntry.
    //                     if ((GSTLedgerEntry."GST Component Code" = 'SGST') or (GSTLedgerEntry."GST Component Code" = 'UTGST')) then
    //                         SGSTVal += Abs(GSTLedgerEntry."GST Amount");
    //                     if GSTLedgerEntry."GST Component Code" = 'IGST' then
    //                         IGSTVal += Abs(GSTLedgerEntry."GST Amount");
    //                 until GSTLedgerEntry.Next = 0;


    //             Clear(IGSTPer);
    //             Clear(CGSTPer);
    //             Clear(SGSTPer);
    //             DetailedGSTLedgerEntry.Reset;
    //             DetailedGSTLedgerEntry.SetRange("Document No.", PurchInvHeader."No.");
    //             DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."entry type"::"Initial Entry");
    //             if DetailedGSTLedgerEntry.FindSet then
    //                 repeat
    //                     if DetailedGSTLedgerEntry."GST Component Code" = 'CGST' then
    //                         CGSTPer := DetailedGSTLedgerEntry."GST %";
    //                     if ((DetailedGSTLedgerEntry."GST Component Code" = 'SGST') or (DetailedGSTLedgerEntry."GST Component Code" = 'UTGST')) then
    //                         SGSTPer := DetailedGSTLedgerEntry."GST %";
    //                     if DetailedGSTLedgerEntry."GST Component Code" = 'IGST' then
    //                         IGSTPer := DetailedGSTLedgerEntry."GST %";
    //                 until DetailedGSTLedgerEntry.Next = 0;
    //             // Mpower Amit ++

    //             // Ensure unique line number for the document
    //             TransLine.Reset();
    //             TransLine.SetRange("Dcument No.", HeaderID);
    //             if TransLine.FindLast() then
    //                 varLineNo := TransLine."Line No." + 10000
    //             else
    //                 varLineNo := 10000;
    //             // 4. Insert related Purchase Invoice Lines into Trans Line
    //             PurchInvLine.Reset();
    //             PurchInvLine.SetRange("Document No.", PurchInvHeader."No.");
    //             if PurchInvLine.FindSet() then begin
    //                 repeat
    //                     TransLine.Init();
    //                     TransLine."Dcument No." := HeaderID;
    //                     TransLine."Line No." := varLineNo + 10000;
    //                     TransLine.Validate("GL Account No.", PurchInvLine."No.");
    //                     TransLine.Validate("GL Account Name", PurchInvLine.Description);
    //                     TransLine.Validate("Line No.", PurchInvLine."Line No.");
    //                     TransLine.Validate(Qunatity, PurchInvLine.Quantity);
    //                     TransLine.Validate("Unit Cost", PurchInvLine."Direct Unit Cost");
    //                     TransLine.Validate(Amount, PurchInvLine.Amount);
    //                     TransLine.Validate("IGST %", IGSTPer);
    //                     TransLine.Validate("CGST %", CGSTPer);
    //                     TransLine.Validate("SGST %", SGSTPer);
    //                     TransLine.Validate("IGST Amount", IGSTVal);
    //                     TransLine.Validate("CGST Amount", CGSTVal);
    //                     TransLine.Validate("SGST Amount", SGSTVal);
    //                     TransLine.Insert();
    //                 until PurchInvLine.Next() = 0;
    //             end;
    //         until PurchInvHeader.Next() = 0;
    //     end;
    // end;

    var
        GSTLedgerEntry: Record "GST Ledger Entry";
        SGSTVal: Decimal;
        CGSTVal: Decimal;
        IGSTVal: Decimal;
        CGSTPer: Decimal;
        SGSTPer: Decimal;
        IGSTPer: Decimal;
        DetailedGSTLedgerEntry: Record "Detailed GST Ledger Entry";
        varLineNo: Integer;
}
