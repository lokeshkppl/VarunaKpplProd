pageextension 70003 PageExtVendorCard extends "Vendor Card"
{
    layout
    {
        // Add changes to page layout here
        addafter("Balance Due (LCY)")
        {
            field("VPA No."; Rec."VPA No.")
            {
                Caption = 'VPA No.';
                ApplicationArea = all;
            }
            field("Ben Vendor Status"; Rec."Ben Vendor Status")
            {
                ApplicationArea = all;
                Editable = true;

            }
        }

    }

    actions
    {
        // Add changes to page actions here
        addafter(PayVendor)
        {
            action("Get Beneficary")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = false;
                trigger OnAction()
                var
                    maxSno: Integer;
                    finalMaxsno: Integer;
                begin
                    NewUiid := CreateGuid();
                    if APIResponseTable.FindLast() then
                        maxSno := APIResponseTable."S No."
                    else
                        maxSno := 0;
                    APIResponseTable."S No." := MaxSNo + 1;
                    finalMaxsno := maxSno + 1;
                    if not APIResponseTable.Get(finalMaxsno) then begin
                        APIResponseTable.RequestUUID := NewUiid;
                        APIResponseTable."S No." := finalMaxsno;
                        APIResponseTable.VendorNo := Rec."No.";
                        APIResponseTable.Benecode := Rec."No.";
                        APIResponseTable.Insert();
                        Commit();
                        BeneEnquiryCodeunit.WriteBeneEnquiryBody(NewUiid, Rec."No.");
                    end;
                end;
            }
            action("Beneficary Registration")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = true;
                trigger OnAction()
                var
                    Ben_Reg: Codeunit "Beneficiary Registration";
                begin
                    if Rec."Ben Vendor Status" = false then begin
                        //testfield
                        Ben_Reg.BenficiaryInfo(Rec);
                        CurrPage.Update(false);
                    end else
                        Message('Benificiary Already Registered');
                end;

            }

        }
        addafter("Purchase Journal")
        {
            // action("No dues Certificate")
            // {
            //     ApplicationArea = All;
            //     Caption = 'No dues Certificate';
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;
            //     runobject = Page "No Dues Certificate";
            //     RunPageLink = "Vendor No." = field("No.");
            //     RunPageMode = Create;
            //     // RunPageView = sorting("Vendor No.");


            // trigger OnAction()
            // var
            //     CustomVendrecord: Record NDCvendorrecord;
            // begin
            //     //CustomVendrecord."Vendor No." = rec."No.";
            // end;
            // }


        }

    }

    var
        myInt: Integer;
        BeneEnquiryCodeunit: Codeunit BeneEnquiryCodeunit;
        getstatusCodeunit: Codeunit "Get Status API Codeunit";
        NewUiid: Text;
        benecode: Code[20];
        APIResponseTable: Record "API Repsonse Record";
}