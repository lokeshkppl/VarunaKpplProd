page 50040 "Sub Group- 1"
{
    ApplicationArea = All;
    Caption = 'Sub Group- 1';
    PageType = List;
    SourceTable = 50045;
    UsageCategory = Lists;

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
                field("Sub Class"; Rec."Sub Class") { ApplicationArea = all; }
            }
        }
    }
    actions
    {
        area(Creation)
        {
            action(SubClass2)
            {
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                Caption = 'Sub Class- 2';
                RunObject = page "Sub Group- 2";
                RunPageLink = "Parent Code" = field(Code);
            }
        }
    }
}
