// report 50003 "TDS Report"
// {
//     UsageCategory = ReportsAndAnalysis;
//     ApplicationArea = All;
//     DefaultLayout = RDLC;
//     RDLCLayout = 'Src/ReportLayout/TDS Report.rdl';

//     dataset
//     {
//         dataitem("TDS Entry"; "TDS Entry")
//         {
//             DataItemTableView = sorting("Posting Date");
//             column(No_; "Document No.") { }
//             column(ReportName; ReportName) { }
//             column(Posting_Date; "Posting Date") { }
//             column(Vendor_Code; "Vendor No.") { }
//             column(Vendor_Name; vendorname) { }
//             column(Vendor_Address; vendoradd) { }
//             column(Vendor_Post_Code; vendorpost) { }
//             column(Vendor_PAN; "Party P.A.N. No.") { }
//             column(Pan_Linked_Aadhar; RecVendor.ISPanNo) { }
//             column(PAN_Type; "Deductee PAN No.") { }
//             column(Vendor_Bill_No_; vendorinvNo) { }
//             column(Location_Code; locationcode) { }
//             column(TDS_Rate; "TDS %") { }
//             column(TDSAmount; "TDS Amount") { }
//             column(LDC_ROI; "TDS %") { }

//             column(THC_No; THC_No) { }
//             column(Project_Code; shd1) { }
//             column(Month_Code; shd2) { }
//             column(Conncessinal_Code; "TDS Entry"."Concessional Code") { }
//             column(LocationName; 'VARUNA INTEGRATED LOGISTICS PRIVATE LIMITED') { }
//             // column(Specified_Person; Specified_Person) { }
//             column(LDCStartDate; LDCStartDate) { }
//             column(LDCEndDate; LDCEndDate) { }
//             column(ConCertificate; ConCertificate) { }
//             column(Period; Period) { }

//             column(Total_TDS_deducted_till_date; Total_TDS_deducted_till_date) { }
//             column(LocationAddess; '572, VARUNA INTEGRATED LOGISTICS PRIVATE LIMITED, PACE CITY II' + ' ' + 'OPPOSITE PEARL HONDA, SECTOR 37' + ' ' + 'Gurugram' + ' ' + '122001') { }
//             column(TotalTrans; TotalTrans) { }
//             column(Nature_of_TDS_Deduction; Section) { }
//             column(Gross_Amount; "TDS Base Amount") { }
//             column(BusinessVol; BusinessVol) { }
//             column(ThresoldAmt; ThresoldAmt) { }

//             trigger
//              OnPreDataItem()
//             begin
//                 Total_TDS_deducted_till_date := 0;

//                 if (FromDate <> 0D) and (ToDate <> 0D) then
//                     SetRange("Posting Date", FromDate, ToDate)
//                 else if FromDate <> 0D then
//                     SetFilter("Posting Date", '>=%1', FromDate)
//                 else if ToDate <> 0D then
//                     SetFilter("Posting Date", '<=%1', ToDate);


//                 if TDSSection <> '' then
//                     SetRange(Section, TDSSection);
//             end;

//             trigger OnAfterGetRecord()
//             var

//             begin
//                 VendorName := '';
//                 VendorAdd := '';
//                 VendorPost := '';
//                 VendorInVNo := '';
//                 ShD1 := '';
//                 ShD2 := '';
//                 LocationCode := '';
//                 ConCode := '';
//                 ConCertificate := '';
//                 Period := '';
//                 LDCStartDate := 0D;
//                 LDCEndDate := 0D;
//                 BusinessVol := 0;

//                 RecVendor.Reset();
//                 RecVendor.SetRange("No.", "TDS Entry"."Vendor No.");
//                 if RecVendor.FindFirst() then begin
//                     VendorName := RecVendor.Name + ' ' + RecVendor."Name 2";
//                     VendorADd := RecVendor.Address + ' ' + RecVendor."Address 2" + ' ' + RecVendor.City;
//                     VendorPost := RecVendor."Post Code";

//                 end;


//                 TDSEntries.Reset();
//                 TDSEntries.SetRange("Vendor No.", "TDS Entry"."Vendor No.");
//                 TDSEntries.Setfilter("TDS %", '<>%1', 0);
//                 TDSEntries.Setfilter("Posting Date", '<=%1', Today);
//                 if TDSEntries.FindSet() then begin
//                     repeat
//                         Total_TDS_deducted_till_date += abs(TDSEntries."TDS Amount");
//                         TotalTrans += ABs(TDSEntries."Remaining TDS Amount");
//                     until TDSEntries.Next() = 0;
//                 end;




//                 RecPIH.Reset();
//                 RecPIH.SetRange("No.", "TDS Entry"."Document No.");
//                 if RecPIH.FindFirst() then begin


//                 end;

