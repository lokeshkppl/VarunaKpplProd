page 50003 Stg_VIL_Mst_Customer
{
    ApplicationArea = All;
    Caption = 'Stg_VIL_Mst_Customer';
    PageType = List;
    UsageCategory = Lists;
    SourceTable = Stg_VIL_Mst_Customer;
    DeleteAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Customer ID"; Rec."Customer ID")
                {
                    ToolTip = 'Specifies the value of the Customer ID field.', Comment = '%';
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ToolTip = 'Specifies the value of the Customer Name field.', Comment = '%';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ToolTip = 'Specifies the value of the Customer No. field.', Comment = '%';
                }
                field(Address; Rec.Address)
                {
                    ToolTip = 'Specifies the value of the Address field.', Comment = '%';
                }
                field("Address 1"; Rec."Address 1")
                {
                    ToolTip = 'Specifies the value of the Address 1 field.', Comment = '%';
                }
                field("Address 2"; Rec."Address 2")
                {
                    ToolTip = 'Specifies the value of the Address 2 field.', Comment = '%';
                }
                field(CustActive; Rec.CustActive)
                {
                    ToolTip = 'Specifies the value of the Bolcked field.', Comment = '%';
                }
                field(City; Rec.City)
                {
                    ToolTip = 'Specifies the value of the City field.', Comment = '%';

                }
                field(City_Name; City_Name)//alka
                {
                    Caption = 'City Name';
                }
                field(StateId; Rec.StateId)
                {
                    ApplicationArea = all;
                }
                field("Customer Black List"; Rec."Customer Black List")
                {
                    ToolTip = 'Specifies the value of the Customer Black List field.', Comment = '%';
                }
                field("Customer Black List Reason"; Rec."Customer Black List Reason")
                {
                    ToolTip = 'Specifies the value of the Customer Black List Reason field.', Comment = '%';
                }
                field("Customer Category"; Rec."Customer Category")
                {
                    ToolTip = 'Specifies the value of the Customer Category field.', Comment = '%';
                }

                field("Customer Category Type"; Rec."Customer Category Type")
                {
                    ToolTip = 'Specifies the value of the Customer Category Type field.', Comment = '%';
                }
                field(Gen_desc; Gen_desc)
                {
                    Caption = 'Code Description';
                }
                field("Customer Group ID"; Rec."Customer Group ID")
                {
                    ToolTip = 'Specifies the value of the Customer Group ID field.', Comment = '%';
                }
                field(Grp_Name; Grp_Name)
                {
                    Caption = 'Group Name';
                }
                field("PAN No."; Rec."PAN No.")
                {
                    ToolTip = 'Specifies the value of the PAN No. field.', Comment = '%';
                }
                field("GSTN No."; Rec."GSTN No.")
                {
                    ToolTip = 'Specifies the value of the GSTN No. field.', Comment = '%';
                }
                field("Customer Type"; Rec."Customer Type")
                {
                    ToolTip = 'Specifies the value of the Customer Type field.', Comment = '%';
                    trigger OnValidate()
                    begin

                    end;
                }
                field(GenType_desc; GenType_desc)
                {
                    Caption = 'Code Description';
                }
                field("E-mail ID"; Rec."E-mail ID")
                {
                    ToolTip = 'Specifies the value of the E-mail ID field.', Comment = '%';
                }
                field("Entred By"; Rec."Entred By")
                {
                    ToolTip = 'Specifies the value of the Entred By field.', Comment = '%';
                }
                field(EnterName; EnterName)
                {
                    Caption = 'Entred By Name';
                }

                field("Entred Date And Time"; Rec."Entred Date And Time")
                {
                    ToolTip = 'Specifies the value of the Entred Date & Time field.', Comment = '%';
                }

                field("Inactive Reason"; Rec."Inactive Reason")
                {
                    ToolTip = 'Specifies the value of the Inactive Reason field.', Comment = '%';
                }
                field(Industry; Rec.Industry)
                {
                    ToolTip = 'Specifies the value of the Industry field.', Comment = '%';
                }
                field(IndustryName; IndustryName)
                {
                    Caption = 'Industry Name';
                }
                field("Is Mail Customer"; Rec."Is Main Customer")
                {
                    ToolTip = 'Specifies the value of the Is Mail Customer field.', Comment = '%';
                }

                field("Post Code"; Rec."Post Code")
                {
                    ToolTip = 'Specifies the value of the Post Code field.', Comment = '%';
                }
                field("T.A.N No."; Rec."T.A.N No.")
                {
                    ToolTip = 'Specifies the value of the T.A.N No. field.', Comment = '%';
                }
                field("T.I.N No."; Rec."T.I.N No.")
                {
                    ToolTip = 'Specifies the value of the T.I.N No. field.', Comment = '%';
                }
                field(KAM; Rec.KAM)
                {
                    ApplicationArea = all;
                }
                field(EnterCAM; EnterCAM)
                {
                    Caption = 'KAM Name';
                }
                field("Super KAM"; Rec."Super KAM")
                {
                    ApplicationArea = all;
                }
                field(EnterSuperCam; EnterSuperCam)
                {
                    Caption = 'Super KAM Name';
                }
                field("Head KAM"; Rec."Head KAM")
                {
                    ApplicationArea = all;
                }
                field(EnterheadCAM; EnterheadCAM)
                {
                    Caption = 'Head KAM Name';
                }
                field("Updated By"; Rec."Updated By")
                {
                    ToolTip = 'Specifies the value of the Updated By field.', Comment = '%';
                }
                field(EnterUpdateBy; EnterUpdateBy)
                {
                    Caption = 'Updated By Name';
                }
                field("Updated Date And Time"; Rec."Updated Date And Time")
                {
                    ToolTip = 'Specifies the value of the Updated Date & Time field.', Comment = '%';
                }
                field(Updated; Rec.Updated)
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field(Paid; Rec.Paid) { ApplicationArea = all; }
                field(TBB; Rec.TBB) { ApplicationArea = all; }
                field("To-Pay"; Rec."To-Pay") { ApplicationArea = all; }
                field(FOC; Rec.FOC) { ApplicationArea = all; }
                field(Scrap; Rec.Scrap) { ApplicationArea = all; }

                field("Mobile No."; Rec."Mobile No.") { ApplicationArea = all; }
                field("PAN Status"; Rec."PAN Status") { ApplicationArea = all; }
                field(paymentterm; Rec.paymentterm)
                {
                    ApplicationArea = all;
                }
                field(Processed; Rec.Processed) { }
                field(Error; Rec.Error) { ApplicationArea = all; }
                field("Error Message"; Rec."Error Message") { ApplicationArea = all; }
                field("Cust. Created"; Rec."Cust. Created") { ApplicationArea = all; }
                field("Cust. No."; Rec."Cust. No.") { ApplicationArea = all; }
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
                    Stg_VIL_Mst_Customer: Record Stg_VIL_Mst_Customer;
                begin
                    Integration.ProcessCustomerTransaction();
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

                    Stg_VIL_Mst_Customer: Record Stg_VIL_Mst_Customer;
                begin
                    CurrPage.SetSelectionFilter(Stg_VIL_Mst_Customer);
                    if Stg_VIL_Mst_Customer.FindSet() then begin
                        repeat
                            // if Stg_VIL_Mst_Customer."Cust. Created" then
                            //  Error('Reprocessing is not possible once the Customer has been Created.');
                            // if not Stg_VIL_Mst_Customer.Error then
                            //  Error('Please process the entries first.');
                            Stg_VIL_Mst_Customer.Error := false;
                            Stg_VIL_Mst_Customer."Error Message" := '';
                            Stg_VIL_Mst_Customer."Cust. Created" := false;
                            Stg_VIL_Mst_Customer."Cust. No." := '';
                            Stg_VIL_Mst_Customer.Modify();
                        until Stg_VIL_Mst_Customer.Next() = 0;
                        Integration.ProcessCustomerTransaction();
                    end;
                    CurrPage.Update();
                end;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        //city
        City_Name := '';
        Rec_CityName.Reset();
        Rec_CityName.SetRange(SubCityID, Rec.City);
        if Rec_CityName.FindFirst() then begin
            if Rec.City <> '0' then
                City_Name := Rec_CityName."City Name";
        end;
        //Gen_Desc
        Gen_desc := '';
        Rec_GenMaster.Reset();
        Rec_GenMaster.SetRange("Gen ID", Rec."Customer Category Type");
        if Rec_GenMaster.FindFirst() then begin
            Gen_desc := Rec_GenMaster."Code Description";
        end;
        // Gen Type
        GenType_desc := '';
        Rec_GenMaster.Reset();
        Rec_GenMaster.SetRange("Gen ID", Rec."Customer Type");
        if Rec_GenMaster.FindFirst() then begin
            GenType_desc := Rec_GenMaster."Code Description";
        end;

        // Gen Type
        IndustryName := '';
        Rec_GenMaster.Reset();
        Rec_GenMaster.SetRange("Gen ID", Rec.Industry);
        if Rec_GenMaster.FindFirst() then begin
            IndustryName := Rec_GenMaster."Code Description";
        end;
        //Rec_CustGrp
        Grp_Name := '';
        Rec_CustGrp.Reset();
        Rec_CustGrp.SetRange("Group ID", Rec."Customer Group ID");
        if Rec_CustGrp.FindFirst() then begin
            Grp_Name := Rec_CustGrp."Group Name";
        end;

        //Rec_userMaster
        EnterName := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec."Entred By");
        if Rec_userMaster.FindFirst() then begin
            EnterName := Rec_userMaster.Name;
        end;
        //Rec_userMaster
        EnterCAM := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec.KAM);
        if Rec_userMaster.FindFirst() then begin
            EnterCAM := Rec_userMaster.Name;
        end;
        //Rec_userMaster
        EnterheadCAM := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec."Head KAM");
        if Rec_userMaster.FindFirst() then begin
            EnterheadCAM := Rec_userMaster.Name;
        end;
        //Rec_userMaster
        EnterSuperCam := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec."Super KAM");
        if Rec_userMaster.FindFirst() then begin
            EnterSuperCam := Rec_userMaster.Name;
        end;
        //Rec_userMaster
        EnterUpdateBy := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec."Updated By");
        if Rec_userMaster.FindFirst() then begin
            EnterUpdateBy := Rec_userMaster.Name;
        end;
    end;

    var
        Rec_CityName: Record "Sub City";
        City_Name: Text;
        Rec_GenMaster: Record "General Master";
        Gen_desc: Text;
        GenType_desc: Text;
        Rec_CustGrp: Record "Customer Group";
        Grp_Name: Text;
        Rec_userMaster: Record "User Master";
        EnterName: Text;
        EnterCAM: Text;
        EnterSuperCam: Text;
        EnterheadCAM: Text;
        EnterUpdateBy: Text;
        IndustryName: Text;
}

