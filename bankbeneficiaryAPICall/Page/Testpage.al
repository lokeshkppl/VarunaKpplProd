page 70003 "API Response Page test"
{
    PageType = List;
    ApplicationArea = All;
    SaveValues = true;
    UsageCategory = Lists;
    SourceTable = "API Repsonse Record";
    InsertAllowed = false;
    DeleteAllowed = true;

    layout
    {
        area(Content)
        {
            repeater(Bene)
            {
                field("S No."; Rec."S No.")
                {
                    ApplicationArea = all;
                    Caption = 'SNo.';

                }
                field(BeneCode; Rec."Benecode")
                {
                    ApplicationArea = all;
                    Caption = 'BeneCode';

                }
                field("Response Type"; Rec."Response Type")
                {
                    ApplicationArea = all;


                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = all;

                }

                field(RequestUUID; Rec."RequestUUID")
                {
                    ApplicationArea = all;

                    Caption = 'RequestUUID';
                }

                field(ChannelId; Rec."ChannelId")
                {
                    ApplicationArea = all;

                    Caption = 'ChannelId';
                }
                field(CorpCode; Rec."CorpCode")
                {
                    ApplicationArea = all;

                    Caption = 'CorpCode';
                }
                field(Status; Rec."Status")
                {
                    ApplicationArea = all;

                    Caption = 'Status';
                }
                field(ErrorMessage; Rec.ErrorMessage)
                {
                    ApplicationArea = all;

                    Caption = 'ErrorMessage';
                }

                field(Checksum; Rec."checksum")
                {
                    ApplicationArea = all;

                    Caption = 'Checksum';
                }
                field(getstatusutrNo; Rec.getstatusutrNo)
                {
                    ApplicationArea = all;

                    Caption = 'UTRNo.';
                }

                field(GetStatusCRN; Rec.GetStatusCRN)
                {
                    ApplicationArea = all;

                    Caption = 'GetStatusCRN.';
                }
            }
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

    var
        myInt: Integer;
        s:Report 1306;
}