//                 RecTDSConncessinal.Reset();
//                 RecTDSConncessinal.SetRange(Section, "TDS Entry".Section);
//                 RecTDSConncessinal.SetRange("Vendor No.", "TDS Entry"."Vendor No.");
//                 // RecTDSConncessinal.SetRange("Concessional Code", "TDS Entry"."Concessional Code");
//                 if RecTDSConncessinal.FindFirst() then begin
//                     // if RecTDSConncessinal.Get("Vendor No.") then begin
//                     // ConCode := RecTDSConncessinal."Concessional Code";
//                     ConCertificate := RecTDSConncessinal."Certificate No.";
//                     LDCStartDate := RecTDSConncessinal."Start Date";
//                     LDCEndDate := RecTDSConncessinal."End Date";
//                     BusinessVol := RecTDSConncessinal.BusinessVolume;

//                     // end;
//                 end;

//                 RecGL.reset();
//                 RecGL.SetRange("Document Type", "TDS Entry"."Document Type");
//                 RecGL.SetRange("Document No.", "TDS Entry"."Document No.");
//                 RecGL.SetRange("G/L Account No.", "TDS Entry"."Account No.");
//                 if RecGL.FindFirst() then begin
//                     // THC_No := RecGL."THC No";

//                     VendorInVNo := RecGL."External Document No.";

//                     ShD1 := RecGL."Global Dimension 1 Code";
//                     ShD2 := RecGL."Global Dimension 2 Code";
//                     LocationCode := RecGL."Global Dimension 1 Code";
//                     if RecLocation.Get(LocationCode) then;
//                 end;


//                 ThresoldAmt := 0;
//                 TdsRatesNew.Reset();
//                 TdsRatesNew.SetRange("TDS Section", "TDS Entry".Section);
//                 TdsRatesNew.SetRange("Concessional Code", "TDS Entry"."Concessional Code");
//                 TdsRatesNew.SetRange("Assessee Code", "TDS Entry"."Assessee Code");
//                 TdsRatesNew.SetFilter("Effective Date", '..%1', "TDS Entry"."Posting Date");
//                 IF TdsRatesNew.FINDLAST THEN
//                     ThresoldAmt := TdsRatesNew."TDS Threshold Amount"
//                 ELSE
//                     ThresoldAmt := 0; // Or leave blank if required



//                 // if TdsRatesNew.FindFirst() then begin
//                 //     ThresoldAmt := TdsRatesNew."TDS Threshold Amount";
//                 // end;








//             end;
//         }
//     }

//     requestpage
//     {
//         AboutTitle = 'Teaching tip title';
//         AboutText = 'Teaching tip content';
//         layout
//         {
//             area(Content)
//             {
//                 group(filter)
//                 {
//                     ShowCaption = false;
//                     field(FromDate; FromDate)
//                     {
//                         Caption = 'From Date';
//                         ApplicationArea = all;
//                     }
//                     field(ToDate; ToDate)
//                     {
//                         Caption = 'To Date';
//                         ApplicationArea = all;
//                     }

//                     field("TDS Section"; TDSSection)
//                     {
//                         TableRelation = "TDS Section".Code;
//                     }
//                 }
//             }
//         }


//     }



//     var
//         myInt: Integer;

//     Var

//         tax: Record "Tax Rate Value";
//         ThresoldAmt: Decimal;
//         TdsRatesNew: Record "TDS Rates New";
//         THC_No: Code[50];
//         VendorADd: Text;

//         VendorName: Text;
//         VendorPost: Code[20];
//         VendorInVNo: Code[20];
//         Sections: Record "TDS Section";
//         TDSSection: Code[20];
//         RecPIH: Record "Purch. Inv. Header";
//         ShD1: Code[20];
//         ShD2: Code[20];
//         LocationCode: Code[20];
//         RecVendor: Record Vendor;
//         FromDate: Date;
//         ToDate: Date;
//         TDSEntryRec: Record "TDS Entry";
//         TDSAmount: Decimal;
//         TDSPer: Decimal;
//         RecLocation: Record Location;
//         RecTDSConncessinal: Record "TDS Concessional Code";
//         ConCode: Code[20];
//         PosDate: Date;
//         Specified_Person: Text;
//         Period: Text;
//         ConCertificate: Text;
//         LDCStartDate: Date;
//         LDCEndDate: Date;
//         BusinessVol: Decimal;
//         RecTDSRates: Record "Tax Rate";
//         ReportName: Label 'TDS Report';
//         TDSEntries: Record "TDS Entry";
//         Total_TDS_deducted_till_date: Decimal;
//         TaxTransactionValue: Record "Tax Transaction Value";
//         VendorLedger: Record "Vendor Ledger Entry";
//         RecGL: Record "G/l Entry";
//         TotalTrans: Decimal;

// }

