page 50014 Stg_VIL_Tds_RateDifferentialMa
{
    ApplicationArea = All;
    Caption = 'Stg_VIL_Tds_RateDifferentialMa';
    PageType = List;
    SourceTable = Stg_VIL_Tds_RateDiffMaster;
    UsageCategory = Lists;

    DeleteAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("PkTds Id"; Rec."PkTds Id")
                {
                    ToolTip = 'Specifies the value of the PkTds Id field.', Comment = '%';
                }
                field(BusinessVolume; Rec.BusinessVolume)
                {
                    ToolTip = 'Specifies the value of the BusinessVolume field.', Comment = '%';
                }

                field("PAN No"; Rec."PAN No")
                {
                    ToolTip = 'Specifies the value of the PAN No field.', Comment = '%';
                }

                field(RateOfTds; Rec.RateOfTds)
                {
                    ToolTip = 'Specifies the value of the RateOfTds field.', Comment = '%';
                }
                field(SpecifiedPerson; Rec.SpecifiedPerson)
                {
                    ToolTip = 'Specifies the value of the SpecifiedPerson field.', Comment = '%';
                }
                field(TdsType; Rec.TdsType)
                {
                    ToolTip = 'Specifies the value of the TdsType field.', Comment = '%';
                }
                field(EntryBy; Rec.EntryBy)
                {
                    ToolTip = 'Specifies the value of the EntryBy field.', Comment = '%';
                }
                field(EntryOn; Rec.EntryOn)
                {
                    ToolTip = 'Specifies the value of the EntryOn field.', Comment = '%';
                }
                field("Updated By"; Rec."Updated By")
                {
                    ToolTip = 'Specifies the value of the Updated By field.', Comment = '%';
                }
                field("Updated On"; Rec."Updated On")
                {
                    ToolTip = 'Specifies the value of the Updated On field.', Comment = '%';
                }
                field("Valid From"; Rec."Valid From")
                {
                    ToolTip = 'Specifies the value of the Valid From field.', Comment = '%';
                }
                field("Valid Upto"; Rec."Valid Upto")
                {
                    ToolTip = 'Specifies the value of the Valid Upto field.', Comment = '%';
                }
                field("Certificate No."; Rec."Certificate No.")
                {
                    ApplicationArea = all;
                }
                field(Error; Rec.Error)
                {
                    ApplicationArea = all;
                }
                field("Error Message"; Rec."Error Message")
                {
                    ApplicationArea = all;
                }
                field("TDS Created"; Rec."TDS Created")
                {
                    ApplicationArea = all;
                }
                field("TDS No."; Rec."TDS No.")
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
                    Integration.ProcessTDSRatediffTransaction();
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
                    Stg_VIL_Tds_RateDiffMaster: Record "Stg_VIL_Tds_RateDiffMaster";
                begin
                    CurrPage.SetSelectionFilter(Stg_VIL_Tds_RateDiffMaster);
                    if Stg_VIL_Tds_RateDiffMaster.FindSet() then begin
                        repeat
                            if Stg_VIL_Tds_RateDiffMaster."TDS Created" then
                                Error('Reprocessing is not possible once the TDS has been Created.');
                            if not Stg_VIL_Tds_RateDiffMaster.Error then
                                Error('Please process the entries first.');
                            Stg_VIL_Tds_RateDiffMaster.Error := false;
                            Stg_VIL_Tds_RateDiffMaster."Error Message" := '';
                            Stg_VIL_Tds_RateDiffMaster.Modify();
                        until Stg_VIL_Tds_RateDiffMaster.Next() = 0;
                        Integration.ProcessTDSRatediffTransaction();
                    end;
                    CurrPage.Update();
                end;
            }
        }
    }
    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        if Rec.EntryOn = 0DT then
            Rec.EntryOn := CurrentDateTime();

        if Rec."Updated On" = 0DT then
            Rec."Updated On" := CurrentDateTime();
    end;

    trigger OnModifyRecord(): Boolean
    begin
        Rec."Updated On" := CurrentDateTime();
        Rec.EntryOn := CurrentDateTime();
    end;
}
