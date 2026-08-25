tableextension 50128 "User Setup Ext" extends "User Setup"
{
    fields
    {
        field(50100; "Unlimited Purch. Req. Appr."; Boolean)
        {
            Caption = 'Unlimited Purch. Req. Appr.';
            DataClassification = ToBeClassified;
        }
        field(50101; "Purch. Req. Amt Approval Limit"; Decimal)
        {
            Caption = 'Purch. Req. Amt Approval Limit';
            DataClassification = ToBeClassified;
        }
    }
}
