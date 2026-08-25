page 50224 "Customer Group"
{
    ApplicationArea = All;
    Caption = 'Customer Group';
    PageType = List;
    SourceTable = "Customer Group";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Active; Rec.Active)
                {
                    ToolTip = 'Specifies the value of the Active field.', Comment = '%';
                }
                field("Date & Time"; Rec."Date & Time")
                {
                    ToolTip = 'Specifies the value of the Date & Time field.', Comment = '%';
                }
                field("Group Code"; Rec."Group Code")
                {
                    ToolTip = 'Specifies the value of the Group Code field.', Comment = '%';
                }
                field("Group ID"; Rec."Group ID")
                {
                    ToolTip = 'Specifies the value of the Group ID field.', Comment = '%';
                }
                field("Group Name"; Rec."Group Name")
                {
                    ToolTip = 'Specifies the value of the Group Name field.', Comment = '%';
                }
                field("Is Main Group"; Rec."Is Main Group")
                {
                    ToolTip = 'Specifies the value of the Is Main Group field.', Comment = '%';
                }
                field("Main Grp Code"; Rec."Main Grp Code")
                {
                    ToolTip = 'Specifies the value of the Main Grp Code field.', Comment = '%';
                }
                field("User ID"; Rec."User ID")
                {
                    ToolTip = 'Specifies the value of the User ID field.', Comment = '%';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Process Entry")
            {
                Image = Process;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                var
                    Integration: Codeunit "Staning Table Data Process";
                begin
                    
                end;
            }
        }
    }
}

