page 50150 "Inter Branch Cash Transaction"
{
    PageType = Card;
    Caption = 'Inter Branch Cash Transaction';
    // ApplicationArea = All;
    // UsageCategory = Administration;
    SourceTable = CashIBTHeader;
    Editable = true;
    InsertAllowed = true;
    DelayedInsert = true;


    layout
    {
        area(Content)
        {
            group("Transfer Details")
            {
                field(FromLocation; Rec."From Location Code")
                {
                    ApplicationArea = All;
                    TableRelation = Location.Code;
                    Editable = true;
                    trigger OnValidate()
                    var
                        CashIBTHeader: Record CashIBTHeader;
                    begin
                        CashIBTHeader.SetRange("To Location Code", Rec."From Location Code");
                        if CashIBTHeader.FindFirst() then
                            repeat
                                CashIBTHeader.TestField("Payment Released");
                                CashIBTHeader.TestField("Payment Recieved");
                            until CashIBTHeader.Next() = 0;
                    end;
                }
                field(ToLocation; Rec."To Location Code")
                {
                    ApplicationArea = All;
                    TableRelation = Location.Code;
                    Editable = true;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    Editable = true;
                    trigger OnValidate()
                    var
                        GLAccount: Record "G/L Entry";
                        Location: Record Location;
                    begin
                        if Location.Get(Rec."From Location Code") then begin
                            Location.TestField("Petty Cash G/L Account No.");
                            GLAccount.Reset();
                            GLAccount.SetRange("Global Dimension 1 Code", Rec."From Location Code");
                            GLAccount.SetRange("G/L Account No.", Location."Petty Cash G/L Account No.");
                            GLAccount.CalcSums(Amount);
                            if  (GLAccount.Amount < Rec.Amount) then begin
                                Error('Amount is insufficient');
                            end;
                        end;

                    end;
                }
                field("Payment Released"; Rec."Payment Released")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Post Transfer")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                Image = Post;
                trigger OnAction()
                var

                    NewIBT: Record CashIBTHeader;
                    CashIBTHeader: Record CashIBTHeader;
                begin

                    if (Rec."From Location Code" = '') or (Rec."To Location Code" = '') or (Rec.Amount = 0) then
                        Error('Please fill in From Location, To Location, and Amount before posting.');

                    Rec."Payment Released" := true;

                    // Validate same or reverse IBT entries
                    // CashIBTHeader.Reset();
                    // CashIBTHeader.SetRange("Payment Released", true);
                    // CashIBTHeader.SetRange("Payment Recieved", false);
                    // CashIBTHeader.SetRange(Reject, false);
                    // // CashIBTHeader.SetRange("From Location Code", Rec."From Location Code");
                    // // CashIBTHeader.SetRange("To Location Code", Rec."To Location Code");
                    // // Filter for both same and reverse combinations
                    // if CashIBTHeader.FindSet() then
                    //     repeat
                    //         if ((CashIBTHeader."From Location Code" = Rec."From Location Code") and
                    //             (CashIBTHeader."To Location Code" = Rec."To Location Code")) or
                    //            ((CashIBTHeader."From Location Code" = Rec."To Location Code") and
                    //             (CashIBTHeader."To Location Code" = Rec."From Location Code")) then begin
                    //             Error(
                    //                 'An unposted IBT entry already exists between %1 and %2. Please post or reject the previous entry before creating a new one.',
                    //                 CashIBTHeader."From Location Code", CashIBTHeader."To Location Code");
                    //         end;
                    //     until CashIBTHeader.Next() = 0;



                    // CashIBTHeader.Reset();
                    // CashIBTHeader.SetRange("From Location Code", Rec."From Location Code");
                    // CashIBTHeader.SetRange("To Location Code", Rec."To Location Code");
                    // CashIBTHeader.SetRange("Payment Released",true);
                    // CashIBTHeader.SetRange("Payment Recieved",false);
                    // CashIBTHeader.SetRange(Reject,false);
                    // if CashIBTHeader.FindSet() then
                    //     repeat
                    //        // if (CashIBTHeader."Payment Recieved" = false) AND (CashIBTHeader.Reject = false) then
                    //             Error('Entry already exists. Please post the previous entry.');
                    //     until CashIBTHeader.Next() = 0;


                    // rec.Modify();
                    // Rec.Insert(true);


                    // NewIBT.Init();
                    // NewIBT.Insert(true);
                    if Rec.IsTemporary then
                        Rec.Insert()
                    else
                        Rec.Modify();

                    //  Message('Cash IBT entry saved.');

                    // Clear form for new entry
                    Rec.Init();
                    CurrPage.Update(false); // Refresh page with blank state
                    Message('IBT Cash entry saved.');
                    CurrPage.Close();
                end;

            }
        }
    }

    var
        myInt: Integer;
        LastEntryNo: Integer;

    // trigger OnNewRecord(BelowxRec: Boolean)
    // begin
    //     if Rec."Entry No." = 0 then begin
    //         if Rec.FindLast() then
    //             LastEntryNo := Rec."Entry No." + 1
    //         else
    //             LastEntryNo := 1;
    //         Rec."Entry No." := LastEntryNo;
    //     end;
    //     Rec.Init();
    // end;

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        CashIBT: Record CashIBTHeader;
    begin
        if CashIBT.FindLast() then
            Rec."Entry No." := CashIBT."Entry No." + 1
        else
            Rec."Entry No." := 1;
    end;


    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin

    end;
}