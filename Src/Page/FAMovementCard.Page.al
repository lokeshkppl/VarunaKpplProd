page 50023 "FA Movement Card"
{
    ApplicationArea = All;
    //UsageCategory = Administration;
    Caption = 'FA Movement Card';
    PageType = Card;
    SourceTable = "FA Movement";
    RefreshOnActivate = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the value of the Document No. field.', Comment = '%';
                }
                field("FA No."; Rec."FA No.")
                {
                    ToolTip = 'Specifies the value of the FA No. field.', Comment = '%';
                    trigger OnValidate()
                    begin

                    end;
                }
                field("FA Description"; Rec."FA Description")
                {
                    ApplicationArea = all;
                }
                field("TransacƟon Type"; Rec."Transaction Type")
                {
                    ToolTip = 'Specifies the value of the TransacƟon Type field.', Comment = '%';
                }
                field("From Department"; Rec."From Department")
                {
                    ToolTip = 'Specifies the value of the From Department field.', Comment = '%';
                }
                field("From Employee"; Rec."From Employee")
                {
                    ToolTip = 'Specifies the value of the From Employee field.', Comment = '%';
                }
                field("From LocaƟon"; Rec."From Location")
                {
                    ToolTip = 'Specifies the value of the From LocaƟon field.', Comment = '%';
                }
                field("From Project"; Rec."From Project")
                {
                    ToolTip = 'Specifies the value of the From Project field.', Comment = '%';
                }
                field("Serial Number"; Rec."Serial Number")
                {
                    ToolTip = 'Specifies the value of the Serial Number field.', Comment = '%';
                }
                field("Assign Date"; Rec."Assign Date")
                {
                    ToolTip = 'Specifies the value of the Assign Date field.', Comment = '%';
                }

                field("To Department"; Rec."To Department")
                {
                    ToolTip = 'Specifies the value of the To Department field.', Comment = '%';
                }
                field("To Employee"; Rec."To Employee")
                {
                    ToolTip = 'Specifies the value of the To Employee field.', Comment = '%';
                }
                field("To LocaƟon"; Rec."To Location")
                {
                    ToolTip = 'Specifies the value of the To LocaƟon field.', Comment = '%';
                }
                field("To Project"; Rec."To Project")
                {
                    ToolTip = 'Specifies the value of the To Project field.', Comment = '%';
                }

                field("Transfer Date"; Rec."Transfer Date")
                {
                    ToolTip = 'Specifies the value of the Transfer Date field.', Comment = '%';
                }
                field("Book Value"; Rec."Book Value")
                {
                    ToolTip = 'Specifies the value of the Book Value field.', Comment = '%';
                    Editable = false;
                }
                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = all;
                }
                field("Created DataTime"; Rec."Created DataTime")
                {
                    ApplicationArea = all;
                }
                field("Stock Status"; Rec."Stock Status") { ApplicationArea = all; }
                field("Item Status"; Rec."Item Status")
                {
                    ApplicationArea = all;
                }
            }
        }
    }
    actions
    {
        area(Creation)
        {
            action("Post FA Ledger")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                Image = Post;
                trigger OnAction()
                begin

                    if not Confirm('Do you want to Post FA', false) then
                        exit;
                    Rec."FA Post" := true;
                    POSTFAMovement();
                    Message('FA movement Post Sucessfully');
                end;
            }
        }
    }
    procedure POSTFAMovement()
    var
        Rec_FALedger: Record "FA Movement";
        Rec_FAMovementLedger: Record "FA Movement Ledger";
    begin

        Rec_FAMovementLedger.Init();
        Rec_FAMovementLedger.TransferFields(Rec);
        Rec_FAMovementLedger."Unique Id" := Format(CreateGuid());
        Rec_FAMovementLedger.Insert(true);

    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
        FASetup: Record "FA Setup";
    begin

        if Rec."Document No." = '' then begin
            FASetup.Get();
            FASetup.TestField("FA Movement No.");
            NoSeriesMgt.InitSeries(FASetup."FA Movement No.", xRec."Document No.", 0D, rec."Document No.", FASetup."FA Movement No.");
        end;
        rec."Created By" := UserId;
        Rec."Created DataTime" := CurrentDateTime;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
        FASetup: Record "FA Setup";
    begin

        if Rec."Document No." = '' then begin
            FASetup.Get();
            FASetup.TestField("FA Movement No.");
            NoSeriesMgt.InitSeries(FASetup."FA Movement No.", xRec."Document No.", 0D, rec."Document No.", FASetup."FA Movement No.");
        end;
        Rec."Created By" := UserId;
        Rec."Created DataTime" := CurrentDateTime;
    end;


    trigger OnOpenPage()
    begin
        Rec."Created By" := UserId;
        Rec."Created DataTime" := CurrentDateTime;
    end;
}
