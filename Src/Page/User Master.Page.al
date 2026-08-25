page 50316 "User Master"
{
    ApplicationArea = All;
    Caption = 'User Master';
    PageType = List;
    SourceTable = "User Master";
    UsageCategory = Lists;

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
                        Stg_VIL_Mst_Users.SetRange(Id, Rec.Id);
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
                        Stg_VIL_Mst_Users.SetRange(Id, Rec.Id);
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





