pageextension 50009 CustomerCardPageExt extends "Customer Card"
{
    layout
    {
        addafter("Address 2")
        {
            field("Address 3"; Rec."Address 3")
            {
                ApplicationArea = all;
            }
        }
        // Add changes to page layout here
        addafter(Blocked)
        {
            field("City ID"; Rec."City ID")
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                    Rec_subcity: Record Stg_VIL_Mst_SubCity;
                    Stg_VIL_Mst_Customer: Record Stg_VIL_Mst_Customer;
                begin
                    if Stg_VIL_Mst_Customer.Get(Rec."Customer ID", Rec."No.") then begin
                        Rec_subcity.SetRange(SubCityID, Stg_VIL_Mst_Customer.City);
                        if Page.RunModal(Page::Stg_VIL_Mst_SubCity, Rec_subcity) = Action::LookupOK then
                            Rec."City ID" := Rec_subcity."City ID";
                    end;
                end;
            }
            field(City_Name; City_Name)
            {
                ApplicationArea = all;
            }
            field("Customer ID"; Rec."Customer ID") { ApplicationArea = all; }

            field("Customer Group ID"; Rec."Customer Group ID")
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                    Rec_custGroup: Record "Customer Group";
                    GetCustID: Integer;
                begin
                    //if Rec_custGroup.Get(Rec."Customer Group ID") then

                    Rec_custGroup.Reset();
                    // Evaluate(GetCustID, Rec."Customer Group ID");
                    Rec_custGroup.SetRange("Group ID", Rec."Customer Group ID");
                    if Page.RunModal(Page::"Customer Group", Rec_custGroup) = Action::LookupOK then
                        Rec."Customer Group ID" := Rec_custGroup."Group ID";
                end;
            }
            field(Grp_Name; Grp_Name)//alka
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Customer Category"; Rec."Customer Category")
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                    Stg_VIL_Mst_Customer: Record Stg_VIL_Mst_Customer;
                    Stg_VIL_Mst_GenMaster: Record Stg_VIL_General_Master;
                    GetCustID: Integer;
                begin
                    if Stg_VIL_Mst_Customer.Get(Rec."Customer ID", Rec."No.") then
                        if Stg_VIL_Mst_Customer."Customer Category" <> '' then
                            Evaluate(GetCustID, Stg_VIL_Mst_Customer."Customer Category");
                    Stg_VIL_Mst_GenMaster.SetRange("Gen ID", GetCustID);
                    if Page.RunModal(Page::Stg_VIL_General_Master, Stg_VIL_Mst_GenMaster) = Action::LookupOK then
                        Rec."Customer Category" := Format(Stg_VIL_Mst_GenMaster."Gen ID");
                end;
            }
            field(catName; catName)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Employee Id"; Rec."Employee Id")
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                begin

                end;
            }
            field(EmpName; EmpName)//
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Updated Date And Time"; Rec."Updated Date And Time") { ApplicationArea = all; }
            field(Industry; Rec.Industry)
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                    Stg_VIL_Mst_Customer: Record Stg_VIL_Mst_Customer;
                    Stg_VIL_Mst_GenMaster: Record Stg_VIL_General_Master;
                    GetCustID: Integer;
                begin
                    if Stg_VIL_Mst_Customer.Get(Rec."Customer ID", Rec."No.") then
                        if Stg_VIL_Mst_Customer.Industry <> 0 then
                            //Evaluate(GetCustID, Stg_VIL_Mst_Customer.Industry);
                    Stg_VIL_Mst_GenMaster.SetRange("Gen ID", Stg_VIL_Mst_Customer.Industry);
                    if Page.RunModal(Page::Stg_VIL_General_Master, Stg_VIL_Mst_GenMaster) = Action::LookupOK then
                        Rec.Industry := Stg_VIL_Mst_GenMaster."Gen ID";
                end;
            }
            field(IndustryName; IndustryName)//alka
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Customer Type"; Rec."Customer Type")
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                    Stg_VIL_Mst_Customer: Record Stg_VIL_Mst_Customer;
                    Stg_VIL_Mst_GenMaster: Record Stg_VIL_General_Master;
                    GetCustID: Integer;
                begin
                    if Stg_VIL_Mst_Customer.Get(Rec."Customer ID", Rec."No.") then
                        if Stg_VIL_Mst_Customer."Customer Type" <> 0 then
                            // Evaluate(GetCustID, Stg_VIL_Mst_Customer."Customer Type");
                            Stg_VIL_Mst_GenMaster.SetRange("Gen ID", Stg_VIL_Mst_Customer."Customer Type");
                    if Page.RunModal(Page::Stg_VIL_General_Master, Stg_VIL_Mst_GenMaster) = Action::LookupOK then
                        Rec."Customer Type" := Stg_VIL_Mst_GenMaster."Gen ID";
                end;
            }
            field(GenType_desc; GenType_desc)//alka
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Customer Category Type"; Rec."Customer Category Type")
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                    Stg_VIL_Mst_Customer: Record Stg_VIL_Mst_Customer;
                    Stg_VIL_Mst_GenMaster: Record Stg_VIL_General_Master;
                    GetCustID: Integer;
                begin
                    if Stg_VIL_Mst_Customer.Get(Rec."Customer ID", Rec."No.") then
                        if Stg_VIL_Mst_Customer."Customer Category Type" <> 0 then
                            // Evaluate(GetCustID, Stg_VIL_Mst_Customer."Customer Category Type");
                            Stg_VIL_Mst_GenMaster.SetRange("Gen ID", Stg_VIL_Mst_Customer."Customer Category Type");
                    if Page.RunModal(Page::Stg_VIL_General_Master, Stg_VIL_Mst_GenMaster) = Action::LookupOK then
                        Rec."Customer Category Type" := Stg_VIL_Mst_GenMaster."Gen ID";
                end;
            }
            field(Gen_desc; Gen_desc)//alka
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Inactive Reason"; Rec."Inactive Reason") { ApplicationArea = all; }
            field("Is Mail Customer"; Rec."Is Main Customer") { ApplicationArea = all; }
            field("Customer Black List"; Rec."Customer Black List") { ApplicationArea = all; }
            field("Customer Black List Reason"; Rec."Customer Black List Reason") { ApplicationArea = all; }
            field("E-mail ID"; Rec."E-mail ID") { ApplicationArea = all; Visible = false; }
            field("T.A.N No."; Rec."T.A.N No.") { ApplicationArea = all; }
            field("T.I.N No."; Rec."T.I.N No.") { ApplicationArea = all; }
            field(TBB; Rec.TBB) { ApplicationArea = all; Visible = true; }
            field("To-Pay"; Rec."To-Pay") { ApplicationArea = all; Visible = true; }
            field(Paid; Rec.Paid) { ApplicationArea = all; Visible = true; }
            field(FOC; Rec.FOC) { ApplicationArea = all; Visible = true; }
            field(Scrap; Rec.Scrap) { ApplicationArea = all; }
            field(KAM; Rec.KAM)
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                    Stg_VIL_Mst_Customer: Record Stg_VIL_Mst_Customer;
                    Stg_VIL_Mst_Users: Record Stg_VIL_Mst_Users;
                    GetEntID: Integer;
                begin
                    if Stg_VIL_Mst_Customer.Get(Rec."Customer ID", Rec."No.") then begin
                        if Stg_VIL_Mst_Customer."KAM" <> '' then
                            //Evaluate(GetEntID, Stg_VIL_Mst_Customer."KAM");
                        Stg_VIL_Mst_Users.SetRange("User Id", Stg_VIL_Mst_Customer."KAM");
                        if Page.RunModal(Page::Stg_VIL_Mst_Users, Stg_VIL_Mst_Users) = Action::LookupOK then
                            Rec.KAM := Format(Stg_VIL_Mst_Users.Id);
                    end;
                end;
            }
            field(EnterCAM; EnterCAM)
            {
                ApplicationArea = all;
            }
            field("Head KAM"; Rec."Head KAM")
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                    Stg_VIL_Mst_Customer: Record Stg_VIL_Mst_Customer;
                    Stg_VIL_Mst_Users: Record Stg_VIL_Mst_Users;
                    GetEntID: Integer;
                begin
                    if Stg_VIL_Mst_Customer.Get(Rec."Customer ID", Rec."No.") then begin
                        if Stg_VIL_Mst_Customer."Head KAM" <> '' then
                            // Evaluate(GetEntID, Stg_VIL_Mst_Customer."Head KAM");
                            Stg_VIL_Mst_Users.SetRange("User Id", Stg_VIL_Mst_Customer."Head KAM");
                        if Page.RunModal(Page::Stg_VIL_Mst_Users, Stg_VIL_Mst_Users) = Action::LookupOK then
                            Rec."Head KAM" := Format(Stg_VIL_Mst_Users.Id);
                    end;
                end;
            }
            field(EnterheadCAM; EnterheadCAM)
            {
                ApplicationArea = all;
            }
            field("Super KAM"; Rec."Super KAM")
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                    Stg_VIL_Mst_Customer: Record Stg_VIL_Mst_Customer;
                    Stg_VIL_Mst_Users: Record Stg_VIL_Mst_Users;
                    GetEntID: Integer;
                begin
                    if Stg_VIL_Mst_Customer.Get(Rec."Customer ID", Rec."No.") then begin
                        if Stg_VIL_Mst_Customer."Super KAM" <> '' then
                            // Evaluate(GetEntID, Stg_VIL_Mst_Customer."Super KAM");
                            Stg_VIL_Mst_Users.SetRange("User Id", Stg_VIL_Mst_Customer."Super KAM");
                        if Page.RunModal(Page::Stg_VIL_Mst_Users, Stg_VIL_Mst_Users) = Action::LookupOK then
                            Rec."Super KAM" := Format(Stg_VIL_Mst_Users.Id);
                    end;
                end;
            }
            field(EnterSuperCam; EnterSuperCam)
            {
                ApplicationArea = all;
            }
            field("Entred By"; Rec."Entred By")
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                    Stg_VIL_Mst_Customer: Record Stg_VIL_Mst_Customer;
                    Stg_VIL_Mst_Users: Record Stg_VIL_Mst_Users;
                    GetEntID: Integer;
                begin
                    if Stg_VIL_Mst_Customer.Get(Rec."Customer ID", Rec."No.") then begin
                        if Stg_VIL_Mst_Customer."Entred By" <> '' then
                            // Evaluate(GetEntID, Stg_VIL_Mst_Customer."Entred By");
                            Stg_VIL_Mst_Users.SetRange("User Id", Rec."Entred By");
                        if Page.RunModal(Page::Stg_VIL_Mst_Users, Stg_VIL_Mst_Users) = Action::LookupOK then
                            Rec."Entred By" := Stg_VIL_Mst_Users."User Id";
                    end;
                end;

            }
            field(EnterName; EnterName)
            {
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }
    trigger OnAfterGetRecord()
    var
        GenId: Integer;
    begin
        //city
        City_Name := '';
        Rec_CityName.Reset();
        Rec_CityName.SetRange(SubCityID, Rec."City ID");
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
        catName := '';
        Rec_GenMaster.Reset();
        if (Rec."Customer Category" <> '') AND (Rec."Customer Category" <> '0') then
            Evaluate(GenId, Rec."Customer Category");
        Rec_GenMaster.SetRange("Gen ID", GenId);
        if Rec_GenMaster.FindFirst() then begin
            if (Rec."Customer Category" <> '') AND (Rec."Customer Category" <> '0') then
                catName := Rec_GenMaster."Code Description";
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
        EmpName := '';
        Rec_userMaster.Reset();
        Rec_userMaster.SetRange("User Id", Rec."Employee Id");
        if Rec_userMaster.FindFirst() then begin
            EmpName := Rec_userMaster.Name;
        end;
    end;

    var
        Rec_CityName: Record Stg_VIL_Mst_SubCity;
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
        catName: Text;
        EmpName: Text;
}

