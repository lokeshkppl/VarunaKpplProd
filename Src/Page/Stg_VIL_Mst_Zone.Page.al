page 50006 Stg_VIL_Mst_Zone
{
    ApplicationArea = All;
    Caption = 'Stg_VIL_Mst_Zone';
    PageType = List;
    SourceTable = Stg_VIL_Mst_Zone;
    UsageCategory = Lists;

    DeleteAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(ZoneId; Rec.ZoneId)
                {
                    ToolTip = 'Specifies the value of the ZoneId field.', Comment = '%';
                }
                field("Zone Name"; Rec."Zone Name")
                {
                    ToolTip = 'Specifies the value of the Zone Name field.', Comment = '%';
                }

                field(ACTIVEFLAG; Rec.ACTIVEFLAG)
                {
                    ToolTip = 'Specifies the value of the ACTIVEFLAG field.', Comment = '%';
                }
                field(EntryBy; Rec.EntryBy)
                {
                    ToolTip = 'Specifies the value of the EntryBy field.', Comment = '%';
                }
                field(EntryByName; EntryByName)
                {
                    ApplicationArea = all;
                }
                field(EntryDate; Rec.EntryDate)
                {
                    ToolTip = 'Specifies the value of the EntryDate field.', Comment = '%';
                }
                field(ShortCode; Rec.ShortCode)
                {
                    ToolTip = 'Specifies the value of the ShortCode field.', Comment = '%';
                }

                field("Updated By"; Rec."Updated By")
                {
                    ToolTip = 'Specifies the value of the Updated By field.', Comment = '%';
                }
                field(UpdatedBy; UpdatedBy)
                {
                    ApplicationArea = ALL;
                }
                field("Updated On"; Rec."Updated On")
                {
                    ToolTip = 'Specifies the value of the Updated On field.', Comment = '%';
                }
                field(processed; Rec.processed)
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field(Error; Rec.Error)
                {
                    ApplicationArea = all;
                }
                field("Error Message"; Rec."Error Message")
                {
                    ApplicationArea = all;
                }
                field("Dim Created"; Rec."Dim Created")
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
                    Integration.ProcessZONETransaction();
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
                    Stg_VIL_Mst_Zone: Record "Stg_VIL_Mst_Zone";
                    SelectionFilterManagement: Codeunit SelectionFilterManagement;
                    DimvalueZone: Record "Dimension Value";
                begin
                    Stg_VIL_Mst_Zone.Reset();
                    if Stg_VIL_Mst_Zone.FindSet() then
                        repeat
                            DimvalueZone.Init();
                            DimvalueZone."Dimension Code" := 'ZONE';
                            DimvalueZone.Code := Stg_VIL_Mst_Zone.ShortCode;
                            DimvalueZone.Name := Stg_VIL_Mst_Zone."Zone Name";
                            DimvalueZone."Staging Code" := Stg_VIL_Mst_Zone.ZoneId;
                            if not DimvalueZone.Insert() then
                                DimvalueZone.Modify();
                            Stg_VIL_Mst_Zone."Dim Created" := true;
                            Stg_VIL_Mst_Zone.Modify();
                        until Stg_VIL_Mst_Zone.Next() = 0;
                end;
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
        EntryByName := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec.EntryBy);
        if Rec_userMaster.FindFirst() then begin
            EntryByName := Rec_userMaster.Name;
        end;
    end;

    var
        UpdatedBy: Text[100];
        EntryByName: Text[100];
        Rec_userMaster: Record "User Master";
}






