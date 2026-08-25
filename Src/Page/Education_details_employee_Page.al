page 60012 "Employee Education Details"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = educationdetailsemployee;

    layout
    {
        area(Content)
        {
            repeater(Details)
            {
                field("Employye ID"; Rec."Employye ID")
                {
                    ApplicationArea = all;
                }
                field("Education Code"; Rec."Education Code")
                {
                    ApplicationArea = all;
                }
                field("Institution Name"; Rec."Institution Name")
                {
                    ApplicationArea = all;
                }
                field("Level of Study"; Rec."Level of Study")
                {
                    ApplicationArea = all;
                }
                field("Field of Study"; Rec."Field of Study")
                {
                    ApplicationArea = all;
                }
                field("Education Category"; Rec."Education Category")
                {
                    ApplicationArea = all;
                }
                field("Gpa Percentage"; Rec."Gpa Percentage")
                {
                    ApplicationArea = all;
                }
                field("Course Type"; Rec."Course Type")
                {
                    ApplicationArea = all;
                }
                field(University; Rec.University)
                {
                    ApplicationArea = all;
                }
                field("Completed by From"; Rec."Completed by From")
                {
                    ApplicationArea = all;
                }
                field("Completed By To"; Rec."Completed By To")
                {
                    ApplicationArea = all;
                }
                field("High Edu Qualification"; Rec."High Edu Qualification")
                {
                    ApplicationArea = all;
                }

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