page 70000 "TDS Rates New"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "TDS Rates New";
    DataCaptionFields = "TDS Section";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("TDS Section"; Rec."TDS Section")
                {
                    ToolTip = 'Specifies the value of the TDS Section field.', Comment = '%';


                    trigger OnLookup(var Text: Text): Boolean
                    var
                        TDSSectionRec: Record "TDS Section";
                        IsHandled: Boolean;
                    begin
                        if Page.RunModal(Page::"TDS Sections", TDSSectionRec) = Action::LookupOK then begin
                            Rec."TDS Section" := TDSSectionRec.Code;
                            IsHandled := false;
                            if IsHandled then
                                exit;
                        end;

                    end;

                }

                field("Assessee Code"; Rec."Assessee Code")
                {
                    ToolTip = 'Specifies the value of the Assessee Code field.', Comment = '%';
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        TDSAssesseeRec: Record "Assessee Code";
                        IsHandled: Boolean;
                    begin
                        if Page.RunModal(Page::"Assessee Codes", TDSAssesseeRec) = Action::LookupOK then begin
                            Rec."Assessee Code" := TDSAssesseeRec.Code;
                            IsHandled := false;
                            if IsHandled then
                                exit;
                        end;

                    end;
                }
                field("Concessional Code"; Rec."Concessional Code")
                {
                    ToolTip = 'Specifies the value of the Concessional Code field.', Comment = '%';
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        TDSConcessionalRec: Record "Concessional Code";
                        IsHandled: Boolean;
                    begin
                        if Page.RunModal(Page::"Concessional Codes", TDSConcessionalRec) = Action::LookupOK then begin
                            Rec."Concessional Code" := TDSConcessionalRec.Code;
                            IsHandled := false;
                            if IsHandled then
                                exit;
                        end;

                    end;
                }
                field("Effective Date"; Rec."Effective Date")
                {
                    ToolTip = 'Specifies the value of the Effective Date field.', Comment = '%';
                }
                field("Surcharge Threshold Amount"; Rec."Surcharge Threshold Amount")
                {
                    ApplicationArea = all;
                }
                field("TDS Threshold Amount"; Rec."TDS Threshold Amount")
                {
                    ToolTip = 'Specifies the value of the TDS Threshold Amount field.', Comment = '%';
                }
                field("Per Contract Value"; Rec."Per Contract Value")
                {
                    ToolTip = 'Specifies the value of the TDS % field.', Comment = '%';
                }
            }
        }
    }
}