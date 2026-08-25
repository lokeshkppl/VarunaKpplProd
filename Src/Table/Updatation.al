report 50003 "Updation"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;

    dataset
    {
        dataitem("Purchase Requisition Line"; "Purchase Requisition Line")
        {
            DataItemTableView = where(Type = const("G/L Account"));
            trigger OnAfterGetRecord()
            begin
                "FA GL No" := "No.";
                "Purchase Requisition Line".Modify();
            end;
        }
        dataitem("G/L Entry"; "G/L Entry")
        {
            RequestFilterFields = "Dimension Set ID";
            DataItemTableView = where("Emp Code" = filter(<> ''));
            trigger OnAfterGetRecord()
            var
                DimensionSetEntry: Record "Dimension Set Entry";
            begin
                DimensionSetEntry.SetRange("Dimension Set ID", "G/L Entry"."Dimension Set ID");
                DimensionSetEntry.SetRange("Dimension Code", 'EMPLOYEE');
                if DimensionSetEntry.FindFirst() then begin
                    DimensionSetEntry.VALIDATE("Dimension Value Code", "Emp Code");
                    DimensionSetEntry.Modify();
                end;
            end;
        }
    }

    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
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

        actions
        {
            area(processing)
            {
                action(LayoutName)
                {

                }
            }
        }
    }
    var
        myInt: Integer;
}