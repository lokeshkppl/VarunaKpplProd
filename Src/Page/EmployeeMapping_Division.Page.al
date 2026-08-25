page 50092 "Employee Mapping Division"
{
    ApplicationArea = All;
    Caption = 'Employee Mapping Division';
    PageType = List;
    SourceTable = "Employee Mapping Division";
    UsageCategory = Lists;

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
                    trigger OnDrillDown()
                    var
                        rec_usermaster: Record "User Master";
                    begin
                        rec_usermaster.Reset();
                        rec_usermaster.SetRange("User Id", Rec."Emp Id");
                        if Page.RunModal(Page::"User Master", rec_usermaster) = Action::LookupOK then
                            Rec."Emp Id" := Format(rec_usermaster."User Id");
                    end;
                }
                field(EmpName; EmpName)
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
                    trigger OnDrillDown()
                    var
                        Dimval: Record "Dimension Value";
                        getCompId: Integer;
                    begin
                        Dimval.Reset();
                        Dimval.SetRange("Dimension Code", 'DIVISION');
                        Evaluate(getCompId, Rec."Company Id");
                        Dimval.SetRange("Staging Code", getCompId);
                        if Page.RunModal(Page::"Dimension Values", Dimval) = Action::LookupOK then
                            Rec."Company Id" := Format(Dimval."Staging Code");
                    end;
                }
                field(DimName; DimName)
                {
                    ApplicationArea = all;
                }
                field(CreatedBy; Rec.CreatedBy)
                {
                    ToolTip = 'Specifies the value of the CreatedBy field.', Comment = '%';
                    trigger OnDrillDown()
                    var
                        rec_usermaster: Record "User Master";
                    begin
                        rec_usermaster.Reset();
                        rec_usermaster.SetRange("User Id", Rec.CreatedBy);
                        if Page.RunModal(Page::"User Master", rec_usermaster) = Action::LookupOK then
                            Rec.CreatedBy := Format(rec_usermaster."User Id");
                    end;
                }
                field(CreatedByName; CreatedByName)
                {
                    ApplicationArea = all;
                }
                field(CreatedOn; Rec.CreatedOn)
                {
                    ToolTip = 'Specifies the value of the CreatedOn field.', Comment = '%';
                }
                field("Default Company Id"; Rec."Default Company Id")
                {
                    ToolTip = 'Specifies the value of the Default Company Id field.', Comment = '%';
                    trigger OnDrillDown()
                    var
                        Dimval: Record "Dimension Value";
                        getCompId: Integer;
                    begin
                        Dimval.Reset();
                        Dimval.SetRange("Dimension Code", 'DIVISION');
                        Evaluate(getCompId, Rec."Default Company Id");
                        Dimval.SetRange("Staging Code", getCompId);
                        if Page.RunModal(Page::"Dimension Values", Dimval) = Action::LookupOK then
                            Rec."Default Company Id" := Format(Dimval."Staging Code");
                    end;
                }
                field(CompName; CompName)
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






