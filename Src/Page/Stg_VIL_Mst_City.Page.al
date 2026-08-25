page 50019 Stg_VIL_Mst_City
{
    ApplicationArea = All;
    Caption = 'Stg_VIL_Mst_City';
    PageType = List;
    SourceTable = Stg_VIL_Mst_City;
    UsageCategory = Lists;
  
    DeleteAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("City Id"; Rec."City Id")
                {
                    ToolTip = 'Specifies the value of the City Id field.', Comment = '%';
                }
                field("City Name"; Rec."City Name")
                {
                    ToolTip = 'Specifies the value of the City Name field.', Comment = '%';
                }
                field(CntrlbrId; Rec.CntrlbrId)
                {
                    ToolTip = 'Specifies the value of the CntrlbrId field.', Comment = '%';
                }
                field(Cntrlbrname; Cntrlbrname)//alka
                {
                    ApplicationArea = all;
                }
                field(Id; Rec.Id)
                {
                    ToolTip = 'Specifies the value of the Id field.', Comment = '%';
                }
                field("State Id"; Rec."State Id")
                {
                    ToolTip = 'Specifies the value of the State Id field.', Comment = '%';
                }
                field(Statename; Statename)//alka
                {
                    ApplicationArea = all;
                }
                field(Processed; Rec.Processed)
                {
                    ApplicationArea = all;
                }
                field(Error; Rec.Error) { }
                field("Error Message"; Rec."Error Message") { }
                field("City Created"; Rec."City Created")
                {
                    ApplicationArea = all;
                }
                field("City No."; Rec."City No.")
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
                    Integration.ProcessCityTransaction();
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
                    Stg_VIL_Mst_City: Record "Stg_VIL_Mst_City";
                begin
                    CurrPage.SetSelectionFilter(Stg_VIL_Mst_City);
                    if Stg_VIL_Mst_City.FindSet() then begin
                        repeat
                            if Stg_VIL_Mst_City."City Created" then
                                Error('Reprocessing is not possible once the City has been Created.');
                            if not Stg_VIL_Mst_City.Error then
                                Error('Please process the entries first.');
                            Stg_VIL_Mst_City.Error := false;
                            Stg_VIL_Mst_City."Error Message" := '';
                            Stg_VIL_Mst_City.Modify();
                        until Stg_VIL_Mst_City.Next() = 0;
                        Integration.ProcessCityTransaction();
                    end;
                    CurrPage.Update();
                end;
            }
        }
    }
    trigger OnAfterGetRecord()
    var
        locId: Integer;
    begin
        Statename := '';
        Rec_State.Reset();
        Rec_State.SetRange(Code, Rec."State Id");
        if Rec_State.FindFirst() then begin
            if (Rec."State Id" <> '0') AND (Rec."State Id" <> '') then
                Statename := Rec_State.Description;
        end;
        CntrlbrName := '';
        Rec_Loc.Reset();
        if (Rec.CntrlbrId <> '0') and (Rec.CntrlbrId <> '') then
            Evaluate(locId, Rec.CntrlbrId);
        Rec_Loc.SetRange("Loc Id", locId);
        if Rec_Loc.FindFirst() then begin
            if (Rec.CntrlbrId <> '0') and (Rec.CntrlbrId <> '') then
                CntrlbrName := Rec_Loc.Name;
        end;
    end;

    var
        Statename: Text[100];
        Rec_State: Record State;
        Cntrlbrname: Text[100];
        Rec_Loc: Record Location;
}


