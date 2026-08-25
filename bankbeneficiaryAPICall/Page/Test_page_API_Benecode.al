page 70001 testpage2
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = Vendor;
    Permissions = tabledata "API Repsonse Record" = rimd;

    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                field("No."; Rec."No.")
                {

                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(jsontest)
            {

                trigger OnAction()
                var
                    BeneEnquiryCodeunit: Codeunit BeneEnquiryCodeunit;
                    getstatusCodeunit: Codeunit "Get Status API Codeunit";
                    NewUiid: Text;
                    benecode: Code[20];
                    APIResponseTable: record "API Repsonse Record";
                    FundtransferAPI: Codeunit "Fund Transfer API codeunit";
                begin
                    // Rec.SetRange("No.");
                    // if not APIResponseTable.Get(Rec."No.") then begin
                    //     APIResponseTable."Bene Benecode" := Rec."No.";
                    //     APIResponseTable.Insert();
                    //     Commit();
                    // end;
                    // benecode := Rec."No.";
                    NewUiid := CreateGuid();
                    APIResponseTable.RequestUUID := NewUiid;
                    APIResponseTable.Insert();
                    Commit();
                    // getstatusCodeunit.CreateJsonBodyforStatus(NewUiid);
                end;
            }
        }
    }

    var
        myInt: Integer;
}