codeunit 50030 "Darwin Data Process"
{
    // procedure CreateGenJournalEntry()
    // var
    //     LocationList: list of [code[20]];
    //     LocCode: code[10];
    //     Rec_GenJournal: Record "Gen. Journal Line";
    //     Stg_Vil_Mst_Darwin: Record Stg_Vil_Mst_Darwin;
    //     NoSeriesManagement: Codeunit NoSeriesManagement;
    //     EMPCodeList: Text;
    //     LastDocNo: code[20];
    //     DocNoSeriesCode: code[10];
    //     DocNo: Code[20];
    //     LastLineNo: Integer;
    //     GenJournalBatch: Record "Gen. Journal Batch";
    //     NoSeriesLine: Record "No. Series Line";
    //     DarwinsalSetup: Record "Darwin Salary Setup";
    //     Stg_Vil_Mst_Grouped: Record Stg_Vil_Mst_Darwin;
    //     TotalGrossSalary, TotalIncomeTax : Decimal;
    //     Stg_Vil_Mst_Location: Record Stg_Vil_Mst_Darwin;
    //     Stg_Vil_Mst_Employee: Record Stg_Vil_Mst_Darwin;
    //     EmployeeIncomeTax, PFAmt, ESIAMT, NetTotAmt, NPSAmt, profTaAmt, NetValueHold : Decimal;
    //     LoanAmount, AdvanceAmount, MobileDeduction, Imprest, OtherDed, AssetsAuction, FoodAllowance, LWF,
    //     SpotExcellence, ShabashCard, ReferralPay, ReferralBonus, CabDeduction, OtherEarnings, Food, ConveyanceAllowance, ConveyanceAllowance1 : Decimal;
    //     PayrollComponent: Code[50];
    //     GLAccountGross, GLAccountPF, GLAccountESI, GLAccountIncomeTax, GLAccountAdvance, GLAccountLoan, GLAccountImprest, GLAccountOtherDed,
    //     GLAccountNetTotal, GLAccountNPS, GLAccountMobileDeduction, GLAccountAssetsAuction, GLAccountFoodAllowance, GLAccountLWF,
    //     GLAccountSpotExcellence, GLAccountShabashCard, GLAccountReferralPay, GLAccountReferralBonus,
    //     GLAccountCabDeduction, GLAccountOtherEarnings, GLAccountFood, GLAccountProfTax, GLAccountNetTotalH, GLAccountConAllowance, GLAccountConAllowance1 : Code[20];
    //     Stg_Vil_Mst_DarwinHold: Record Stg_Vil_Mst_Darwin;
    //     Rec_dim: Record "Dimension Value";
    //     LocDim: Code[20];
    //     UniqueLocations: Record Stg_Vil_Mst_Darwin;
    //     DimSetIDP: Code[20];
    //     I_GenJouline: Record "Gen. Journal Line";
    // begin
    //     if not DarwinsalSetup.Get() then
    //         Error('Setup not found. Please configure your setup first.');

    //     // Get Journal Batch for No. Series

    //     if GenJournalBatch.Get('GENERAL', 'SALARY') then
    //         DocNoSeriesCode := GenJournalBatch."No. Series"
    //     else
    //         Error('Journal Batch not found.');

    //     // Generate Document No.

    //     DocNo := NoSeriesManagement.GetNextNo(DocNoSeriesCode, Today, true);

    //     // Reset journal and get the last line number
    //     Rec_GenJournal.Reset();
    //     Rec_GenJournal.SetRange("Journal Template Name", 'GENERAL');
    //     Rec_GenJournal.SetRange("Journal Batch Name", 'SALARY');

    //     if Rec_GenJournal.FindLast() then
    //         LastLineNo := Rec_GenJournal."Line No." + 10000
    //     else
    //         LastLineNo := 10000;

    //     // **PROCESS GROSS SALARY GROUPED BY LOCATION**
    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Gross Total");
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountGross := DarwinsalSetup."G/L Accounts";

    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::PF);
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountPF := DarwinsalSetup."G/L Accounts";

    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::ESI);
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountESI := DarwinsalSetup."G/L Accounts";

    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Income Tax");
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountIncomeTax := DarwinsalSetup."G/L Accounts";

    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::Advance);
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountAdvance := DarwinsalSetup."G/L Accounts";

    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::Loan);
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountLoan := DarwinsalSetup."G/L Accounts";

    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::Imprest);
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountImprest := DarwinsalSetup."G/L Accounts";

    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::OtherDed);
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountOtherDed := DarwinsalSetup."G/L Accounts";

    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Net Total");
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountNetTotal := DarwinsalSetup."G/L Accounts";

    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::NPS);
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountNPS := DarwinsalSetup."G/L Accounts";

    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::MobileDeduction);
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountMobileDeduction := DarwinsalSetup."G/L Accounts";

    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::AssetsAuction);
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountAssetsAuction := DarwinsalSetup."G/L Accounts";

    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Food Allowance");
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountFoodAllowance := DarwinsalSetup."G/L Accounts";

    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::LWF);
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountLWF := DarwinsalSetup."G/L Accounts";
    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Spot Excellence");
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountSpotExcellence := DarwinsalSetup."G/L Accounts";

    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Shabash Card");
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountShabashCard := DarwinsalSetup."G/L Accounts";

    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Referral Pay");
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountReferralPay := DarwinsalSetup."G/L Accounts";

    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Referral Bonus");
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountReferralBonus := DarwinsalSetup."G/L Accounts";

    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::CabDeduction);
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountCabDeduction := DarwinsalSetup."G/L Accounts";

    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Other Earnings");
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountOtherEarnings := DarwinsalSetup."G/L Accounts";

    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::Food);
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountFood := DarwinsalSetup."G/L Accounts";

    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Net Total(H)");
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountNetTotalH := DarwinsalSetup."G/L Accounts";

    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::ProfTax);
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountProfTax := DarwinsalSetup."G/L Accounts";

    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Conveyance Allowance");
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountConAllowance := DarwinsalSetup."G/L Accounts";

    //     DarwinsalSetup.Reset();
    //     DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Conveyance Allowance.");
    //     if DarwinsalSetup.FindFirst() then
    //         GLAccountConAllowance1 := DarwinsalSetup."G/L Accounts";
    //     // Location Wise Entry Process
    //     // Get Journal Batch for No. Series
    //     // if GenJournalBatch.Get('GENERAL', 'SALARY') then
    //     //     DocNoSeriesCode := GenJournalBatch."No. Series"
    //     // else
    //     //     Error('Journal Batch not found.');
    //     // DocNo := NoSeriesManagement.GetNextNo(DocNoSeriesCode, Today, true);

    //     UniqueLocations.Reset();
    //     UniqueLocations.SetCurrentKey(Location);
    //     // UniqueLocations.SetRange(Select, true);
    //     if UniqueLocations.FindSet() then
    //         repeat
    //             if not LocationDocNoMap.ContainsKey(UniqueLocations."Location Cost Center") then begin
    //                 DocNo := NoSeriesManagement.GetNextNo(DocNoSeriesCode, Today, true);
    //                 LocationDocNoMap.Add(UniqueLocations."Location Cost Center", DocNo);
    //             end;
    //         until UniqueLocations.Next() = 0;
    //     //Hold salary
    //     // Sum Gross Salary per Location
    //     Stg_Vil_Mst_DarwinHold.Reset();
    //     Stg_Vil_Mst_DarwinHold.SetCurrentKey("Hold Payment?");
    //     Stg_Vil_Mst_DarwinHold.SetRange("Hold Payment?", true);
    //     // Stg_Vil_Mst_DarwinHold.SetRange(Select, true);
    //     if Stg_Vil_Mst_DarwinHold.FindSet() then
    //         repeat
    //             NetValueHold := 0;
    //             // Sum Net Salary per Location
    //             Stg_Vil_Mst_DarwinHold.SetRange(Location, Stg_Vil_Mst_DarwinHold.Location);
    //             if Stg_Vil_Mst_DarwinHold.FindSet() then
    //                 repeat
    //                     NetValueHold += Stg_Vil_Mst_DarwinHold."Net Salary";
    //                 until Stg_Vil_Mst_DarwinHold.Next() = 0;

    //             // Insert journal entry if value exists
    //             if NetValueHold <> 0 then begin
    //                 Clear(Rec_GenJournal);
    //                 EMPCodeList := Stg_Vil_Mst_DarwinHold."Employee Code";
    //                 Rec_GenJournal.Init();
    //                 Rec_GenJournal.Validate("Journal Template Name", 'GENERAL');
    //                 Rec_GenJournal.Validate("Journal Batch Name", 'SALARY');
    //                 Rec_GenJournal."Line No." := LastLineNo;
    //                 Rec_GenJournal.Validate("Account Type", Rec_GenJournal."Account Type"::"G/L Account");
    //                 Rec_GenJournal.Validate("Account No.", GLAccountNetTotalH);
    //                 Rec_GenJournal.Validate("Document No.", DocNo);
    //                 Rec_GenJournal.Validate("Posting Date", Today);
    //                 Rec_GenJournal.Validate(Amount, NetValueHold * -1);
    //                 Rec_GenJournal.Validate("Location Code", Stg_Vil_Mst_DarwinHold."Location Cost Center");
    //                 if EMPCodeList <> '' then
    //                     Rec_GenJournal.Validate("Shortcut Dimension 1 Code", Stg_Vil_Mst_DarwinHold."Location Cost Center");
    //                 Rec_GenJournal.Validate("Emp Code", EMPCodeList);
    //                 Rec_GenJournal.Insert();
    //                 LastLineNo += 10000; // Increment line number
    //             end;
    //             EMPCodeList := '';



    //             Stg_Vil_Mst_DarwinHold.SetRange(Location); // Reset location filter

    //         until Stg_Vil_Mst_DarwinHold.Next() = 0;


    //     UniqueLocations.Reset();
    //     UniqueLocations.SetCurrentKey(Location);
    //     // UniqueLocations.SetRange(Select, true);
    //     if UniqueLocations.FindSet() then
    //         repeat
    //             if not LocationList.Contains(UniqueLocations."Location Cost Center") then
    //                 LocationList.Add(UniqueLocations."Location Cost Center");

    //             // UniqueLocations.Select := false;
    //             UniqueLocations."Gen Created" := true;
    //             UniqueLocations."Gen No" := UniqueLocations."Employee Code";
    //             UniqueLocations.Modify();
    //         until UniqueLocations.Next() = 0;

    //     foreach LocCode in LocationList do begin
    //         TotalGrossSalary := 0;
    //         PFAmt := 0;
    //         ESIAMT := 0;
    //         NetTotAmt := 0;
    //         NPSAmt := 0;
    //         profTaAmt := 0;
    //         DocNo := LocationDocNoMap.Get(LocCode);

    //         // Sum salary details for this specific location
    //         Stg_Vil_Mst_Location.Reset();
    //         Stg_Vil_Mst_Location.SetRange(Location, LocCode);
    //         if Stg_Vil_Mst_Location.FindSet() then
    //             repeat
    //                 // Accumulate totals for the location
    //                 TotalGrossSalary += Stg_Vil_Mst_Location."Gross Salary";
    //                 PFAmt += Stg_Vil_Mst_Location."Statutory PF";
    //                 ESIAMT += Stg_Vil_Mst_Location."Statutory ESIC";
    //                 NetTotAmt += Stg_Vil_Mst_Location."Net Salary";
    //                 NPSAmt += Stg_Vil_Mst_Location.NPS;
    //                 profTaAmt += Stg_Vil_Mst_Location."Professional Tax";
    //             until Stg_Vil_Mst_Location.Next() = 0;

    //         // Insert journal entries **only if TotalGrossSalary is not zero**
    //         if TotalGrossSalary <> 0 then begin
    //             InsertJournalEntryLocation(DocNo, LastLineNo, TotalGrossSalary, GLAccountGross, LocCode, LocCode, EMPCodeList);
    //             InsertJournalEntryLocation(DocNo, LastLineNo, PFAmt * -1, GLAccountPF, LocCode, LocCode, EMPCodeList);
    //             InsertJournalEntryLocation(DocNo, LastLineNo, ESIAMT * -1, GLAccountESI, LocCode, LocCode, EMPCodeList);
    //             InsertJournalEntryLocation(DocNo, LastLineNo, (NetTotAmt - NetValueHold) * -1, GLAccountNetTotal, LocCode, LocCode, EMPCodeList);
    //             InsertJournalEntryLocation(DocNo, LastLineNo, NPSAmt * -1, GLAccountNPS, LocCode, LocCode, EMPCodeList);
    //             InsertJournalEntryLocation(DocNo, LastLineNo, profTaAmt * -1, GLAccountProfTax, LocCode, LocCode, EMPCodeList);
    //         end;

    //         // until UniqueLocations.Next() = 0;
    //     end;
    //     // delete blank entry
    //     Rec_GenJournal.Reset();
    //     Rec_GenJournal.SetRange("Account No.", '');
    //     Rec_GenJournal.SetRange("Journal Template Name", 'GENERAL');
    //     Rec_GenJournal.SetRange("Journal Batch Name", 'SALARY');
    //     if Rec_GenJournal.FindSet() then
    //         Rec_GenJournal.DeleteAll();

    //     foreach LocCode in LocationList do begin
    //         Stg_Vil_Mst_Employee.Reset();
    //         Stg_Vil_Mst_Employee.SetCurrentKey("Employee Code");
    //         Stg_Vil_Mst_Employee.SetRange(Location, LocCode);
    //         Stg_Vil_Mst_Employee.Ascending(true);
    //         if Stg_Vil_Mst_Employee.FindSet() then
    //             repeat
    //                 EmployeeIncomeTax := 0; // 🔹 Reset for each employee

    //                 // Sum Income Tax only for the current employee
    //                 Stg_Vil_Mst_Darwin.Reset();
    //                 Stg_Vil_Mst_Darwin.SetRange("Employee Code", Stg_Vil_Mst_Employee."Employee Code");
    //                 if Stg_Vil_Mst_Darwin.FindSet() then
    //                     repeat
    //                         EmployeeIncomeTax := Stg_Vil_Mst_Darwin."Income Tax";
    //                         // LoanAmount := Stg_Vil_Mst_Darwin.Loan;
    //                         AdvanceAmount := Stg_Vil_Mst_Darwin.Advance;
    //                         Imprest := Stg_Vil_Mst_Darwin.Imprest;
    //                         OtherDed := Stg_Vil_Mst_Darwin."Other Deduction";
    //                         MobileDeduction := Stg_Vil_Mst_Darwin."Mobile Deduction";
    //                         AssetsAuction := Stg_Vil_Mst_Darwin."Assets Auction";
    //                         FoodAllowance := Stg_Vil_Mst_Darwin."Food Allowance";
    //                         LWF := Stg_Vil_Mst_Darwin.LWF;
    //                         SpotExcellence := Stg_Vil_Mst_Darwin."Spot Excellence";
    //                         ShabashCard := Stg_Vil_Mst_Darwin."Shabash Card";
    //                         ReferralPay := Stg_Vil_Mst_Darwin."Referral Pay";
    //                         ReferralBonus := Stg_Vil_Mst_Darwin."Referral Bonus";
    //                         CabDeduction := Stg_Vil_Mst_Darwin."Cab Deduction";
    //                         // OtherEarnings := Stg_Vil_Mst_Darwin.Other_Earnings;
    //                         Food := Stg_Vil_Mst_Darwin."Food Allowance";
    //                         ConveyanceAllowance := Stg_Vil_Mst_Darwin."Conveyance Allowance";
    //                         ConveyanceAllowance1 := Stg_Vil_Mst_Darwin."Conveyance Allowance";
    //                     until Stg_Vil_Mst_Darwin.Next() = 0;

    //                 //  Insert only one journal line per employee
    //                 // Insert separate journal line for each amount
    //                 InsertJournalEntry(DocNo, LastLineNo, EmployeeIncomeTax * -1, GLAccountIncomeTax, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode);
    //                 InsertJournalEntry(DocNo, LastLineNo, AdvanceAmount * -1, GLAccountAdvance, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode);
    //                 InsertJournalEntry(DocNo, LastLineNo, LoanAmount * -1, GLAccountLoan, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode);
    //                 InsertJournalEntry(DocNo, LastLineNo, Imprest * -1, GLAccountImprest, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode);
    //                 InsertJournalEntry(DocNo, LastLineNo, OtherDed * -1, GLAccountOtherDed, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode);
    //                 InsertJournalEntry(DocNo, LastLineNo, MobileDeduction * -1, GLAccountMobileDeduction, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode);
    //                 InsertJournalEntry(DocNo, LastLineNo, AssetsAuction * -1, GLAccountAssetsAuction, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode);
    //                 InsertJournalEntry(DocNo, LastLineNo, FoodAllowance * -1, GLAccountFoodAllowance, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode);
    //                 InsertJournalEntry(DocNo, LastLineNo, LWF * -1, GLAccountLWF, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode);
    //                 InsertJournalEntry(DocNo, LastLineNo, SpotExcellence * -1, GLAccountSpotExcellence, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode);
    //                 InsertJournalEntry(DocNo, LastLineNo, ShabashCard * -1, GLAccountShabashCard, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode);
    //                 InsertJournalEntry(DocNo, LastLineNo, ReferralPay * -1, GLAccountReferralPay, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode);
    //                 InsertJournalEntry(DocNo, LastLineNo, ReferralBonus * -1, GLAccountReferralBonus, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode);
    //                 InsertJournalEntry(DocNo, LastLineNo, CabDeduction * -1, GLAccountCabDeduction, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode);
    //                 InsertJournalEntry(DocNo, LastLineNo, OtherEarnings * -1, GLAccountOtherEarnings, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode);
    //                 InsertJournalEntry(DocNo, LastLineNo, Food * -1, GLAccountFood, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode);
    //                 InsertJournalEntry(DocNo, LastLineNo, ConveyanceAllowance, GLAccountConAllowance, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode);
    //                 InsertJournalEntry(DocNo, LastLineNo, ConveyanceAllowance1 * -1, GLAccountConAllowance1, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode);
    //             until Stg_Vil_Mst_Employee.Next() = 0;
    //     end;
    //     // AB_KPPL 180825
    //     // Stg_Vil_Mst_Darwin.Reset();
    //     // Stg_Vil_Mst_Darwin.SetRange(Select,true);
    //     // if Stg_Vil_Mst_Darwin.FindSet() then
    //     //     repeat
    //     //         Stg_Vil_Mst_Darwin."Gen Created" := true;
    //     //         Stg_Vil_Mst_Darwin."Gen No" := Stg_Vil_Mst_Darwin."Employee Code";
    //     //         Stg_Vil_Mst_Darwin.Modify();
    //     // until Stg_Vil_Mst_Darwin.Next() = 0;
    // end;


    procedure CreateGenJournalEntryforDarwin(Stg_Vil_Mst_Darwin: Record Stg_Vil_Mst_Darwin)
    var
        LocationList: list of [code[20]];
        LocCode: code[10];
        Rec_GenJournal: Record "Gen. Journal Line";
        NoSeriesManagement: Codeunit "No. Series";
        EMPCodeList: Text;
        LastDocNo: code[20];
        DocNoSeriesCode: code[10];
        DocNo: Code[20];
        LastLineNo: Integer;
        GenJournalBatch: Record "Gen. Journal Batch";
        NoSeriesLine: Record "No. Series Line";
        DarwinsalSetup: Record "Darwin Salary Setup";
        Stg_Vil_Mst_Grouped: Record Stg_Vil_Mst_Darwin;
        TotalGrossSalary, TotalIncomeTax : Decimal;
        Stg_Vil_Mst_Location: Record Stg_Vil_Mst_Darwin;
        Stg_Vil_Mst_Employee: Record Stg_Vil_Mst_Darwin;
        EmployeeIncomeTax, PFAmt, ESIAMT, NetTotAmt, NPSAmt, profTaAmt, NetValueHold : Decimal;
        LoanAmount, AdvanceAmount, MobileDeduction, Imprest, OtherDed, AssetsAuction, FoodAllowance, LWF,
        SpotExcellence, ShabashCard, ReferralPay, ReferralBonus, CabDeduction, OtherEarnings, Food, ConveyanceAllowance, ConveyanceAllowance1 : Decimal;
        PayrollComponent: Code[50];
        GLAccountGross, GLAccountPF, GLAccountESI, GLAccountIncomeTax, GLAccountAdvance, GLAccountLoan, GLAccountImprest, GLAccountOtherDed,
        GLAccountNetTotal, GLAccountNPS, GLAccountMobileDeduction, GLAccountAssetsAuction, GLAccountFoodAllowance, GLAccountLWF,
        GLAccountSpotExcellence, GLAccountShabashCard, GLAccountReferralPay, GLAccountReferralBonus,
        GLAccountCabDeduction, GLAccountOtherEarnings, GLAccountFood, GLAccountProfTax, GLAccountNetTotalH, GLAccountConAllowance, GLAccountConAllowance1 : Code[20];
        Stg_Vil_Mst_DarwinHold: Record Stg_Vil_Mst_Darwin;
        Rec_dim: Record "Dimension Value";
        LocDim: Code[20];
        UniqueLocations: Record Stg_Vil_Mst_Darwin;
        DimSetIDP: Code[20];
        I_GenJouline: Record "Gen. Journal Line";
        Month: Text;
    begin
        if Stg_Vil_Mst_Darwin."For Month (YYYY-MM)" <> '' then
            Month := ConvertToMonthYear(Stg_Vil_Mst_Darwin."For Month (YYYY-MM)");
        if not DarwinsalSetup.Get() then
            Error('Setup not found. Please configure your setup first.');

        // Get Journal Batch for No. Series

        if GenJournalBatch.Get('GENERAL', 'SALARY') then
            DocNoSeriesCode := GenJournalBatch."No. Series"
        else
            Error('Journal Batch not found.');

        // Generate Document No.

        // DocNo := NoSeriesManagement.GetNextNo(DocNoSeriesCode, Today, true);

        // Reset journal and get the last line number
        Rec_GenJournal.Reset();
        Rec_GenJournal.SetRange("Journal Template Name", 'GENERAL');
        Rec_GenJournal.SetRange("Journal Batch Name", 'SALARY');

        if Rec_GenJournal.FindLast() then
            LastLineNo := Rec_GenJournal."Line No." + 10000
        else
            LastLineNo := 10000;

        // **PROCESS GROSS SALARY GROUPED BY LOCATION**
        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Gross Total");
        if DarwinsalSetup.FindFirst() then
            GLAccountGross := DarwinsalSetup."G/L Accounts";

        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::PF);
        if DarwinsalSetup.FindFirst() then
            GLAccountPF := DarwinsalSetup."G/L Accounts";

        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::ESI);
        if DarwinsalSetup.FindFirst() then
            GLAccountESI := DarwinsalSetup."G/L Accounts";

        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Income Tax");
        if DarwinsalSetup.FindFirst() then
            GLAccountIncomeTax := DarwinsalSetup."G/L Accounts";

        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::Advance);
        if DarwinsalSetup.FindFirst() then
            GLAccountAdvance := DarwinsalSetup."G/L Accounts";

        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::Loan);
        if DarwinsalSetup.FindFirst() then
            GLAccountLoan := DarwinsalSetup."G/L Accounts";

        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::Imprest);
        if DarwinsalSetup.FindFirst() then
            GLAccountImprest := DarwinsalSetup."G/L Accounts";

        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::OtherDed);
        if DarwinsalSetup.FindFirst() then
            GLAccountOtherDed := DarwinsalSetup."G/L Accounts";

        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Net Total");
        if DarwinsalSetup.FindFirst() then
            GLAccountNetTotal := DarwinsalSetup."G/L Accounts";

        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::NPS);
        if DarwinsalSetup.FindFirst() then
            GLAccountNPS := DarwinsalSetup."G/L Accounts";

        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::MobileDeduction);
        if DarwinsalSetup.FindFirst() then
            GLAccountMobileDeduction := DarwinsalSetup."G/L Accounts";

        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::AssetsAuction);
        if DarwinsalSetup.FindFirst() then
            GLAccountAssetsAuction := DarwinsalSetup."G/L Accounts";

        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Food Allowance");
        if DarwinsalSetup.FindFirst() then
            GLAccountFoodAllowance := DarwinsalSetup."G/L Accounts";

        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::LWF);
        if DarwinsalSetup.FindFirst() then
            GLAccountLWF := DarwinsalSetup."G/L Accounts";
        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Spot Excellence");
        if DarwinsalSetup.FindFirst() then
            GLAccountSpotExcellence := DarwinsalSetup."G/L Accounts";

        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Shabash Card");
        if DarwinsalSetup.FindFirst() then
            GLAccountShabashCard := DarwinsalSetup."G/L Accounts";

        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Referral Pay");
        if DarwinsalSetup.FindFirst() then
            GLAccountReferralPay := DarwinsalSetup."G/L Accounts";

        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Referral Bonus");
        if DarwinsalSetup.FindFirst() then
            GLAccountReferralBonus := DarwinsalSetup."G/L Accounts";

        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::CabDeduction);
        if DarwinsalSetup.FindFirst() then
            GLAccountCabDeduction := DarwinsalSetup."G/L Accounts";

        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Other Earnings");
        if DarwinsalSetup.FindFirst() then
            GLAccountOtherEarnings := DarwinsalSetup."G/L Accounts";

        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::Food);
        if DarwinsalSetup.FindFirst() then
            GLAccountFood := DarwinsalSetup."G/L Accounts";

        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Net Total(H)");
        if DarwinsalSetup.FindFirst() then
            GLAccountNetTotalH := DarwinsalSetup."G/L Accounts";

        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::ProfTax);
        if DarwinsalSetup.FindFirst() then
            GLAccountProfTax := DarwinsalSetup."G/L Accounts";

        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Conveyance Allowance");
        if DarwinsalSetup.FindFirst() then
            GLAccountConAllowance := DarwinsalSetup."G/L Accounts";

        DarwinsalSetup.Reset();
        DarwinsalSetup.SetRange(Component, DarwinsalSetup.Component::"Conveyance Allowance.");
        if DarwinsalSetup.FindFirst() then
            GLAccountConAllowance1 := DarwinsalSetup."G/L Accounts";

        DocNo := NoSeriesManagement.GetNextNo(DocNoSeriesCode, Today, true);

        LocCode := Stg_Vil_Mst_Darwin."Location Cost Center";
        EMPCodeList := Stg_Vil_Mst_Darwin."Employee Code";
        Rec_GenJournal.Init();
        Rec_GenJournal.Validate("Journal Template Name", 'GENERAL');
        Rec_GenJournal.Validate("Journal Batch Name", 'SALARY');
        Rec_GenJournal."Line No." := LastLineNo;
        Rec_GenJournal.Validate("Account Type", Rec_GenJournal."Account Type"::"G/L Account");
        if Stg_Vil_Mst_Darwin."Hold Payment?" then
            Rec_GenJournal.Validate("Account No.", GLAccountNetTotalH) else
            Rec_GenJournal.Validate("Account No.", GLAccountNetTotal);
        Rec_GenJournal.Validate("Document No.", DocNo);
        Rec_GenJournal.Validate("Posting Date", Today);
        Rec_GenJournal.Validate(Amount, Stg_Vil_Mst_Darwin."Net Salary" * -1);
        Rec_GenJournal.Validate("Location Code", Stg_Vil_Mst_Darwin."Location Cost Center");
        Rec_GenJournal.Validate("Shortcut Dimension 1 Code", Stg_Vil_Mst_Darwin."Location Cost Center");
        Rec_GenJournal.Validate("Shortcut Dimension 2 Code", Month);
        Rec_GenJournal.Validate("Emp Code", EMPCodeList);
        Rec_GenJournal.Insert();

        TotalGrossSalary := Stg_Vil_Mst_Darwin."Gross Salary";
        PFAmt := Stg_Vil_Mst_Darwin."Statutory PF";
        ESIAMT := Stg_Vil_Mst_Darwin."Statutory ESIC";
        NetTotAmt := Stg_Vil_Mst_Darwin."Net Salary";
        NPSAmt := Stg_Vil_Mst_Darwin.NPS;
        profTaAmt := Stg_Vil_Mst_Darwin."Professional Tax";
        EmployeeIncomeTax := Stg_Vil_Mst_Darwin."Income Tax";
        AdvanceAmount := Stg_Vil_Mst_Darwin."Total Loan";
        Imprest := Stg_Vil_Mst_Darwin.Imprest;
        OtherDed := Stg_Vil_Mst_Darwin."Other Deduction";
        MobileDeduction := Stg_Vil_Mst_Darwin."Mobile Deduction";
        AssetsAuction := Stg_Vil_Mst_Darwin."Assets Auction";
        // FoodAllowance := Stg_Vil_Mst_Darwin."Food Allowance";
        LWF := Stg_Vil_Mst_Darwin.LWF;
        SpotExcellence := Stg_Vil_Mst_Darwin."Spot Excellence";
        ShabashCard := Stg_Vil_Mst_Darwin."Shabash Card";
        ReferralPay := Stg_Vil_Mst_Darwin."Referral Pay";
        ReferralBonus := Stg_Vil_Mst_Darwin."Referral Bonus";
        CabDeduction := Stg_Vil_Mst_Darwin."Cab Deduction";
        Food := Stg_Vil_Mst_Darwin."Food Allowance";
        ConveyanceAllowance := Stg_Vil_Mst_Darwin."Conveyance Allowance";
        ConveyanceAllowance1 := Stg_Vil_Mst_Darwin."Conveyance Allowance";

        LastLineNo += 10000;

        InsertJournalEntryLocation(DocNo, LastLineNo, TotalGrossSalary, GLAccountGross, LocCode, LocCode, EMPCodeList, Month);
        InsertJournalEntryLocation(DocNo, LastLineNo, PFAmt * -1, GLAccountPF, LocCode, LocCode, EMPCodeList, Month);
        InsertJournalEntryLocation(DocNo, LastLineNo, ESIAMT * -1, GLAccountESI, LocCode, LocCode, EMPCodeList, Month);
        // InsertJournalEntryLocation(DocNo, LastLineNo, (NetTotAmt - NetValueHold) * -1, GLAccountNetTotal, LocCode, LocCode, EMPCodeList, Month);
        InsertJournalEntryLocation(DocNo, LastLineNo, NPSAmt * -1, GLAccountNPS, LocCode, LocCode, EMPCodeList, Month);
        InsertJournalEntryLocation(DocNo, LastLineNo, profTaAmt * -1, GLAccountProfTax, LocCode, LocCode, EMPCodeList, Month);

        InsertJournalEntry(DocNo, LastLineNo, EmployeeIncomeTax * -1, GLAccountIncomeTax, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode, Month);
        InsertJournalEntry(DocNo, LastLineNo, AdvanceAmount * -1, GLAccountAdvance, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode, Month);
        InsertJournalEntry(DocNo, LastLineNo, LoanAmount * -1, GLAccountLoan, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode, Month);
        InsertJournalEntry(DocNo, LastLineNo, Imprest * -1, GLAccountImprest, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode, Month);
        InsertJournalEntry(DocNo, LastLineNo, OtherDed * -1, GLAccountOtherDed, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode, Month);
        InsertJournalEntry(DocNo, LastLineNo, MobileDeduction * -1, GLAccountMobileDeduction, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode, Month);
        InsertJournalEntry(DocNo, LastLineNo, AssetsAuction * -1, GLAccountAssetsAuction, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode, Month);
        // InsertJournalEntry(DocNo, LastLineNo, FoodAllowance * -1, GLAccountFoodAllowance, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode, Month);
        InsertJournalEntry(DocNo, LastLineNo, LWF * -1, GLAccountLWF, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode, Month);
        InsertJournalEntry(DocNo, LastLineNo, SpotExcellence * -1, GLAccountSpotExcellence, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode, Month);
        InsertJournalEntry(DocNo, LastLineNo, ShabashCard * -1, GLAccountShabashCard, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode, Month);
        InsertJournalEntry(DocNo, LastLineNo, ReferralPay * -1, GLAccountReferralPay, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode, Month);
        InsertJournalEntry(DocNo, LastLineNo, ReferralBonus * -1, GLAccountReferralBonus, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode, Month);
        InsertJournalEntry(DocNo, LastLineNo, CabDeduction * -1, GLAccountCabDeduction, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode, Month);
        InsertJournalEntry(DocNo, LastLineNo, OtherEarnings * -1, GLAccountOtherEarnings, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode, Month);
        InsertJournalEntry(DocNo, LastLineNo, Food * -1, GLAccountFood, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode, Month);
        InsertJournalEntry(DocNo, LastLineNo, ConveyanceAllowance, GLAccountConAllowance, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode, Month);
        InsertJournalEntry(DocNo, LastLineNo, ConveyanceAllowance1 * -1, GLAccountConAllowance1, Stg_Vil_Mst_Employee."Employee Code", LocCode, LocCode, Month);
        Stg_Vil_Mst_Darwin."Gen Created" := true;
        Stg_Vil_Mst_Darwin.Select := false;
        Stg_Vil_Mst_Darwin."Gen No" := DocNo;

        Stg_Vil_Mst_Darwin.Modify();
    end;

    procedure ConvertToMonthYear(InputText: Text[7]): Text[10]
    var
        MonthNo: Integer;
        YearNo: Integer;
        ConvertedDate: Date;
        OutputText: Text[10];
    begin
        // Split month and year
        Evaluate(YearNo, CopyStr(InputText, 1, 4));
        Evaluate(MonthNo, CopyStr(InputText, 6, 7));

        // Create a date (1st day of that month)
        ConvertedDate := DMY2Date(1, MonthNo, YearNo);

        // Format as Mon-YYYY (Example: Feb-2025)
        OutputText := GetMonthName(MonthNo) + '-' + Format(YearNo);

        exit(OutputText);
    end;

    procedure GetMonthName(IMonth: Integer) MonName: Text;
    begin
        case IMonth of
            1:
                MonName := 'JAN';
            2:
                MonName := 'FEB';
            3:
                MonName := 'MAR';
            4:
                MonName := 'APR';
            5:
                MonName := 'MAY';
            6:
                MonName := 'JUN';
            7:
                MonName := 'AUG';
            8:
                MonName := 'AUG';
            9:
                MonName := 'SEP';
            10:
                MonName := 'OCT';
            11:
                MonName := 'NOV';
            12:
                MonName := 'DEC'
        end;
    end;

    procedure InsertJournalEntry(DocNo: Code[20]; var LastLineNo: Integer; AmountValue: Decimal; AccountNo: Code[20]; EmployeeCode: Code[20]; LocationCode: Code[20]; DimSetID: Code[20]; Month: Text)
    var
        Rec_GenJournal: Record "Gen. Journal Line";
        DimSetIDP: Integer;
    begin
        if AmountValue <> 0 then begin

            Clear(Rec_GenJournal);
            Rec_GenJournal.Init();
            Rec_GenJournal.Validate("Journal Template Name", 'GENERAL');
            Rec_GenJournal.Validate("Journal Batch Name", 'SALARY');
            Rec_GenJournal."Line No." := LastLineNo;
            Rec_GenJournal.Validate("Account Type", Rec_GenJournal."Account Type"::"G/L Account");
            Rec_GenJournal.Validate("Account No.", AccountNo);
            Rec_GenJournal.Validate("Document No.", DocNo);
            Rec_GenJournal.Validate("Posting Date", Today);
            Rec_GenJournal.Validate(Amount, AmountValue);
            Rec_GenJournal.Validate("Location Code", LocationCode);
            Rec_GenJournal.Insert();
            Rec_GenJournal.Validate("Shortcut Dimension 1 Code", DimSetID);
            Rec_GenJournal.Validate("Shortcut Dimension 2 Code", Month);
            Rec_GenJournal.Modify();
            // **Get Dynamic Dimension Set ID**

            LastLineNo += 10000;
        end;
    end;

    procedure InsertJournalEntryLocation(DocNo: Code[20]; var LastLineNo: Integer; AmountValue: Decimal; AccountNo: Code[20]; LocationCode: Code[20]; DimSetID: Code[20]; EMPCOde: Code[20]; Month: Text)
    var
        Rec_GenJournal: Record "Gen. Journal Line";
        DimSetIDP: Integer;
        I_GenJouline: Record "Gen. Journal Line";
    begin
        if AmountValue <> 0 then begin
            // DimSetIDP := GetDimensionSetIDForLocation(LocationCode);
            Clear(Rec_GenJournal);
            Rec_GenJournal.Init();
            Rec_GenJournal.Validate("Journal Template Name", 'GENERAL');
            Rec_GenJournal.Validate("Journal Batch Name", 'SALARY');
            Rec_GenJournal."Line No." := LastLineNo;
            Rec_GenJournal.Validate("Account Type", Rec_GenJournal."Account Type"::"G/L Account");
            Rec_GenJournal.Validate("Account No.", AccountNo); // Salary G/L from setup
            Rec_GenJournal.Validate("Document No.", DocNo);
            Rec_GenJournal.Validate("Posting Date", Today);
            Rec_GenJournal.Validate(Amount, AmountValue);
            Rec_GenJournal.Validate("Location Code", LocationCode);
            Rec_GenJournal.Insert();
            Rec_GenJournal.Validate("Shortcut Dimension 1 Code", DimSetID);
            Rec_GenJournal.Validate("Shortcut Dimension 2 Code", month);
            if EMPCOde <> '' then
                Rec_GenJournal.Validate("Emp Code", EMPCOde);
            Rec_GenJournal.Modify();
            LastLineNo += 10000;
        end;
    end;

    procedure GetDimensionSetIDForLocation(LocCode: Code[20]): Integer;
    var
        TempDimSetEntry: Record "Dimension Set Entry" temporary;
        DimMgt: Codeunit DimensionManagement;
        DimSetID: Integer;
    begin
        TempDimSetEntry.Reset();
        TempDimSetEntry.DeleteAll();

        TempDimSetEntry.Init();
        TempDimSetEntry."Dimension Code" := 'PROJECT';
        TempDimSetEntry."Dimension Value ID" := GetDimensionValueID(LocCode);
        if TempDimSetEntry."Dimension Value ID" = 0 then
            ERROR('Failed to get Dimension Value ID for Location Code: %1', LocCode);

        TempDimSetEntry.Insert();

        DimSetID := DimMgt.GetDimensionSetID(TempDimSetEntry);

        if DimSetID = 0 then
            ERROR('Generated DimSetID for Location %1: %2 is invalid', LocCode, DimSetID);

        exit(DimSetID);
    end;

    procedure GetDimensionValueID(LocCode: Code[20]): Integer;
    var
        DimValue: Record "Dimension Value";
    begin
        if DimValue.Get('PROJECT', LocCode) then
            exit(DimValue."Dimension Value ID")
        else
            exit(0);
    end;

    var
        LocationDocNoMap: Dictionary of [Code[20], Code[20]];
}