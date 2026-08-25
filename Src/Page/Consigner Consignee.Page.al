page 50210 "Consigner Consignee Master"
{
    ApplicationArea = All;
    Caption = 'Consigner Consignee Master';
    PageType = List;
    SourceTable = "Consigner Consignee Master";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(ConsiConseId; Rec.ConsiConseId)
                {
                    ToolTip = 'Specifies the value of the ConsiConseId field.', Comment = '%';
                }
                field("Address Id"; Rec."Address Id")
                {
                    ToolTip = 'Specifies the value of the Address Id field.', Comment = '%';
                }
                field(Addname; Addname)
                {
                    ApplicationArea = all;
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
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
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
                field(isActive; Rec.isActive)
                {
                    ToolTip = 'Specifies the value of the isActive field.', Comment = '%';
                }
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        Addname := '';
        Rec_ShipAdd.Reset();
        Rec_ShipAdd.SetRange(Code, Rec."Address Id");
        if Rec_ShipAdd.FindFirst() then begin
            Addname := Rec_ShipAdd.Name;
        end;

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
        Rec_ShipAdd: Record "Ship-to Address";
        Addname: Text;
        UpdatedBy: Text[100];
        CreatedByName: Text[100];
        Rec_userMaster: Record "User Master";
}





