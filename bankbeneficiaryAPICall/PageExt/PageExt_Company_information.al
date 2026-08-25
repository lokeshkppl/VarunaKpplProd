pageextension 70001 PageExtCompanyInfo extends "Company Information"
{
    layout
    {
        // Add changes to page layout here
        addafter("Bank Name")
        {

            field("Corp Code"; Rec.corpCode)
            {
                Caption = 'CorpCode';
                ApplicationArea = All;
            }
            field("serviceRequestId"; Rec.serviceRequestId)
            {
                Caption = 'serviceRequestId';
                ApplicationArea = All;
            }
            field("channelId"; Rec.channelId)
            {
                Caption = 'channelId';
                ApplicationArea = All;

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