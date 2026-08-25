page 50036 DimensionSetEntry
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Dimension Set Entry";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Dimension Set ID"; Rec."Dimension Set ID")
                {

                }
                field(SystemCreatedAt; Rec.SystemCreatedAt) { }
            }
        }
        area(Factboxes)
        {

        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {

                trigger OnAction()
                begin

                end;
            }
        }
    }
}