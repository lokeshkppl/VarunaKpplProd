page 50001 Stg_VIL_General_Master
{
    ApplicationArea = All;
    Caption = 'Stg_VIL_General_Master';
    PageType = List;
    SourceTable = Stg_VIL_General_Master;
    UsageCategory = Lists;
  
    DeleteAllowed = false;
    InsertAllowed = true;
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
                field(Error; Rec.Error) { }
                field("Error Message"; Rec."Error Message") { }
                field("Gen Created"; Rec."Gen Created")
                {
                    ApplicationArea = all;
                }
                field("Gen No."; Rec."Gen No.")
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
                    Integration.ProcessGeneralmMster();
                end;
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


