xmlport 70080 "Bank Account Rec. Line"
{
    Format = VariableText;
    Direction = Import;
    TextEncoding = UTF8;
    UseRequestPage = false;
    TableSeparator = '<NweLine>';
    schema
    {
        textelement(Root)
        {
            tableelement(BankAccRecoLine; "Bank Acc. Reconciliation Line")
            {
                textelement(Type) { }
                fieldelement(Clearingdate; BankAccRecoLine."Transaction Date")
                {
                    trigger OnAfterAssignField()
                    begin
                        BankAccRecoLine."Bank Clearing Date" := BankAccRecoLine."Transaction Date";
                    end;

                }


                textelement(chequeNo)
                {
                    trigger OnAfterAssignVariable()
                    begin
                        BankAccRecoLine."Check No." := CopyStr(chequeNo, 1, 20);

                    end;
                }
                fieldelement(Amount; BankAccRecoLine."Statement Amount") { }
                fieldelement(Description; BankAccRecoLine.Description)
                {
                }
                fieldelement(UTRNo; BankAccRecoLine."UTR No.") { }
                trigger OnAfterInitRecord()
                var
                    BankAccReconciliationLine: Record "Bank Acc. Reconciliation Line";
                begin
                    if IsFirstline then begin
                        IsFirstline := false;
                        currXMLport.Skip();

                    end else begin
                        BankAccReconciliationLine.Reset();
                        BankAccReconciliationLine.SetRange("Statement Type", StatementType);
                        BankAccReconciliationLine.SetRange("Statement No.", StatementNo);
                        BankAccReconciliationLine.SetRange("Bank Account No.", BankAccNo);
                        If BankAccReconciliationLine.FindLast() then
                            LineNo := BankAccReconciliationLine."Statement Line No." + 10000
                        Else
                            LineNo := 10000;
                        BankAccRecoLine."Bank Account No." := BankAccNo;
                        BankAccRecoLine."Statement No." := StatementNo;
                        BankAccRecoLine."Statement Line No." := LineNo;

                    end;
                end;

            }

        }
    }


    requestpage
    {
        actions
        {

        }
    }
    trigger OnPreXmlPort()
    begin
        IsFirstline := true;
        // LineNo := 10000;
    end;

    trigger OnPostXmlPort()
    begin
        MESSAGE('Data Is Successfully Imported');
    end;

    procedure InsertDataPrimary(_BankAccNo: Code[20]; _StatementNo: Code[20]; _statementype: Enum "Bank Acc. Rec. Stmt. Type")
    begin
        BankAccNo := _BankAccNo;
        StatementNo := _StatementNo;
        StatementType := _statementype;
    end;

    var
        IsFirstline: Boolean;
        BankAccNo: Code[20];
        "Bank Clearing Date": Date;
        StatementNo: Code[20];
        LineNo: Integer;
        StatementType: Enum "Bank Acc. Rec. Stmt. Type";

}