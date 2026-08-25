page 70004 testpage
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = Vendor;

    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                field(Name; Rec.Name)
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
                    codeunittest: Codeunit testbankjson;
                begin
                    codeunittest.WriteBeneEnquiryBody();
                end;
            }
        }
    }

    var
        myInt: Integer;
}