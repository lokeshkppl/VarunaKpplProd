page 50041 "Sub Group- 2"
{
    ApplicationArea = All;
    Caption = 'Sub Group- 2';
    PageType = List;
    SourceTable = 50046;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                }
                field(Description; Rec.Description)
                {
                }
            }
        }
    }
}
