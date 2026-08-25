page 50225 "General Master"
{
    ApplicationArea = All;
    Caption = 'General Master';
    PageType = List;
    SourceTable = "General Master";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {

                field("Code ID"; Rec."Code ID")
                {
                    ToolTip = 'Specifies the value of the Code ID field.', Comment = '%';
                }
                field("Code Description"; Rec."Code Description")
                {
                    ToolTip = 'Specifies the value of the Code Description field.', Comment = '%';
                }
                field("Code Type"; Rec."Code Type")
                {
                    ToolTip = 'Specifies the value of the Code Type field.', Comment = '%';
                }
                field(CodeAccess; Rec.CodeAccess)
                {
                    ToolTip = 'Specifies the value of the CodeAccess field.', Comment = '%';
                }
                field("Date And Time"; Rec."Date And Time")
                {
                    ToolTip = 'Specifies the value of the Date & Time field.', Comment = '%';
                }
                field("Entry By"; Rec."Entry By")
                {
                    ToolTip = 'Specifies the value of the Entry By field.', Comment = '%';
                    trigger OnDrillDown()
                    var
                        Stg_VIL_General_Master: Record Stg_VIL_General_Master;
                        Stg_VIL_Mst_Users: Record Stg_VIL_Mst_Users;
                        GetEntID: Integer;
                    begin
                        if Stg_VIL_General_Master.Get(Rec."Gen ID") then begin
                            if Stg_VIL_General_Master."Entry By" <> '' then
                                Evaluate(GetEntID, Stg_VIL_General_Master."Entry By");
                            Stg_VIL_Mst_Users.SetRange(Id, GetEntID);
                            if Page.RunModal(Page::Stg_VIL_Mst_Users, Stg_VIL_Mst_Users) = Action::LookupOK then
                                Rec."Entry By" := Format(Stg_VIL_Mst_Users.Id);
                        end;
                    end;
                }
                field(EntryByName; EntryByName)
                {
                    ApplicationArea = all;
                }
                field("Gen ID"; Rec."Gen ID")
                {
                    ToolTip = 'Specifies the value of the Gen ID field.', Comment = '%';
                }
                field(IsActive; Rec.IsActive)
                {
                    ToolTip = 'Specifies the value of the IsActive field.', Comment = '%';
                }
                field(LastUpdatedBy; Rec.LastUpdatedBy)
                {
                    ToolTip = 'Specifies the value of the LastUpdatedBy field.', Comment = '%';
                    trigger OnDrillDown()
                    var
                        Stg_VIL_General_Master: Record Stg_VIL_General_Master;
                        Stg_VIL_Mst_Users: Record Stg_VIL_Mst_Users;
                        GetEntID: Integer;
                    begin
                        if Stg_VIL_General_Master.Get(Rec."Gen ID") then begin
                            if Stg_VIL_General_Master.LastUpdatedBy <> '' then
                                Evaluate(GetEntID, Stg_VIL_General_Master.LastUpdatedBy);
                            Stg_VIL_Mst_Users.SetRange(Id, GetEntID);
                            if Page.RunModal(Page::Stg_VIL_Mst_Users, Stg_VIL_Mst_Users) = Action::LookupOK then
                                Rec.LastUpdatedBy := Format(Stg_VIL_Mst_Users.Id);
                        end;
                    end;
                }
                field(UpdatedBy; UpdatedBy)
                {
                    ApplicationArea = all;
                }
                field(LastUpdatedDate; Rec.LastUpdatedDate)
                {
                    ToolTip = 'Specifies the value of the LastUpdatedDate field.', Comment = '%';
                }
                field("Status Code"; Rec."Status Code")
                {
                    ToolTip = 'Specifies the value of the Status Code field.', Comment = '%';
                }

            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        UpdatedBy := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec.LastUpdatedBy);
        if Rec_userMaster.FindFirst() then begin
            UpdatedBy := Rec_userMaster.Name;
        end;
        EntryByName := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec."Entry By");
        if Rec_userMaster.FindFirst() then begin
            EntryByName := Rec_userMaster.Name;
        end;
    end;

    var
        UpdatedBy: Text[100];
        EntryByName: Text[100];
        Rec_userMaster: Record "User Master";
}



