page 50220 "Charge Master"
{
    ApplicationArea = All;
    Caption = 'Charge Master';
    PageType = List;
    SourceTable = "Charge Master";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Charge Id"; Rec."Charge Id")
                {
                    ToolTip = 'Specifies the value of the Charge Id field.', Comment = '%';
                }
                field("Charge Code"; Rec."Charge Code")
                {
                    ToolTip = 'Specifies the value of the Charge Code field.', Comment = '%';
                }
                field("Charge Name"; Rec."Charge Name")
                {
                    ToolTip = 'Specifies the value of the Charge Name field.', Comment = '%';
                }
                field(AccCode; Rec.AccCode)
                {
                    ToolTip = 'Specifies the value of the AccCode field.', Comment = '%';
                }
                field(BasedOn; Rec.BasedOn)
                {
                    ToolTip = 'Specifies the value of the BasedOn field.', Comment = '%';
                }


                field("ChargeType Id"; Rec."ChargeType Id")
                {
                    ToolTip = 'Specifies the value of the ChargeType Id field.', Comment = '%';
                }
                field(CreatedBy; Rec.CreatedBy)
                {
                    ToolTip = 'Specifies the value of the CreatedBy field.', Comment = '%';
                }
                field(CreatedByName; CreatedByName)
                {
                    ApplicationArea = all;
                }
                field(CreatedOn; Rec.CreatedOn)
                {
                    ToolTip = 'Specifies the value of the CreatedOn field.', Comment = '%';
                }
                field(IsActive; Rec.IsActive)
                {
                    ToolTip = 'Specifies the value of the IsActive field.', Comment = '%';
                }
                field(Narration; Rec.Narration)
                {
                    ToolTip = 'Specifies the value of the Narration field.', Comment = '%';
                }
                field("Operator Sign"; Rec."Operator Sign")
                {
                    ToolTip = 'Specifies the value of the Operator Sign field.', Comment = '%';
                }
                field(SGstApplicable; Rec.SGstApplicable)
                {
                    ToolTip = 'Specifies the value of the SGstApplicable field.', Comment = '%';
                }
                field("Updated By"; Rec."Updated By")
                {
                    ToolTip = 'Specifies the value of the Updated By field.', Comment = '%';
                }
                field(UpdatedBy; UpdatedBy)
                {
                    ApplicationArea = all;
                }
                field("Updated On"; Rec."Updated On")
                {
                    ToolTip = 'Specifies the value of the Updated On field.', Comment = '%';
                }
            }
        }
    }
    trigger OnAfterGetRecord()
    begin

        UpdatedBy := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec."Updated By");
        if Rec_userMaster.FindFirst() then begin
            UpdatedBy := Rec_userMaster.Name;
        end;

        CreatedByName := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec.CreatedBy);
        if Rec_userMaster.FindFirst() then begin
            CreatedByName := Rec_userMaster.Name;
        end;
    end;

    var
        UpdatedBy: Text[100];
        CreatedByName: Text[100];
        Rec_userMaster: Record "User Master";
}








