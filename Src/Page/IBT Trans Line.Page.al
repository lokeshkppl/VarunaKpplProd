page 50033 "IBT Trans Line"
{
    ApplicationArea = All;
    Caption = 'IBT Trans Line';
    PageType = ListPart;
    SourceTable = "IBT Trans Line";
    Editable = false;
    AutoSplitKey = true;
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
                field("GL Account Name"; Rec."GL Account Name")
                {
                    ToolTip = 'Specifies the value of the GL Account Name field.', Comment = '%';
                }
                field("GL Account No."; Rec."GL Account No.")
                {
                    ToolTip = 'Specifies the value of the GL Account No. field.', Comment = '%';
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the value of the Line No. field.', Comment = '%';
                }
                // field(Qunatity; Rec.Qunatity)
                // {
                //     ToolTip = 'Specifies the value of the Qunatity field.', Comment = '%';
                // }
                // field("Unit Cost"; Rec."Unit Cost")
                // {
                //     ToolTip = 'Specifies the value of the Unit Cost field.', Comment = '%';
                // }
                field(Amount; Rec.Amount)
                {
                    ToolTip = 'Specifies the value of the Amount field.', Comment = '%';
                }
                //field("HSN Code"; Rec."HSN Code") { ApplicationArea = all; }
                field("CGST %"; Rec."CGST %")
                {
                    ToolTip = 'Specifies the value of the CGST % field.', Comment = '%';
                }
                field("CGST Amount"; Rec."CGST Amount")
                {
                    ToolTip = 'Specifies the value of the CGST Amount field.', Comment = '%';
                }
                field("SGST %"; Rec."SGST %")
                {
                    ToolTip = 'Specifies the value of the SGST % field.', Comment = '%';
                }
                field("SGST Amount"; Rec."SGST Amount")
                {
                    ToolTip = 'Specifies the value of the SGST Amount field.', Comment = '%';
                }
                field("IGST %"; Rec."IGST %")
                {
                    ToolTip = 'Specifies the value of the IGST % field.', Comment = '%';
                }
                field("IGST Amount"; Rec."IGST Amount")
                {
                    ToolTip = 'Specifies the value of the IGST Amount field.', Comment = '%';
                }

            }
        }
    }

}

