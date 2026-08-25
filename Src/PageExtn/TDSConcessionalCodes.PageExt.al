pageextension 50095 "TDS Concessional Codes Pageext" extends "TDS Concessional Codes"
{
    layout
    {
        // Add changes to page layout here
        addafter("Certificate No.")
        {
            field("PkTds Id";Rec."PkTds Id")
            {
                ApplicationArea=all;
            }
            field("PAN No";Rec."PAN No")
            {
                ApplicationArea=all;
            }
            field(BusinessVolume;Rec.BusinessVolume)
            {
                ApplicationArea=all;
            }
            field(RateOfTds;Rec.RateOfTds)
            {
                ApplicationArea=ll;
            }
            field(TdsType;Rec.TdsType)
            {
                ApplicationArea=all;
            }
            field(SpecifiedPerson;Rec.SpecifiedPerson)
            {
                ApplicationArea=all;
            }
            field(EntryBy;Rec.EntryBy)
            {
                ApplicationArea=all;
            }
            field(EntryOn;Rec.EntryOn)
            {
                ApplicationArea=all;
            }
            field("Updated By";Rec."Updated By")
            {
                ApplicationArea=all;
            }
            field("Updated On";Rec."Updated On")
            {
                ApplicationArea=all;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}