xmlport 50051 "Export Purchase Invoice"
{
    Direction = Export;
    FieldDelimiter = '<None>';
    Format = VariableText;
    FormatEvaluate = Legacy;
    TableSeparator = '<NewLine>';
    TextEncoding = MSDOS;
    UseRequestPage = false;

    schema
    {
        textelement(Root)
        {
            tableelement(Company; Integer)
            {
                SourceTableView = SORTING(Number) ORDER(Ascending) WHERE(Number = CONST(1));
                textattribute(PostingDate)
                {
                    trigger OnBeforePassVariable()
                    begin
                        PostingDate := BulkPI.FIELDCAPTION("Posting Date");
                    end;
                }
                textattribute(VendorCode)
                {
                    trigger OnBeforePassVariable()
                    begin
                        VendorCode := BulkPI.FIELDCAPTION("Vendor Code");
                    end;
                }


                textattribute(VendorInvoiceNo)
                {
                    trigger OnBeforePassVariable()
                    begin
                        VendorInvoiceNo := BulkPI.FIELDCAPTION("Vendor Invoice No.");
                    end;
                }
                textattribute(GLcode)
                {
                    trigger OnBeforePassVariable()
                    begin
                        GLcode := BulkPI.FIELDCAPTION("GL Code");
                    end;
                }
                textattribute(Quantity)
                {
                    trigger OnBeforePassVariable()
                    begin
                        Quantity := BulkPI.FIELDCAPTION(Quantity);
                    end;
                }
                textattribute(Location)
                {
                    trigger OnBeforePassVariable()
                    begin
                        Location := BulkPI.FIELDCAPTION(Location);
                    end;
                }
                textattribute(UnitePrice)
                {
                    trigger OnBeforePassVariable()
                    begin
                        UnitePrice := BulkPI.FIELDCAPTION("Unit Price");
                    end;
                }
                // textattribute(DepartmentCode)
                // {
                //     trigger OnBeforePassVariable()
                //     begin
                //         DepartmentCode := BulkPI.FIELDCAPTION("Department Code");
                //     end;
                // }
                textattribute(MonthCode)
                {
                    trigger OnBeforePassVariable()
                    begin
                        MonthCode := BulkPI.FIELDCAPTION("Month Code");
                    end;
                }
                textattribute(GSTGroupCode)
                {
                    trigger OnBeforePassVariable()
                    begin
                        GSTGroupCode := BulkPI.FIELDCAPTION("GST Group");
                    end;
                }
                textattribute(HSNCode)
                {
                    trigger OnBeforePassVariable()
                    begin
                        HSNCode := BulkPI.FIELDCAPTION("HSN/SAC Code");
                    end;
                }
                textattribute(TdsSection)
                {
                    trigger OnBeforePassVariable()
                    begin
                        TdsSection := BulkPI.FIELDCAPTION("TDS Section");
                    end;
                }
                
                textattribute(InsurenceNo)
                {
                    trigger OnBeforePassVariable()
                    begin
                        InsurenceNo := BulkPI.FIELDCAPTION("Insurence No");
                    end;
                }
            }
        }
    }


    requestpage
    {
        layout
        {
            area(content)
            {
                group(GroupName)
                {
                    // field(Name; SourceExpression)
                    // {

                    // }
                }
            }
        }

        actions
        {
            area(processing)
            {
                action(ActionName)
                {

                }
            }
        }
    }

    trigger OnPreXmlPort()
    begin
        CLEAR(RowNo);
    end;

    trigger OnPostXmlPort()
    begin
        // Message('Bulk Sales Data import has been successfully finished.')
    end;

    var
        RowNo: Integer;

        BulkPI: Record "Bulk Purchase Invoice Data";


}