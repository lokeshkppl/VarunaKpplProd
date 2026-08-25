namespace VarunaBranchMasterDevelopment.VarunaBranchMasterDevelopment;

page 50038 "Staff Imprest Payment"
{
    ApplicationArea = All;
    Caption = 'Staff Imprest Payment';
    PageType = List;
    SourceTable = "Staff Imprest Payment";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(ID; Rec.ID)
                {
                }
                field(Emp_ID; Rec.Emp_ID)
                {
                }
                field(BranchCode; Rec.BranchCode)
                {
                }
                field(Emp_Code; Rec.Emp_Code)
                {
                }
                field(Request_Date; Rec.Request_Date)
                {
                }
                field(Purpose; Rec.Purpose)
                {
                }
                field(Req_Amount; Rec.Req_Amount)
                {
                }
                field(Approved_Amount; Rec.Approved_Amount)
                {
                }
                field(Advance_Need_Date; Rec.Advance_Need_Date)
                {
                }
                field(Emp_Remarks; Rec.Emp_Remarks)
                {
                }
                field(RM_ID; Rec.RM_ID)
                {
                }
                field(RM_Remarks; Rec.RM_Remarks)
                {
                }
                field(RMApprovedOn; Rec.RMApprovedOn)
                {
                }
                field(Approvedby; Rec.Approvedby)
                {
                }
                field(ApprovedOn; Rec.ApprovedOn)
                {
                }
                field(Rejected; Rec.Rejected)
                {
                }
                field(ApprovalRemarks; Rec.ApprovalRemarks)
                {
                }
                field(Req_EntryOn; Rec.Req_EntryOn)
                {
                }
                field(PaymentMode; Rec.PaymentMode)
                {
                }
                field(bankAccountCode; Rec.bankAccountCode)
                {
                }
                field(ChequeNo; Rec.ChequeNo)
                {
                }
                field(ChequeDate; Rec.ChequeDate)
                {
                }
                field(CashChqAmt; Rec.CashChqAmt)
                {
                }
                field(CardNo; Rec.CardNo)
                {
                }
                field(CardAmount; Rec.CardAmount)
                {
                }
                field(ReqType; Rec.ReqType)
                {
                }
                field(AccNo; Rec.AccNo)
                {
                }
                field(Limit; Rec.Limit)
                {
                }
                field(Happay_Name; Rec.Happay_Name)
                {
                }
                field(Happay_UserId; Rec.Happay_UserId)
                {
                }
                field(Happay_WalletId; Rec.Happay_WalletId)
                {
                }
                field(Error; Rec.Error) { }
                field("Error Message"; Rec."Error Message") { }
                field(Created; Rec.Created) { ApplicationArea = all; }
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
            action("Create GJ")
            {
                Image = Replan;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                var
                    Integration: Codeunit "Staning Table Data Process";
                begin
                    Integration.StaffImprestPaymentGenJournal();
                    CurrPage.Update();
                end;
            }
        }

    }
}
