page 50022 Stg_VIL_Pincode_Mst
{
    ApplicationArea = All;
    Caption = 'Stg_VIL_Pincode_Mst';
    PageType = List;
    SourceTable = Stg_VIL_Pincode_Mst;
    UsageCategory = Lists;

    DeleteAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Pinid; Rec.Pinid)
                {
                    ToolTip = 'Specifies the value of the Pinid field.', Comment = '%';
                }
                field(Pincode; Rec.Pincode)
                {
                    ToolTip = 'Specifies the value of the Pincode field.', Comment = '%';
                }

                field(Districtname; Rec.Districtname)
                {
                    ToolTip = 'Specifies the value of the Districtname field.', Comment = '%';
                }

                field("State Name"; Rec."State Name")
                {
                    ToolTip = 'Specifies the value of the State Name field.', Comment = '%';
                }
                field(StateId; Rec.StateId)
                {
                    ToolTip = 'Specifies the value of the StateId field.', Comment = '%';
                }
                field(Statename; Statename)
                {
                    ApplicationArea = all;
                }
                field(Error; Rec.Error) { ApplicationArea = all; }

                field("Error Message"; Rec."Error Message") { ApplicationArea = all; }
                field("Postcode Created"; Rec."Postcode Created")
                {
                    ApplicationArea = all;
                }
                field("Postcode No."; Rec."Postcode No.")
                {
                    ApplicationArea = all;
                }
                field(CityCode; Rec.CityCode)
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
                    Stg_VIL_Pincode_Mst: Record Stg_VIL_Pincode_Mst;
                begin
                    Integration.ProcessPinTransaction();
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
                    Stg_VIL_Pincode_Mst: Record Stg_VIL_Pincode_Mst;
                begin
                    CurrPage.SetSelectionFilter(Stg_VIL_Pincode_Mst);
                    if Stg_VIL_Pincode_Mst.FindSet() then begin
                        repeat
                            if Stg_VIL_Pincode_Mst."Postcode Created" then
                                Error('Reprocessing is not possible once the Post Code has been Created.');
                            if not Stg_VIL_Pincode_Mst.Error then
                                Error('Please process the entries first.');
                            Stg_VIL_Pincode_Mst.Error := false;
                            Stg_VIL_Pincode_Mst."Error Message" := '';
                            Stg_VIL_Pincode_Mst.Modify();
                        until Stg_VIL_Pincode_Mst.Next() = 0;
                        Integration.ProcessPinTransaction();
                    end;
                    CurrPage.Update();
                end;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        Statename := '';
        Rec_State.Reset();
        Rec_State.SetRange(Code, Rec.StateId);
        if Rec_State.FindFirst() then begin
            if (Rec.StateId <> '0') AND (Rec.StateId <> '') then
                Statename := Rec_State.Description;
        end;
    end;

    var
        Statename: Text[100];
        Rec_State: Record State;
}
