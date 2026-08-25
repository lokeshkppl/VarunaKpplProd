page 50016 Stg_VIL_Mst_Users
{
    ApplicationArea = All;
    Caption = 'Stg_VIL_Mst_Users';
    PageType = List;
    SourceTable = Stg_VIL_Mst_Users;
    UsageCategory = Lists;

    DeleteAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("User Id"; Rec."User Id")
                {
                    ToolTip = 'Specifies the value of the User Id field.', Comment = '%';
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
                }
                field(Id; Rec.Id)
                {
                    ToolTip = 'Specifies the value of the Id field.', Comment = '%';
                }
                field("Branch Id"; Rec."Branch Id")
                {
                    ToolTip = 'Specifies the value of the Branch Id field.', Comment = '%';
                }
                field(LocName; LocName)//alka
                {
                    ApplicationArea = all;
                }
                field(DOJ_ORG; Rec.DOJ_ORG)
                {
                    ToolTip = 'Specifies the value of the DOJ_ORG field.', Comment = '%';
                }
                field(EmistID; Rec.EmistID)
                {
                    ToolTip = 'Specifies the value of the EmistID field.', Comment = '%';
                }
                field("Emp Id"; Rec."Emp Id")
                {
                    ToolTip = 'Specifies the value of the Emp Id field.', Comment = '%';
                }
                field(EntryBy; Rec.EntryBy)
                {
                    ToolTip = 'Specifies the value of the EntryBy field.', Comment = '%';
                    trigger OnDrillDown()
                    var
                        Stg_VIL_Mst_Users: Record Stg_VIL_Mst_Users;
                        GetEntID: Integer;
                    begin
                        Stg_VIL_Mst_Users.SetRange(Id, Stg_VIL_Mst_Users.Id);
                        if Page.RunModal(Page::Stg_VIL_Mst_Users, Stg_VIL_Mst_Users) = Action::LookupOK then
                            Rec.EntryBy := Format(Stg_VIL_Mst_Users.Id);
                    end;
                }
                field(EntrybyName; EntrybyName)//alka
                {
                    ApplicationArea = all;
                }
                field(EntryDate; Rec.EntryDate)
                {
                    ToolTip = 'Specifies the value of the EntryDate field.', Comment = '%';
                }
                field(Gender; Rec.Gender)
                {
                    ToolTip = 'Specifies the value of the Gender field.', Comment = '%';
                }

                field(LastUpdatedBy; Rec.LastUpdatedBy)
                {
                    ToolTip = 'Specifies the value of the LastUpdatedBy field.', Comment = '%';
                    trigger OnDrillDown()
                    var
                        Stg_VIL_Mst_Users: Record Stg_VIL_Mst_Users;
                        GetEntID: Integer;
                    begin
                        Stg_VIL_Mst_Users.SetRange(Id, Stg_VIL_Mst_Users.Id);
                        if Page.RunModal(Page::Stg_VIL_Mst_Users, Stg_VIL_Mst_Users) = Action::LookupOK then
                            Rec.LastUpdatedBy := Format(Stg_VIL_Mst_Users.Id);
                    end;

                }
                field(UpdatedByName; UpdatedByName)//alka
                {
                    ApplicationArea = all;
                }
                field(LastUpdatedDate; Rec.LastUpdatedDate)
                {
                    ToolTip = 'Specifies the value of the LastUpdatedDate field.', Comment = '%';
                }

                field("Phone No"; Rec."Phone No")
                {
                    ToolTip = 'Specifies the value of the Phone No field.', Comment = '%';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                }
                field(Processed; Rec.Processed)
                {
                    ApplicationArea = ALL;
                }
                field(Error; Rec.Error)
                {
                    ApplicationArea = all;
                }
                field("Error Message"; Rec."Error Message")
                {
                    ApplicationArea = all;
                }
                field("User Created"; Rec."User Created") { ApplicationArea = all; }
                field("User No."; Rec."User No.")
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
                    Integration.ProcessUserTransaction();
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
                    Stg_VIL_Mst_Users: Record Stg_VIL_Mst_Users;
                begin
                    CurrPage.SetSelectionFilter(Stg_VIL_Mst_Users);
                    if Stg_VIL_Mst_Users.FindSet() then begin
                        repeat
                            if Stg_VIL_Mst_Users."User Created" then
                                Error('Reprocessing is not possible once the User has been Created.');
                            if not Stg_VIL_Mst_Users.Error then
                                Error('Please process the entries first.');
                            Stg_VIL_Mst_Users.Error := false;
                            Stg_VIL_Mst_Users."Error Message" := '';
                            Stg_VIL_Mst_Users.Modify();
                        until Stg_VIL_Mst_Users.Next() = 0;
                        Integration.ProcessUserTransaction();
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
        LocName := '';
        Rec_Loc.Reset();
        Rec_Loc.SetRange("Loc Id", Rec."Branch Id");
        if Rec_Loc.FindFirst() then begin
            LocName := Rec_Loc.Name;
        end;

        UpdatedByName := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec.LastUpdatedBy);
        if Rec_userMaster.FindFirst() then begin
            UpdatedByName := Rec_userMaster.Name;
        end;

        EntrybyName := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec.EntryBy);
        if Rec_userMaster.FindFirst() then begin
            EntrybyName := Rec_userMaster.Name;
        end;
    end;

    var
        Rec_DimValue: Record "Dimension Value";
        DimName: Text;
        Rec_Loc: Record Location;
        LocName: Text;
        EntrybyName: Text;
        UpdatedByName: Text[100];
        Rec_userMaster: Record "User Master";
}





