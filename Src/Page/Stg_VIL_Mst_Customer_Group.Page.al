page 50000 Stg_VIL_Mst_Customer_Group
{
    ApplicationArea = All;
    Caption = 'Stg_VIL_Mst_Customer_Group';
    PageType = List;
    SourceTable = Stg_VIL_Mst_Customer_Group;
    UsageCategory = Lists;
 
    DeleteAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Active; Rec.Active)
                {
                    ToolTip = 'Specifies the value of the Active field.', Comment = '%';
                }
                field("Date & Time"; Rec."Date & Time")
                {
                    ToolTip = 'Specifies the value of the Date & Time field.', Comment = '%';
                }
                field("Group Code"; Rec."Group Code")
                {
                    ToolTip = 'Specifies the value of the Group Code field.', Comment = '%';
                }
                field("Group ID"; Rec."Group ID")
                {
                    ToolTip = 'Specifies the value of the Group ID field.', Comment = '%';
                }
                field("Group Name"; Rec."Group Name")
                {
                    ToolTip = 'Specifies the value of the Group Name field.', Comment = '%';
                }
                field("Is Main Group"; Rec."Is Main Group")
                {
                    ToolTip = 'Specifies the value of the Is Main Group field.', Comment = '%';
                }
                field("Main Grp Code"; Rec."Main Grp Code")
                {
                    ToolTip = 'Specifies the value of the Main Grp Code field.', Comment = '%';
                }

                field("User ID"; Rec."User ID")
                {
                    ToolTip = 'Specifies the value of the User ID field.', Comment = '%';
                }
                field(Error; Rec.Error)
                {
                    ApplicationArea = all;
                }
                field("Error Message"; Rec."Error Message")
                {
                    ApplicationArea = all;
                }
                field("Custgroup Created"; Rec."Custgroup Created") { ApplicationArea = all; }
                field("Custgroup No."; Rec."Custgroup No.")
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
                    Integration.ProcessCustomerGroupTransaction();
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
                    Stg_VIL_Mst_Customer_Group: Record "Stg_VIL_Mst_Customer_Group";
                begin
                    CurrPage.SetSelectionFilter(Stg_VIL_Mst_Customer_Group);
                    if Stg_VIL_Mst_Customer_Group.FindSet() then begin
                        repeat
                            if Stg_VIL_Mst_Customer_Group."Custgroup Created" then
                                Error('Reprocessing is not possible once the Customer Group has been Created.');
                            if not Stg_VIL_Mst_Customer_Group.Error then
                                Error('Please process the entries first.');
                            Stg_VIL_Mst_Customer_Group.Error := false;
                            Stg_VIL_Mst_Customer_Group."Error Message" := '';
                            Stg_VIL_Mst_Customer_Group.Modify();
                        until Stg_VIL_Mst_Customer_Group.Next() = 0;
                        Integration.ProcessCustomerGroupTransaction();
                    end;
                    CurrPage.Update();
                end;
            }
        }
    }
}

