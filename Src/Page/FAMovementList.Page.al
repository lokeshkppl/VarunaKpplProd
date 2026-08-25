page 50024 "FA Movement List"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'FA Movement List';
    PageType = List;
    CardPageId = "FA Movement Card";
    SourceTable = "FA Movement";
    SourceTableView = sorting("Document No.") order(ascending) where("FA Post" = const(false));

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the value of the Document No. field.', Comment = '%';
                }
                field("FA No."; Rec."FA No.")
                {
                    ToolTip = 'Specifies the value of the FA No. field.', Comment = '%';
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
                }
                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = all;
                }
                field("Created DataTime"; Rec."Created DataTime")
                {
                    ApplicationArea = all;
                }
            }
        }
    }
}
