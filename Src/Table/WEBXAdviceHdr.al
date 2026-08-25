table 50028 VIL_Advice_Hdr
{
    Caption = 'VIL_Advice_Hdr';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Adviceno; Code[100])
        {
            Caption = 'Adviceno';
        }
        field(2; AdviceDt; DateTime)
        {
            Caption = 'AdviceDt';
        }
        field(3; Advicetype; Text[1])
        {
            Caption = 'Advicetype';
        }
        field(4; RaisedOn; Text[50])
        {
            Caption = 'RaisedOn';
        }
        field(5; RaisedBy; Text[50])
        {
            Caption = 'RaisedBy';
        }
        field(6; Advice_Amount; Decimal)
        {
            Caption = 'Advice_Amount';
        }
        field(7; Adjusted_Amount; Decimal)
        {
            Caption = 'Adjusted_Amount';
        }
        field(8; Reason; Text[250])
        {
            Caption = 'Reason';
        }
        field(9; credit_account; Text[15])
        {
            Caption = 'credit_account';
        }
        field(10; Enclosed; Text[250])
        {
            Caption = 'Enclosed';
        }
        field(11; Advice_Cancel; Text[1])
        {
            Caption = 'Advice_Cancel';
        }
        field(12; Finyear; Code[10])
        {
            Caption = 'Finyear';
        }
        field(13; Entrydt; DateTime)
        {
            Caption = 'Entrydt';
        }
        field(14; Againstadviceno; Text[50])
        {
            Caption = 'Againstadviceno';
        }
        field(15; AdvGenByCd; Text[50])
        {
            Caption = 'AdvGenByCd';
        }
        field(16; AdvGenByNm; Text[100])
        {
            Caption = 'AdvGenByNm';
        }
        field(17; AdvAccByCd; Text[50])
        {
            Caption = 'AdvAccByCd';
        }
        field(18; AdvAccByNm; Text[100])
        {
            Caption = 'AdvAccByNm';
        }
        field(19; AdvApprDt; DateTime)
        {
            Caption = 'AdvApprDt';
        }
        field(20; AdvRecvDt; DateTime)
        {
            Caption = 'AdvRecvDt';
        }
        field(21; RecvLocCd; Text[50])
        {
            Caption = 'RecvLocCd';
        }
        field(22; SendLocCd; Text[50])
        {
            Caption = 'SendLocCd';
        }
        field(23; Entryby; Text[50])
        {
            Caption = 'Entryby';
        }
        field(24; AdvApprByCd; Text[50])
        {
            Caption = 'AdvApprByCd';
        }
        field(25; AdvApprByNm; Text[100])
        {
            Caption = 'AdvApprByNm';
        }
        field(26; adviceStatus; Text[20])
        {
            Caption = 'adviceStatus';
        }
        field(27; AdvApprBrCd; Text[50])
        {
            Caption = 'AdvApprBrCd';
        }
        field(28; AdvAccBrCd; Text[50])
        {
            Caption = 'AdvAccBrCd';
        }
        field(29; AdvRecvByCd; Text[50])
        {
            Caption = 'AdvRecvByCd';
        }
        field(30; AdvRecvByNm; Text[100])
        {
            Caption = 'AdvRecvByNm';
        }
        field(31; fromAcccode; Code[7])
        {
            Caption = 'fromAcccode';
        }
        field(32; Fromaccdesc; Code[100])
        {
            Caption = 'Fromaccdesc';
        }
        field(33; Toacccode; Code[7])
        {
            Caption = 'Toacccode';
        }
        field(34; Toaccdesc; Code[100])
        {
            Caption = 'Toaccdesc';
        }
        field(35; AdvAccDt; DateTime)
        {
            Caption = 'AdvAccDt';
        }
        field(36; Raiseacccode; Code[7])
        {
            Caption = 'Raiseacccode';
        }
        field(37; Raiseaccdesc; Text[100])
        {
            Caption = 'Raiseaccdesc';
        }
        field(38; Cancel_Reason; Text[250])
        {
            Caption = 'Cancel_Reason';
        }
        field(39; Cancelby; Text[50])
        {
            Caption = 'Cancelby';
        }
        field(40; cancel_date; DateTime)
        {
            Caption = 'cancel_date';
        }
        field(41; COMPANY_CODE; Text[50])
        {
            Caption = 'COMPANY_CODE';
        }
        field(42; Raise_Company_Code; Text[50])
        {
            Caption = 'Raise_Company_Code';
        }
        field(43; LASTEDITDATE; DateTime)
        {
            Caption = 'LASTEDITDATE';
        }
        field(44; Emistbillno; Text[100])
        {
            Caption = 'Emistbillno';
        }
        field(45; Vehicleno; Text[50])
        {
            Caption = 'Vehicleno';
        }
        field(46; adviceID; Integer)
        {

        }
        field(47; "Error Message"; Text[250])
        {

        }
        field(48; "Error"; Boolean)
        {

        }
        field(49; "Gen Journal Acknowledge"; Code[20])
        {

        }
        field(50; "Gen Journal Raise"; Code[20])
        {

        }
        field(51; "Raised"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(52; "Cancel"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(53; "Acknowledge"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(54; "Gen Journal Cancel"; Code[20])
        {

        }


    }
    keys
    {
        key(PK; adviceID)
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    begin
        if Format(AdvAccDt) = '01-01-1900 05:30' then
            AdvAccDt := 0DT;
        if Format(cancel_date) = '01-01-1900 05:30' then
            cancel_date := 0DT;
    end;
}
