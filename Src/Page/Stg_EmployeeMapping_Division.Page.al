page 50008 Stg_EmployeeMapping_Division
{
    ApplicationArea = All;
    Caption = 'Stg_EmployeeMapping_Division';
    PageType = List;
    SourceTable = Stg_EmployeeMapping_Division;
    UsageCategory = Lists;
    DeleteAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("SR No."; Rec."SR No.")
                {
                    ToolTip = 'Specifies the value of the SR No. field.', Comment = '%';
                }
                field("Emp Id"; Rec."Emp Id")
                {
                    ToolTip = 'Specifies the value of the Emp Id field.', Comment = '%';
                }
                field(EmpName; EmpName)//alka
                {
                    ApplicationArea = all;
                }
                field("Active Flag"; Rec."Active Flag")
                {
                    ToolTip = 'Specifies the value of the Active Flag field.', Comment = '%';
                }
                field("Company Id"; Rec."Company Id")
                {
                    ToolTip = 'Specifies the value of the Company Id field.', Comment = '%';
                }
                field(DimName;DimName)//alka
                {
                    ApplicationArea=all;
                }
                field(CreatedBy; Rec.CreatedBy)
                {
                    ToolTip = 'Specifies the value of the CreatedBy field.', Comment = '%';
                }
                field(CreatedByName;CreatedByName)
                {
                    ApplicationArea=all;
                }
                field(CreatedOn; Rec.CreatedOn)
                {
                    ToolTip = 'Specifies the value of the CreatedOn field.', Comment = '%';
                }
                field("Default Company Id"; Rec."Default Company Id")
                {
                    ToolTip = 'Specifies the value of the Default Company Id field.', Comment = '%';
                }
                field(CompName;CompName)//alka
                {
                    ApplicationArea=all;
                }
                field(Error; Rec.Error) { }
                field("Error Message"; Rec."Error Message") { }
                field("Emp Created"; Rec."Emp Created")
                {
                    ApplicationArea = all;
                }
                field("Emp No."; Rec."Emp No.")
                {
                    ApplicationArea = all;
                }

            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Process Entry")
            {
                Image = Process;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                var
                    Integration: Codeunit "Staning Table Data Process";
                begin
                    Integration.ProcessEmployeeMapDivisionTransaction();
                end;
            }
            action("Re-Process Entry")
            {
                Image = Replan;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                var
                    Integration: Codeunit "Staning Table Data Process";
                    Stg_EmployeeMapping_Division: Record "Stg_EmployeeMapping_Division";
                begin
                    CurrPage.SetSelectionFilter(Stg_EmployeeMapping_Division);
                    if Stg_EmployeeMapping_Division.FindSet() then begin
                        repeat
                            if Stg_EmployeeMapping_Division."Emp Created" then
                                Error('Reprocessing is not possible once the Employee has been Created.');
                            if not Stg_EmployeeMapping_Division.Error then
                                Error('Please process the entries first.');
                            Stg_EmployeeMapping_Division.Error := false;
                            Stg_EmployeeMapping_Division."Error Message" := '';
                            Stg_EmployeeMapping_Division.Modify();
                        until Stg_EmployeeMapping_Division.Next() = 0;
                        Integration.ProcessEmployeeMapDivisionTransaction();
                    end;
                    CurrPage.Update();
                end;
            }
        }
    }
    trigger OnAfterGetRecord()
    var
        Branchid: Integer;
        Zoneid: Integer;
    begin
        EmpName := '';
        Rec_Employee.Reset();
        Rec_Employee.SetRange("No.", Rec."Emp Id");
        if Rec_Employee.FindFirst() then begin
            EmpName := Rec_Employee."Search Name";
        end;


        DimName := '';
        Rec_DimValue.Reset();
        Evaluate(Branchid, Rec."Company Id");
        if (Rec."Company Id" <> '') AND (Rec."Company Id" <> '0') then
            Rec_DimValue.SetRange("Dimension Code", 'DIVISION');
        Rec_DimValue.SetRange("Staging Code", Branchid);
        if Rec_DimValue.FindFirst() then begin
            DimName := Rec_DimValue.Name;
        end;

        CompName := '';
        Rec_DimValue.Reset();
        Evaluate(Zoneid, Rec."Default Company Id");
        if (Rec."Default Company Id" <> '') AND (Rec."Default Company Id" <> '0') then
            Rec_DimValue.SetRange("Dimension Code", 'DIVISION');
        Rec_DimValue.SetRange("Staging Code", Zoneid);
        if Rec_DimValue.FindFirst() then begin
            DimName := Rec_DimValue.Name;
        end;

        CreatedByName := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec.CreatedBy);
        if Rec_userMaster.FindFirst() then begin
            CreatedByName := Rec_userMaster.Name;
        end;
    end;

    var
        Rec_Employee: Record Employee;
        EmpName: Text;
        Rec_DimValue: Record "Dimension Value";
        DimName: Text;
        Rec_Loc: Record Location;
        CompName: Text;
        CreatedByName: Text[100];
        Rec_userMaster: Record "User Master";


}





