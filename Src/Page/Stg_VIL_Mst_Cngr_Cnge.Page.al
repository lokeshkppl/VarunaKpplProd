page 50010 Stg_VIL_Mst_Cngr_Cnge
{
    ApplicationArea = All;
    Caption = 'Stg_VIL_Mst_Cngr_Cnge';
    PageType = List;
    SourceTable = Stg_VIL_Mst_Cngr_Cnge;
    UsageCategory = Lists;

    DeleteAllowed = false;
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
                field(Error; Rec.Error) { }
                field("Error Message"; Rec."Error Message") { }
                field("Cngr Created"; Rec."Cngr Created")
                {
                    ApplicationArea = all;
                }
                field("Cngr No."; Rec."Cngr No.")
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
                    Integration.ProcessConsigneeTransaction();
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
                    Stg_VIL_Mst_Cngr_Cnge: Record "Stg_VIL_Mst_Cngr_Cnge";
                begin
                    CurrPage.SetSelectionFilter(Stg_VIL_Mst_Cngr_Cnge);
                    if Stg_VIL_Mst_Cngr_Cnge.FindSet() then begin
                        repeat
                            if Stg_VIL_Mst_Cngr_Cnge."Cngr Created" then
                                Error('Reprocessing is not possible once the Consignee has been Created.');
                            if not Stg_VIL_Mst_Cngr_Cnge.Error then
                                Error('Please process the entries first.');
                            Stg_VIL_Mst_Cngr_Cnge.Error := false;
                            Stg_VIL_Mst_Cngr_Cnge."Error Message" := '';
                            Stg_VIL_Mst_Cngr_Cnge.Modify();
                        until Stg_VIL_Mst_Cngr_Cnge.Next() = 0;
                        Integration.ProcessConsigneeTransaction();
                    end;
                    CurrPage.Update();
                end;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        Addname := '';
        Rec_ShipAdd.Reset();
        Rec_ShipAdd.SetRange("Address Id", Rec."Address Id");
        if Rec_ShipAdd.FindFirst() then begin
            Addname := Rec_ShipAdd.Address_line1;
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
        Rec_ShipAdd: Record Stg_CustomerAddressMaster;
        Addname: Text;
        UpdatedBy: Text[100];
        CreatedByName: Text[100];
        Rec_userMaster: Record "User Master";
}




