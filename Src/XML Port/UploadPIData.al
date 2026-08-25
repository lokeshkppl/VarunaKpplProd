xmlport 50052 "Upload PI Data"
{
    Direction = Import;
    FieldDelimiter = '<None>';
    Format = VariableText;
    FormatEvaluate = Legacy;
    TableSeparator = '<NewLine>';
    TextEncoding = MSDOS;
    UseRequestPage = false;

    schema
    {
        textelement(NodeName1)
        {
            tableelement(BulkPIData; "Bulk Purchase Invoice Data")
            {
                // fieldelement(PurhcaseType; BulkPIData."Purchase Type")
                // {
                // }
                fieldelement(PostingDate; BulkPIData."Posting Date")
                {
                }
                fieldelement(VendorCode; BulkPIData."Vendor Code")
                {
                }

                fieldelement(VendorInoviceNo; BulkPIData."Vendor Invoice No.")
                {
                }
                fieldelement(GlCode; BulkPIData."GL Code")
                {
                }

                fieldelement(Quantity; BulkPIData.Quantity)
                {
                }
                fieldelement(Location; BulkPIData.Location)
                {
                }
                fieldelement(UnitPrice; BulkPIData."Unit Price")
                {
                }
                fieldelement(MonthCode; BulkPIData."Month Code")
                {
                }

                fieldelement(GSTGroupCode; BulkPIData."GST Group")
                {
                }
                fieldelement(HSNCode; BulkPIData."HSN/SAC Code")
                {
                }
                fieldelement(TDSSection; BulkPIData."TDS Section")
                {
                }

                fieldelement(InsurenceNo; BulkPIData."Insurence No") { }
                trigger OnAfterInitRecord()
                begin
                    RowNo += 1;
                    IF RowNo = 1 THEN
                        currXMLport.SKIP;
                end;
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
        Message('Bulk Sales Data import has been successfully finished.')
    end;

    var
        RowNo: Integer;



}