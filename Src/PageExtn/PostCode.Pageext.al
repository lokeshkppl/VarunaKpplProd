pageextension 50011 PostCodeExt extends "Post Codes"
{
    layout
    {
        // Add changes to page layout here
        addafter(County)

        {
            field(Pinid; Rec.Pinid)
            {
                ApplicationArea = all;
            }
            field(StateId; Rec.StateId)
            {
                ApplicationArea = all;
            }
            field("State Name"; Rec."State Name")
            {
                ApplicationArea = all;
            }
            field(SubCityID; Rec.SubCityID) { ApplicationArea = all; Visible = false; }

            field("City ID"; Rec."City ID") { ApplicationArea = all; Visible = false; }
            field(Branch; Rec.Branch) { ApplicationArea = all; Visible = false; }
            field("Cluster ID"; Rec."Cluster ID")
            {
                ApplicationArea = all;
                Visible = false;
            }
            field("Fleet City ID"; Rec."Fleet City ID")
            {
                ApplicationArea = all;
                Visible = false;
            }
            field("Sub Cluster Id"; Rec."Sub Cluster Id")
            {
                ApplicationArea = all;
                Visible = false;
            }
            field(Region; Rec.Region)
            {
                ApplicationArea = all;
                Visible = false;
            }


        }
    }

    actions
    {
    }
}


