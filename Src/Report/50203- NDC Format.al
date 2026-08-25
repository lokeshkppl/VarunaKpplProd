report 50203 "NDC Format"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = 'Src/ReportLayout/NDC_Format.rdl';

    dataset
    {
        dataitem("Vendor Ledger Entry"; "Vendor Ledger Entry")
        {
            column(Vendor_No_; "Vendor No.") { }
            column(Vendor_Name; 'M/s' + ' ' + "Vendor Name") { }
            column(VendorAdd; RecVendor.Address + ' ' + RecVendor."Address 2") { }
            column(RecVendorBalance; Abs(Balance)) { }
            column(VendorCity; VendorCity + ' ' + VendorPostCode + ' ' + State) { }
            column(Country; countryname) { }
            column(companyInfoName; RecompanyInfo.Name) { }
            column(RecompanyInfoAdd; RecompanyInfo.Address) { }
            column(RecompanyInfoAdd2; RecompanyInfo."Address 2") { }
            column(RecompanyInfoCity; RecompanyInfo.City + ' ' + RecompanyInfo."Post Code") { }
            column(RecompanyInfoCountry; CompanyCOuntry) { }
            column(Year; Year) { }
            trigger OnAfterGetRecord()
            var
                RecVendor: Record Vendor;
            begin
                VendorPostCode := '';
                VendorCity := '';
                CountryName := '';
                State := '';
                CountryName := '';
                Year := '';
                FiscalMonth := 0;
                FiscalYear := 0;
                CompanyCOuntry := '';
                Balance := 0;

                if RecompanyInfo.get(RecCountry.code) then;
                RecCountry.Reset();
                RecCountry.SetRange(Code, RecompanyInfo."Country/Region Code");
                if RecCountry.FindFirst() then begin
                    CompanyCOuntry := RecCountry.Name;
                end;


                FiscalMonth := Date2DMY(Today, 2);
                FiscalYear := Date2DWY(today, 3);
                if FiscalMonth <= 3 then
                    FiscalYear := FiscalYear - 1
                else
                    FiscalYear := FiscalYear;

                Year := Format(FiscalYear + 1);



                if RecVendor.Get("Vendor No.") then begin
                    RecVendor.CalcFields("Balance (LCY)");
                    Balance := RecVendor."Balance (LCY)";
                    RecPostCode.Reset();
                    RecPostCode.SetRange(code, RecVendor."Post Code");
                    if RecPostCode.FindFirst() then begin
                        VendorPostCode := RecPostCode.Code;
                        VendorCity := RecPostCode.City;
                        State := RecPostCode."State Name";
                        RecCountry.Reset();
                        RecCountry.SetRange(code, RecPostCode."Country/Region Code");
                        if RecCountry.FindFirst() then begin
                            CountryName := RecCountry.Name;
                        end;
                    end;
                end;

            end;

        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    // field(Name; SourceExpression)
                    // {

                    // }
                }
            }
        }


    }



    var
        myInt: Integer;
        RecVendor: Record Vendor;
        Balance: Decimal;
        CompanyCOuntry: Text;
        RecPostCode: Record "Post Code";
        RecCountry: Record "Country/Region";
        VendorPostCode: Code[20];
        CountryName, State : Text;
        VendorCity: Text;
        FiscalYear, FiscalMonth : Integer;
        Year: Text;
        RecompanyInfo: Record "Company Information";

    trigger OnPreReport()
    begin
        RecompanyInfo.get;
    end;

}