page 50034 "IBT Transaction List"
{
    ApplicationArea = All;
    Caption = 'IBT Transaction List';
    PageType = List;
    SourceTable = "IBT Trans Header";
    CardPageId = "IBT Trans Header";
    UsageCategory = Administration;
    Editable = false;
    SourceTableView = where(IsGen = const(false));
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Dcument No."; Rec."Dcument No.")
                {
                    ToolTip = 'Specifies the value of the Dcument No. field.', Comment = '%';
                }
                // field("Posted Invoice No."; Rec."Posted Invoice No.")
                // {
                //     ToolTip = 'Specifies the value of the Posted Invoice No. field.', Comment = '%';
                // }
                field("Project Code"; Rec."Project Code")
                {
                    ToolTip = 'Specifies the value of the Project Code field.', Comment = '%';
                }
                field("Transfer From"; Rec."Transfer From")
                {
                    ToolTip = 'Specifies the value of the Transfer From field.', Comment = '%';
                }
                field("Transfer To"; Rec."Transfer To")
                {
                    ToolTip = 'Specifies the value of the Transfer To field.', Comment = '%';
                }
                field(Acknowledgment; Rec.Acknowledgment)
                {
                    Editable = true;
                    ApplicationArea = all;
                }
            }
        }
    }
    trigger OnOpenPage()
    begin

    end;
}
