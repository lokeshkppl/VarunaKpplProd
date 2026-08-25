page 50219 "City Master"
{
    ApplicationArea = All;
    Caption = 'City Master';
    PageType = List;
    SourceTable = "City Master";
    UsageCategory = Lists;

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



