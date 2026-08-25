namespace VarunaBranchMasterDevelopment.VarunaBranchMasterDevelopment;
using Microsoft.Purchases.Vendor;

page 50039 "Vendor Address Master"
{
    ApplicationArea = All;
    Caption = 'Vendor Address Master';
    PageType = List;
    SourceTable = "Vendor Address Master";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(addressid; Rec.addressid)
                {
                }
                field(vendorcode; Rec.vendorcode)
                {
                }
                field(address_line1; Rec.address_line1)
                {
                }
                field(address_line2; Rec.address_line2)
                {
                }
                field(address_line3; Rec.address_line3)
                {
                }
                field(city_code; Rec.city_code)
                {
                }
                field(pincode; Rec.pincode)
                {
                }
                field(state; Rec.state)
                {
                }
                field(phone; Rec.phone)
                {
                }
                field(email; Rec.email)
                {
                }
                field(ActiveFlag; Rec.ActiveFlag)
                {
                }
                field(Remark; Rec.Remark)
                {
                }
                field(tan; Rec.tan)
                {
                }
                field(isRegistered; Rec.isRegistered)
                {
                }
                field(registeredon; Rec.registeredon)
                {
                }
                field(gstNo; Rec.gstNo)
                {
                }
                field(gstexempt; Rec.gstexempt)
                {
                }
                field(createby; Rec.createby)
                {
                }
                field(createdon; Rec.createdon)
                {
                }
                field(updateby; Rec.updateby)
                {
                }
                field(updatedon; Rec.updatedon)
                {
                }
                field(Error; Rec.Error) { }
                field("Error Message"; Rec."Error Message") { }
                field(Created; Rec.Created) { }
            }
        }
    }
    actions
    {
        area(Creation)
        {
            action("Process Entry")
            {
                Image = Process;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                var
                    Integration: Codeunit "Staning Table Data Process";
                begin
                    Integration.ProcessVendorAddress();
                    CurrPage.Update();
                end;
            }
            action("Re-Process Entry")
            {
                Image = Replan;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                var
                    Integration: Codeunit "Staning Table Data Process";
                    VendorAddress: Record "Vendor Address Master";
                    Stg_VIL_Mst_Branch1: Record Stg_VIL_Mst_Branch;
                begin
                    CurrPage.SetSelectionFilter(VendorAddress);
                    VendorAddress.SetRange(Error, true);
                    VendorAddress.SetRange("Error Message", '');
                    if VendorAddress.FindSet() then begin
                        repeat
                            VendorAddress.Error := false;
                            VendorAddress."Error Message" := '';
                            VendorAddress.Modify();
                        until VendorAddress.Next() = 0;
                        Integration.ProcessVendorAddress();
                    end;
                    CurrPage.Update();
                end;
            }
        }

    }
    trigger OnOpenPage()
    var
        OrderAddress: Record "Order Address";
    begin
    end;
}
