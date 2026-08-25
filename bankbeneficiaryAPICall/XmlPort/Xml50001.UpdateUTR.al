xmlport 70061 "Bank Ledger Update"
{
    Caption = 'Bank Ledger Update';
    Direction = Import;
    Format = VariableText;

    UseRequestPage = false;

    schema
    {
        textelement(Root)
        {

            tableelement(Upload; "Bank Account Ledger Entry")
            {
                AutoSave = false;
                XmlName = 'Line';

                fieldelement(DocumentNo; Upload."Document No.")
                {
                    MinOccurs = Zero;
                }
                fieldelement(CustomValue; Upload."UTR No.")
                {
                    MinOccurs = Zero;
                }

                trigger OnBeforeInsertRecord()
                var
                    BankAccLedg: Record "Bank Account Ledger Entry";
                begin
                    BankAccLedg.Reset();
                    BankAccLedg.SetRange("Document No.", Upload."Document No.");
                    if BankAccLedg.FindSet() then begin
                        repeat
                            BankAccLedg."UTR No." := Upload."UTR No.";
                            BankAccLedg.Modify(true);
                        until BankAccLedg.Next() = 0;
                    end;
                    CurrXmlPort.Skip();
                end;
            }
        }
    }



    var
        InfoTxt: Text;

    trigger OnPostXmlPort()
    begin
        Message('Update Done');
    end;

}
