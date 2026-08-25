page 50198 Stg_Vil_Mst_Darwin
{
    ApplicationArea = All;
    Caption = 'Stg_Vil_Mst_Darwin';
    PageType = List;
    SourceTable = Stg_Vil_Mst_Darwin;
    UsageCategory = Lists;
    DeleteAllowed = true;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Select; Rec.Select) { ApplicationArea = all; }
                field("Employee Code"; Rec."Employee Code")
                {
                    ToolTip = 'Specifies the value of the Employee Code field.', Comment = '%';
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ToolTip = 'Specifies the value of the Employee Name field.', Comment = '%';
                }
                field("80D - Health Insurance Parents"; Rec."80D - Health Insurance Parents")
                {
                    ToolTip = 'Specifies the value of the 80D - Health Insurance Parents field.', Comment = '%';
                }
                field("80D - Health Insurance Parents (SR)"; Rec."80D - Health Insurance Parents (SR)")
                {
                    ToolTip = 'Specifies the value of the 80D - Health Insurance Parents (SR) field.', Comment = '%';
                }
                field("80D - Health Insurance Self"; Rec."80D - Health Insurance Self")
                {
                    ToolTip = 'Specifies the value of the 80D - Health Insurance Self field.', Comment = '%';
                }
                field("80D - Health Insurance Self (SR)"; Rec."80D - Health Insurance Self (SR)")
                {
                    ToolTip = 'Specifies the value of the 80D - Health Insurance Self (SR) field.', Comment = '%';
                }
                field("80G - Pvt Entities (100%)"; Rec."80G - Pvt Entities (100%)")
                {
                    ToolTip = 'Specifies the value of the 80G - Pvt Entities (100%) field.', Comment = '%';
                }
                field("80G - Pvt Entities (50%)"; Rec."80G - Pvt Entities (50%)")
                {
                    ToolTip = 'Specifies the value of the 80G - Pvt Entities (50%) field.', Comment = '%';
                }
                field("80G - Pvt Entities Unrestricted(100%)"; Rec."80G - Pvt Entities Unrestricted(100%)")
                {
                    ToolTip = 'Specifies the value of the 80G - Pvt Entities Unrestricted(100%) field.', Comment = '%';
                }
                field("80G - Pvt Entities Unrestricted(50%)"; Rec."80G - Pvt Entities Unrestricted(50%)")
                {
                    ToolTip = 'Specifies the value of the 80G - Pvt Entities Unrestricted(50%) field.', Comment = '%';
                }
                field("80G - Social Causes"; Rec."80G - Social Causes")
                {
                    ToolTip = 'Specifies the value of the 80G - Social Causes field.', Comment = '%';
                }
                field("80GGA - Scientific Research and Rural Dev"; Rec."80GGA - Scientific Research and Rural Dev")
                {
                    ToolTip = 'Specifies the value of the 80GGA - Scientific Research and Rural Dev field.', Comment = '%';
                }
                field("80GGC - Political Parties"; Rec."80GGC - Political Parties")
                {
                    ToolTip = 'Specifies the value of the 80GGC - Political Parties field.', Comment = '%';
                }
                field("Actual Working Days"; Rec."Actual Working Days")
                {
                    ToolTip = 'Specifies the value of the Actual Working Days field.', Comment = '%';
                }
                field("Additional HRA"; Rec."Additional HRA")
                {
                    ToolTip = 'Specifies the value of the Additional HRA field.', Comment = '%';
                }
                field(Advance; Rec.Advance)
                {
                    ToolTip = 'Specifies the value of the Advance field.', Comment = '%';
                }
                field("Allowance Item"; Rec."Allowance Item")
                {
                    ToolTip = 'Specifies the value of the Allowance Item field.', Comment = '%';
                }
                field("Allowance Item Arrears"; Rec."Allowance Item Arrears")
                {
                    ToolTip = 'Specifies the value of the Allowance Item Arrears field.', Comment = '%';
                }
                field("Arrear Days"; Rec."Arrear Days")
                {
                    ToolTip = 'Specifies the value of the Arrear Days field.', Comment = '%';
                }
                field("Assets Auction"; Rec."Assets Auction")
                {
                    ToolTip = 'Specifies the value of the Assets Auction field.', Comment = '%';
                }
                field("Award Allowance"; Rec."Award Allowance")
                {
                    ToolTip = 'Specifies the value of the Award Allowance field.', Comment = '%';
                }
                field("Bank Name"; Rec."Bank Name")
                {
                    ToolTip = 'Specifies the value of the Bank Name field.', Comment = '%';
                }
                field(Basic; Rec.Basic)
                {
                    ToolTip = 'Specifies the value of the Basic field.', Comment = '%';
                }
                field("Basic Arrears"; Rec."Basic Arrears")
                {
                    ToolTip = 'Specifies the value of the Basic Arrears field.', Comment = '%';
                }
                field("Birthday Allowance"; Rec."Birthday Allowance")
                {
                    ToolTip = 'Specifies the value of the Birthday Allowance field.', Comment = '%';
                }
                field(Bonus; Rec.Bonus)
                {
                    ToolTip = 'Specifies the value of the Bonus field.', Comment = '%';
                }
                field("Books and Periodicals Reimbursement"; Rec."Books and Periodicals Reimbursement")
                {
                    ToolTip = 'Specifies the value of the Books and Periodicals Reimbursement field.', Comment = '%';
                }
                field("Books and Periodicals Reimbursement Arrears"; Rec."Books and Periodicals Reimbursement Arrears")
                {
                    ToolTip = 'Specifies the value of the Books and Periodicals Reimbursement Arrears field.', Comment = '%';
                }
                field("Business Unit"; Rec."Business Unit")
                {
                    ToolTip = 'Specifies the value of the Business Unit field.', Comment = '%';
                }
                field("Business Unit Cost Center"; Rec."Business Unit Cost Center")
                {
                    ToolTip = 'Specifies the value of the Business Unit Cost Center field.', Comment = '%';
                }
                field(CTC; Rec.CTC)
                {
                    ToolTip = 'Specifies the value of the CTC field.', Comment = '%';
                }
                field("Cab Deduction"; Rec."Cab Deduction")
                {
                    ToolTip = 'Specifies the value of the Cab Deduction field.', Comment = '%';
                }
                field("Car Fuel and Maintenance Reimbursement"; Rec."Car Fuel and Maintenance Reimbursement")
                {
                    ToolTip = 'Specifies the value of the Car Fuel and Maintenance Reimbursement field.', Comment = '%';
                }
                field("Car Fuel and Maintenance Reimbursement Arrears"; Rec."Car Fuel and Maintenance Reimbursement Arrears")
                {
                    ToolTip = 'Specifies the value of the Car Fuel and Maintenance Reimbursement Arrears field.', Comment = '%';
                }
                field("Car Repair and Maintenance"; Rec."Car Repair and Maintenance")
                {
                    ToolTip = 'Specifies the value of the Car Repair and Maintenance field.', Comment = '%';
                }
                field("Car Repair and Maintenance Arrears"; Rec."Car Repair and Maintenance Arrears")
                {
                    ToolTip = 'Specifies the value of the Car Repair and Maintenance Arrears field.', Comment = '%';
                }
                field("Children Education Allowance"; Rec."Children Education Allowance")
                {
                    ToolTip = 'Specifies the value of the Children Education Allowance field.', Comment = '%';
                }
                field("Children Education Allowance Arrears"; Rec."Children Education Allowance Arrears")
                {
                    ToolTip = 'Specifies the value of the Children Education Allowance Arrears field.', Comment = '%';
                }
                field("Contest Incentive"; Rec."Contest Incentive")
                {
                    ToolTip = 'Specifies the value of the Contest Incentive field.', Comment = '%';
                }
                field("Conveyance Allowance"; Rec."Conveyance Allowance")
                {
                    ToolTip = 'Specifies the value of the Conveyance Allowance field.', Comment = '%';
                }
                field("Conveyance Allowance Arrears"; Rec."Conveyance Allowance Arrears")
                {
                    ToolTip = 'Specifies the value of the Conveyance Allowance Arrears field.', Comment = '%';
                }
                field("Conveyance Reimbursement Pay"; Rec."Conveyance Reimbursement Pay")
                {
                    ToolTip = 'Specifies the value of the Conveyance Reimbursement Pay field.', Comment = '%';
                }
                field("Dearness Allowance"; Rec."Dearness Allowance")
                {
                    ToolTip = 'Specifies the value of the Dearness Allowance field.', Comment = '%';
                }
                field("Dearness Allowance Arrears"; Rec."Dearness Allowance Arrears")
                {
                    ToolTip = 'Specifies the value of the Dearness Allowance Arrears field.', Comment = '%';
                }
                field("Dearness Allowance Fixed"; Rec."Dearness Allowance Fixed")
                {
                    ToolTip = 'Specifies the value of the Dearness Allowance Fixed field.', Comment = '%';
                }
                field("Dearness Allowance Fixed Arrears"; Rec."Dearness Allowance Fixed Arrears")
                {
                    ToolTip = 'Specifies the value of the Dearness Allowance Fixed Arrears field.', Comment = '%';
                }
                field("Deductions Carry Forward"; Rec."Deductions Carry Forward")
                {
                    ToolTip = 'Specifies the value of the Deductions Carry Forward field.', Comment = '%';
                }
                field(Department; Rec.Department)
                {
                    ToolTip = 'Specifies the value of the Department field.', Comment = '%';
                }
                field("Department Cost Center"; Rec."Department Cost Center")
                {
                    ToolTip = 'Specifies the value of the Department Cost Center field.', Comment = '%';
                }
                field(Designations; Rec.Designations)
                {
                    ToolTip = 'Specifies the value of the Designations field.', Comment = '%';
                }
                field("Driver Reimbursement"; Rec."Driver Reimbursement")
                {
                    ToolTip = 'Specifies the value of the Driver Reimbursement field.', Comment = '%';
                }
                field("Driver Reimbursement Arrears"; Rec."Driver Reimbursement Arrears")
                {
                    ToolTip = 'Specifies the value of the Driver Reimbursement Arrears field.', Comment = '%';
                }
                field("Driver Reimbursement Yearly"; Rec."Driver Reimbursement Yearly")
                {
                    ToolTip = 'Specifies the value of the Driver Reimbursement Yearly field.', Comment = '%';
                }
                field("Education Allowance"; Rec."Education Allowance")
                {
                    ToolTip = 'Specifies the value of the Education Allowance field.', Comment = '%';
                }
                field("Education Allowance Arrears"; Rec."Education Allowance Arrears")
                {
                    ToolTip = 'Specifies the value of the Education Allowance Arrears field.', Comment = '%';
                }

                field("Employers EPF"; Rec."Employers EPF")
                {
                    ToolTip = 'Specifies the value of the Employers EPF field.', Comment = '%';
                }
                field("Employers EPF Arrears"; Rec."Employers EPF Arrears")
                {
                    ToolTip = 'Specifies the value of the Employers EPF Arrears field.', Comment = '%';
                }
                field("Encash day"; Rec."Encash day")
                {
                    ToolTip = 'Specifies the value of the Encash day field.', Comment = '%';
                }
                field("Fleet Incentive"; Rec."Fleet Incentive")
                {
                    ToolTip = 'Specifies the value of the Fleet Incentive field.', Comment = '%';
                }
                field("Food Allowance"; Rec."Food Allowance")
                {
                    ToolTip = 'Specifies the value of the Food Allowance field.', Comment = '%';
                }
                field("Food Coupons"; Rec."Food Coupons")
                {
                    ToolTip = 'Specifies the value of the Food Coupons field.', Comment = '%';
                }
                field("Food Coupons Arrears"; Rec."Food Coupons Arrears")
                {
                    ToolTip = 'Specifies the value of the Food Coupons Arrears field.', Comment = '%';
                }
                field("Food Coupons Deduction"; Rec."Food Coupons Deduction")
                {
                    ToolTip = 'Specifies the value of the Food Coupons Deduction field.', Comment = '%';
                }
                field("Food Coupons Deduction Arrears"; Rec."Food Coupons Deduction Arrears")
                {
                    ToolTip = 'Specifies the value of the Food Coupons Deduction Arrears field.', Comment = '%';
                }
                field("For Month (YYYY-MM)"; Rec."For Month (YYYY-MM)")
                {
                    ToolTip = 'Specifies the value of the For Month (YYYY-MM) field.', Comment = '%';
                }
                field(Gratuity; Rec.Gratuity)
                {
                    ToolTip = 'Specifies the value of the Gratuity field.', Comment = '%';
                }
                field("Gratuity Exemption"; Rec."Gratuity Exemption")
                {
                    ToolTip = 'Specifies the value of the Gratuity Exemption field.', Comment = '%';
                }
                field("Gratuity Number"; Rec."Gratuity Number")
                {
                    ToolTip = 'Specifies the value of the Gratuity Number field.', Comment = '%';
                }
                field("Gross Salary"; Rec."Gross Salary")
                {
                    ToolTip = 'Specifies the value of the Gross Salary field.', Comment = '%';
                }
                field(HRA; Rec.HRA)
                {
                    ToolTip = 'Specifies the value of the HRA field.', Comment = '%';
                }
                field("HRA Arrears"; Rec."HRA Arrears")
                {
                    ToolTip = 'Specifies the value of the HRA Arrears field.', Comment = '%';
                }
                field("Helper Allowance"; Rec."Helper Allowance")
                {
                    ToolTip = 'Specifies the value of the Helper Allowance field.', Comment = '%';
                }
                field("Helper Allowance Arrears"; Rec."Helper Allowance Arrears")
                {
                    ToolTip = 'Specifies the value of the Helper Allowance Arrears field.', Comment = '%';
                }
                field("Helper Reimbursement"; Rec."Helper Reimbursement")
                {
                    ToolTip = 'Specifies the value of the Helper Reimbursement field.', Comment = '%';
                }
                field("Helper Reimbursement Arrears"; Rec."Helper Reimbursement Arrears")
                {
                    ToolTip = 'Specifies the value of the Helper Reimbursement Arrears field.', Comment = '%';
                }
                field("Hold Payment Total"; Rec."Hold Payment Total")
                {
                    ToolTip = 'Specifies the value of the Hold Payment Total field.', Comment = '%';
                }
                field("Hold Payment?"; Rec."Hold Payment?")
                {
                    ToolTip = 'Specifies the value of the Hold Payment? field.', Comment = '%';
                }
                field("Hold Repayment"; Rec."Hold Repayment")
                {
                    ToolTip = 'Specifies the value of the Hold Repayment field.', Comment = '%';
                }
                field("Hold Salary Payout"; Rec."Hold Salary Payout")
                {
                    ToolTip = 'Specifies the value of the Hold Salary Payout field.', Comment = '%';
                }
                field(Imprest; Rec.Imprest)
                {
                    ToolTip = 'Specifies the value of the Imprest field.', Comment = '%';
                }
                field("Imprest Cash"; Rec."Imprest Cash")
                {
                    ToolTip = 'Specifies the value of the Imprest Cash field.', Comment = '%';
                }
                field(Incentive; Rec.Incentive)
                {
                    ToolTip = 'Specifies the value of the Incentive field.', Comment = '%';
                }
                field("Incentive Paid(DP)"; Rec."Incentive Paid(DP)")
                {
                    ToolTip = 'Specifies the value of the Incentive Paid(DP) field.', Comment = '%';
                }
                field("Incentive for target Collection Achieved"; Rec."Incentive for target Collection Achieved")
                {
                    ToolTip = 'Specifies the value of the Incentive for target Collection Achieved field.', Comment = '%';
                }
                field("Income Tax"; Rec."Income Tax")
                {
                    ToolTip = 'Specifies the value of the Income Tax field.', Comment = '%';
                }
                field("Joining Date"; Rec."Joining Date")
                {
                    ToolTip = 'Specifies the value of the Joining Date field.', Comment = '%';
                }
                field("L3 Incentive"; Rec."L3 Incentive")
                {
                    ToolTip = 'Specifies the value of the L3 Incentive field.', Comment = '%';
                }
                field(LICPREMIUM; Rec.LICPREMIUM)
                {
                    ToolTip = 'Specifies the value of the LICPREMIUM field.', Comment = '%';
                }
                field(LTA; Rec.LTA)
                {
                    ToolTip = 'Specifies the value of the LTA field.', Comment = '%';
                }
                field("LTA Arrears"; Rec."LTA Arrears")
                {
                    ToolTip = 'Specifies the value of the LTA Arrears field.', Comment = '%';
                }
                field(LWF; Rec.LWF)
                {
                    ToolTip = 'Specifies the value of the LWF field.', Comment = '%';
                }
                field("Laptop Allowance"; Rec."Laptop Allowance")
                {
                    ToolTip = 'Specifies the value of the Laptop Allowance field.', Comment = '%';
                }
                field("Lead Generation Award"; Rec."Lead Generation Award")
                {
                    ToolTip = 'Specifies the value of the Lead Generation Award field.', Comment = '%';
                }
                field("Leave Encashment"; Rec."Leave Encashment")
                {
                    ToolTip = 'Specifies the value of the Leave Encashment field.', Comment = '%';
                }
                field("Leave Encashment Days"; Rec."Leave Encashment Days")
                {
                    ToolTip = 'Specifies the value of the Leave Encashment Days field.', Comment = '%';
                }
                field("Leave Encashment Exemption"; Rec."Leave Encashment Exemption")
                {
                    ToolTip = 'Specifies the value of the Leave Encashment Exemption field.', Comment = '%';
                }
                field(Loan; Rec.Loan)
                {
                    ToolTip = 'Specifies the value of the Loan field.', Comment = '%';
                }
                field(Location; Rec.Location)
                {
                    ToolTip = 'Specifies the value of the Location field.', Comment = '%';
                }
                field("Location Cost Center"; Rec."Location Cost Center")
                {
                    ToolTip = 'Specifies the value of the Location Cost Center field.', Comment = '%';
                }
                field("Lop Days"; Rec."Lop Days")
                {
                    ToolTip = 'Specifies the value of the Lop Days field.', Comment = '%';
                }
                field(MEDICLAIM; Rec.MEDICLAIM)
                {
                    ToolTip = 'Specifies the value of the MEDICLAIM field.', Comment = '%';
                }
                field("Medical Allowance"; Rec."Medical Allowance")
                {
                    ToolTip = 'Specifies the value of the Medical Allowance field.', Comment = '%';
                }
                field("Medical Allowance Arrears"; Rec."Medical Allowance Arrears")
                {
                    ToolTip = 'Specifies the value of the Medical Allowance Arrears field.', Comment = '%';
                }
                field("Medical Reimbursement"; Rec."Medical Reimbursement")
                {
                    ToolTip = 'Specifies the value of the Medical Reimbursement field.', Comment = '%';
                }
                field("Medical Reimbursement Arrears"; Rec."Medical Reimbursement Arrears")
                {
                    ToolTip = 'Specifies the value of the Medical Reimbursement Arrears field.', Comment = '%';
                }
                field("Mobile Allowance"; Rec."Mobile Allowance")
                {
                    ToolTip = 'Specifies the value of the Mobile Allowance field.', Comment = '%';
                }
                field("Mobile Deduction"; Rec."Mobile Deduction")
                {
                    ToolTip = 'Specifies the value of the Mobile Deduction field.', Comment = '%';
                }
                field("Monthly CTC"; Rec."Monthly CTC")
                {
                    ToolTip = 'Specifies the value of the Monthly CTC field.', Comment = '%';
                }
                field(Munshiana; Rec.Munshiana)
                {
                    ToolTip = 'Specifies the value of the Munshiana field.', Comment = '%';
                }
                field(NC3; Rec.NC3)
                {
                    ToolTip = 'Specifies the value of the NC3 field.', Comment = '%';
                }
                field("NC3 Incentive"; Rec."NC3 Incentive")
                {
                    ToolTip = 'Specifies the value of the NC3 Incentive field.', Comment = '%';
                }
                field(NPS; Rec.NPS)
                {
                    ToolTip = 'Specifies the value of the NPS field.', Comment = '%';
                }
                field("NPS Arrears"; Rec."NPS Arrears")
                {
                    ToolTip = 'Specifies the value of the NPS Arrears field.', Comment = '%';
                }
                field("NPS Deduction"; Rec."NPS Deduction")
                {
                    ToolTip = 'Specifies the value of the NPS Deduction field.', Comment = '%';
                }
                field("NPS Deduction Arrears"; Rec."NPS Deduction Arrears")
                {
                    ToolTip = 'Specifies the value of the NPS Deduction Arrears field.', Comment = '%';
                }
                field("NPS(1B)"; Rec."NPS(1B)")
                {
                    ToolTip = 'Specifies the value of the NPS(1B) field.', Comment = '%';
                }
                field("Net Salary"; Rec."Net Salary")
                {
                    ToolTip = 'Specifies the value of the Net Salary field.', Comment = '%';
                }
                field("Night Shift Allowance"; Rec."Night Shift Allowance")
                {
                    ToolTip = 'Specifies the value of the Night Shift Allowance field.', Comment = '%';
                }
                field("Notice Period"; Rec."Notice Period")
                {
                    ToolTip = 'Specifies the value of the Notice Period field.', Comment = '%';
                }
                field("Notice Period Buyout"; Rec."Notice Period Buyout")
                {
                    ToolTip = 'Specifies the value of the Notice Period Buyout field.', Comment = '%';
                }
                field("Notice Period Pay"; Rec."Notice Period Pay")
                {
                    ToolTip = 'Specifies the value of the Notice Period Pay field.', Comment = '%';
                }
                field("Notice Period Recovery Amount"; Rec."Notice Period Recovery Amount")
                {
                    ToolTip = 'Specifies the value of the Notice Period Recovery Amount field.', Comment = '%';
                }
                field("Notice Period Recovery Days"; Rec."Notice Period Recovery Days")
                {
                    ToolTip = 'Specifies the value of the Notice Period Recovery Days field.', Comment = '%';
                }
                field("Other Allowance"; Rec."Other Allowance")
                {
                    ToolTip = 'Specifies the value of the Other Allowance field.', Comment = '%';
                }
                field("Other Allowances"; Rec."Other Allowances")
                {
                    ToolTip = 'Specifies the value of the Other Allowances field.', Comment = '%';
                }
                field("Other Allowances Arrears"; Rec."Other Allowances Arrears")
                {
                    ToolTip = 'Specifies the value of the Other Allowances Arrears field.', Comment = '%';
                }
                field("Other Deduction"; Rec."Other Deduction")
                {
                    ToolTip = 'Specifies the value of the Other Deduction field.', Comment = '%';
                }
                field(Other_Earnings; Rec.Other_Earnings)
                {
                    ToolTip = 'Specifies the value of the Other_Earnings field.', Comment = '%';
                }
                field(Others; Rec.Others)
                {
                    ToolTip = 'Specifies the value of the Others field.', Comment = '%';
                }
                field("Overtime Pay"; Rec."Overtime Pay")
                {
                    ToolTip = 'Specifies the value of the Overtime Pay field.', Comment = '%';
                }
                field("PAN Number"; Rec."PAN Number")
                {
                    ToolTip = 'Specifies the value of the PAN Number field.', Comment = '%';
                }
                field(PLI; Rec.PLI)
                {
                    ToolTip = 'Specifies the value of the PLI field.', Comment = '%';
                }
                field("Payment Mode"; Rec."Payment Mode")
                {
                    ToolTip = 'Specifies the value of the Payment Mode field.', Comment = '%';
                }
                field(Penalty; Rec.Penalty)
                {
                    ToolTip = 'Specifies the value of the Penalty field.', Comment = '%';
                }
                field("Present Days"; Rec."Present Days")
                {
                    ToolTip = 'Specifies the value of the Present Days field.', Comment = '%';
                }
                field("Previous Months Lop Days"; Rec."Previous Months Lop Days")
                {
                    ToolTip = 'Specifies the value of the Previous Months Lop Days field.', Comment = '%';
                }
                field("Previous Months Lop List"; Rec."Previous Months Lop List")
                {
                    ToolTip = 'Specifies the value of the Previous Months Lop List field.', Comment = '%';
                }
                field("Professional Tax"; Rec."Professional Tax")
                {
                    ToolTip = 'Specifies the value of the Professional Tax field.', Comment = '%';
                }
                field("Project Incentive"; Rec."Project Incentive")
                {
                    ToolTip = 'Specifies the value of the Project Incentive field.', Comment = '%';
                }
                field("Quit Date"; Rec."Quit Date")
                {
                    ToolTip = 'Specifies the value of the Quit Date field.', Comment = '%';
                }
                field(REGULAR; Rec.REGULAR)
                {
                    ToolTip = 'Specifies the value of the REGULAR field.', Comment = '%';
                }
                field("Recovery Amount"; Rec."Recovery Amount")
                {
                    ToolTip = 'Specifies the value of the Recovery Amount field.', Comment = '%';
                }
                field("Referral Bonus"; Rec."Referral Bonus")
                {
                    ToolTip = 'Specifies the value of the Referral Bonus field.', Comment = '%';
                }
                field("Referral Pay"; Rec."Referral Pay")
                {
                    ToolTip = 'Specifies the value of the Referral Pay field.', Comment = '%';
                }
                field("Relocation Allowance"; Rec."Relocation Allowance")
                {
                    ToolTip = 'Specifies the value of the Relocation Allowance field.', Comment = '%';
                }
                field("Relocation Reimbursement"; Rec."Relocation Reimbursement")
                {
                    ToolTip = 'Specifies the value of the Relocation Reimbursement field.', Comment = '%';
                }
                field("Reward & Recognition"; Rec."Reward & Recognition")
                {
                    ToolTip = 'Specifies the value of the Reward & Recognition field.', Comment = '%';
                }
                field("Saving Account Number"; Rec."Saving Account Number")
                {
                    ToolTip = 'Specifies the value of the Saving Account Number field.', Comment = '%';
                }
                field("Shabash Card"; Rec."Shabash Card")
                {
                    ToolTip = 'Specifies the value of the Shabash Card field.', Comment = '%';
                }
                field("Shifting Allowance"; Rec."Shifting Allowance")
                {
                    ToolTip = 'Specifies the value of the Shifting Allowance field.', Comment = '%';
                }
                field("Special Allowance"; Rec."Special Allowance")
                {
                    ToolTip = 'Specifies the value of the Special Allowance field.', Comment = '%';
                }
                field("Special Allowance Arrears"; Rec."Special Allowance Arrears")
                {
                    ToolTip = 'Specifies the value of the Special Allowance Arrears field.', Comment = '%';
                }
                field("Spot Excellence"; Rec."Spot Excellence")
                {
                    ToolTip = 'Specifies the value of the Spot Excellence field.', Comment = '%';
                }
                field("Statutory Bonus"; Rec."Statutory Bonus")
                {
                    ToolTip = 'Specifies the value of the Statutory Bonus field.', Comment = '%';
                }
                field("Statutory Bonus Arrears"; Rec."Statutory Bonus Arrears")
                {
                    ToolTip = 'Specifies the value of the Statutory Bonus Arrears field.', Comment = '%';
                }
                field("Statutory ESIC"; Rec."Statutory ESIC")
                {
                    ToolTip = 'Specifies the value of the Statutory ESIC field.', Comment = '%';
                }
                field("Statutory ESIC Arrears"; Rec."Statutory ESIC Arrears")
                {
                    ToolTip = 'Specifies the value of the Statutory ESIC Arrears field.', Comment = '%';
                }
                field("Statutory PF"; Rec."Statutory PF")
                {
                    ToolTip = 'Specifies the value of the Statutory PF field.', Comment = '%';
                }
                field("Statutory PF Arrears"; Rec."Statutory PF Arrears")
                {
                    ToolTip = 'Specifies the value of the Statutory PF Arrears field.', Comment = '%';
                }
                field(Telephone; Rec.Telephone)
                {
                    ToolTip = 'Specifies the value of the Telephone field.', Comment = '%';
                }
                field("Telephone Allowance"; Rec."Telephone Allowance")
                {
                    ToolTip = 'Specifies the value of the Telephone Allowance field.', Comment = '%';
                }
                field("Telephone Reimbursement"; Rec."Telephone Reimbursement")
                {
                    ToolTip = 'Specifies the value of the Telephone Reimbursement field.', Comment = '%';
                }
                field("Telephone Reimbursement Arrears"; Rec."Telephone Reimbursement Arrears")
                {
                    ToolTip = 'Specifies the value of the Telephone Reimbursement Arrears field.', Comment = '%';
                }
                field("Total Advance"; Rec."Total Advance")
                {
                    ToolTip = 'Specifies the value of the Total Advance field.', Comment = '%';
                }
                field("Total Days"; Rec."Total Days")
                {
                    ToolTip = 'Specifies the value of the Total Days field.', Comment = '%';
                }
                field("Total Deduction"; Rec."Total Deduction")
                {
                    ToolTip = 'Specifies the value of the Total Deduction field.', Comment = '%';
                }
                field("Total Loan"; Rec."Total Loan")
                {
                    ToolTip = 'Specifies the value of the Total Loan field.', Comment = '%';
                }
                field("Total Salary"; Rec."Total Salary")
                {
                    ToolTip = 'Specifies the value of the Total Salary field.', Comment = '%';
                }
                field("Trainer Incentive"; Rec."Trainer Incentive")
                {
                    ToolTip = 'Specifies the value of the Trainer Incentive field.', Comment = '%';
                }
                field("Transport Allowance"; Rec."Transport Allowance")
                {
                    ToolTip = 'Specifies the value of the Transport Allowance field.', Comment = '%';
                }
                field("Transport Allowance Arrears"; Rec."Transport Allowance Arrears")
                {
                    ToolTip = 'Specifies the value of the Transport Allowance Arrears field.', Comment = '%';
                }
                field("Uniform or Attire Allowance"; Rec."Uniform or Attire Allowance")
                {
                    ToolTip = 'Specifies the value of the Uniform or Attire Allowance field.', Comment = '%';
                }
                field("Uniform or Attire Allowance Arrears"; Rec."Uniform or Attire Allowance Arrears")
                {
                    ToolTip = 'Specifies the value of the Uniform or Attire Allowance Arrears field.', Comment = '%';
                }
                field(VPF; Rec.VPF)
                {
                    ToolTip = 'Specifies the value of the VPF field.', Comment = '%';
                }
                field(VPFPERCENT; Rec.VPFPERCENT)
                {
                    ToolTip = 'Specifies the value of the VPFPERCENT field.', Comment = '%';
                }
                field("Variable Performance Link Incentive"; Rec."Variable Performance Link Incentive")
                {
                    ToolTip = 'Specifies the value of the Variable Performance Link Incentive field.', Comment = '%';
                }
                field("Washing Allowance"; Rec."Washing Allowance")
                {
                    ToolTip = 'Specifies the value of the Washing Allowance field.', Comment = '%';
                }
                field("Washing Allowance Arrears"; Rec."Washing Allowance Arrears")
                {
                    ToolTip = 'Specifies the value of the Washing Allowance Arrears field.', Comment = '%';
                }
                field("Years Of Service"; Rec."Years Of Service")
                {
                    ToolTip = 'Specifies the value of the Years Of Service field.', Comment = '%';
                }
                field(Error; Rec.Error)
                {
                    ApplicationArea = all;
                }
                field("Error Message"; Rec."Error Message")
                {
                    ApplicationArea = all;
                }
                field("Gen Created"; Rec."Gen Created") { ApplicationArea = all; }
                field("Gen No"; Rec."Gen No")
                {
                    ApplicationArea = all;
                }
            }
        }

    }
    actions
    {
        area(Processing)
        {
            action("Process Salary Data")
            {
                Caption = 'Process Salary Data';
                ApplicationArea = all;
                trigger OnAction()
                var
                    DarwinSalaryDataProcess: Codeunit "Darwin Salary Data Process";
                begin
                    DarwinSalaryDataProcess.SendDarwinSalaryRequestToAPI();
                    Message('Salary Data Updated');
                end;
            }
            action("Process Entry")
            {
                Image = Process;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                var
                    DarwinDataProcess: Codeunit "Darwin Data Process";
                begin
                    Stg_Vil_Mst_Darwin.SetRange(Select, true);
                    if Stg_Vil_Mst_Darwin.FindSet() then
                        repeat
                            DarwinDataProcess.CreateGenJournalEntryforDarwin(Stg_Vil_Mst_Darwin);
                        until Stg_Vil_Mst_Darwin.Next() = 0;
                    CurrPage.Update();

                end;
            }
            action("Select All")
            {
                Image = Select;
                ApplicationArea = all;
                trigger OnAction()
                begin
                    Stg_Vil_Mst_Darwin.SetRange(Select, false);
                    Stg_Vil_Mst_Darwin.SetRange("Gen Created", false);
                    Stg_Vil_Mst_Darwin.ModifyAll(Select, true);
                    CurrPage.Update();
                end;
            }
            action("Unselect All")
            {
                Image = Select;
                ApplicationArea = all;
                trigger OnAction()
                begin
                    Stg_Vil_Mst_Darwin.SetRange(Select, true);
                    Stg_Vil_Mst_Darwin.ModifyAll(Select, false);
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
                    DarwinDataProcess: Codeunit "Darwin Data Process";
                    Stg_Vil_Mst_Darwin: Record Stg_Vil_Mst_Darwin;
                    SelectionFilterManagement: Codeunit SelectionFilterManagement;
                begin
                    CurrPage.SetSelectionFilter(Stg_Vil_Mst_Darwin);
                    if Stg_Vil_Mst_Darwin.FindSet() then begin
                        repeat
                            if Stg_Vil_Mst_Darwin."Gen Created" then
                                Error('Reprocessing is not possible once the Gen. has been Created.');
                            if not Stg_Vil_Mst_Darwin.Error then
                                Error('Please process the entries first.');
                            Stg_Vil_Mst_Darwin.Error := false;
                            Stg_Vil_Mst_Darwin."Error Message" := '';
                            Stg_Vil_Mst_Darwin.Modify();
                        until Stg_Vil_Mst_Darwin.Next() = 0;
                        // DarwinDataProcess.CreateGenJournalEntry();
                    end;
                    CurrPage.Update();
                end;
            }

        }
    }
    var
        EmployeeCode: Text;
        Stg_Vil_Mst_Darwin: Record Stg_Vil_Mst_Darwin;

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
        DarwinMst: Record Stg_Vil_Mst_Darwin;
    begin
        if UserSetup.Get(UserId) and not UserSetup."Allow Darwin Acess" then
            Error('You dont have a permission');

        DarwinMst.SetFilter("Business Unit", '<>%1', 'Varuna Integrated Logistics Pvt. Ltd');
        DarwinMst.DeleteAll();
    end;
}


