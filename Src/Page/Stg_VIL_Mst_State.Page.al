page 50017 Stg_VIL_Mst_State
{
    ApplicationArea = All;
    Caption = 'Stg_VIL_Mst_State';
    PageType = List;
    SourceTable = Stg_VIL_Mst_State;
    UsageCategory = Lists;

    DeleteAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(StateId; Rec.StateId)
                { ApplicationArea = all; }
                field("State Code"; Rec."State Code")
                {
                    ToolTip = 'Specifies the value of the State Code field.', Comment = '%';
                }
                field("State Name"; Rec."State Name")
                {
                    ToolTip = 'Specifies the value of the State Name field.', Comment = '%';
                }
                field(ActiveFlag; Rec.ActiveFlag)
                {
                    ToolTip = 'Specifies the value of the ActiveFlag field.', Comment = '%';
                }
                field("Country Id"; Rec."Country Id")
                {
                    ToolTip = 'Specifies the value of the Country Id field.', Comment = '%';
                }
                field(CountryName; CountryName)
                {
                    ApplicationArea = all;
                }
                field(CreatedBy; Rec.CreatedBy)
                {
                    ToolTip = 'Specifies the value of the CreatedBy field.', Comment = '%';
                }
                field(EntryByName; EntryByName)
                {
                    ApplicationArea = all;
                    Caption = 'CreatedBy Name';
                }
                field(CreatedOn; Rec.CreatedOn)
                {
                    ToolTip = 'Specifies the value of the CreatedOn field.', Comment = '%';
                }
                field(Gstin; Rec.Gstin)
                {
                    ToolTip = 'Specifies the value of the Gstin field.', Comment = '%';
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
                field(Error; Rec.Error)
                {
                    ApplicationArea = all;

                }
                field("Error Message"; Rec."Error Message")
                {
                    ApplicationArea = all;
                }
                field("State Created"; Rec."State Created")
                {
                    ApplicationArea = all;
                }
                field("State No"; Rec."State No")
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
                    Integration.ProcessStateTransaction();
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

                    Stg_VIL_Mst_State: Record Stg_VIL_Mst_State;
                begin
                    CurrPage.SetSelectionFilter(Stg_VIL_Mst_State);
                    if Stg_VIL_Mst_State.FindSet() then begin
                        repeat
                            if Stg_VIL_Mst_State."State Created" then
                                Error('Reprocessing is not possible once the State has been Created.');
                            if not Stg_VIL_Mst_State.Error then
                                Error('Please process the entries first.');
                            Stg_VIL_Mst_State.Error := false;
                            Stg_VIL_Mst_State."Error Message" := '';
                            Stg_VIL_Mst_State.Modify();
                        until Stg_VIL_Mst_State.Next() = 0;
                        Integration.ProcessStateTransaction();
                    end;
                    CurrPage.Update();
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
        Rec_userMaster.SetRange("User Id", Rec.CreatedBy);
        if Rec_userMaster.FindFirst() then begin
            EntryByName := Rec_userMaster.Name;
        end;

        CountryName := '';
        CountryRegion.Reset();
        CountryRegion.SetRange("Country Id", Rec."Country Id");
        if CountryRegion.FindFirst() then begin
            if Rec."Country Id" <> 0 then
                CountryName := CountryRegion.Name;

        end;
    end;

    var
        UpdatedBy: Text[100];
        EntryByName: Text[100];
        Rec_userMaster: Record "User Master";
        CountryName: Text[100];
        CountryRegion: Record "Country/Region";
}










