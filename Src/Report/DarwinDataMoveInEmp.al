report 50011 "Darwin Data Move In Emp"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;

    dataset
    {
        dataitem(Integer; Integer)
        {
            DataItemTableView = where(Number = const(1));
            trigger OnAfterGetRecord()
            var
            begin
                StagingTable.SetRange("Emp Created", false);
                StagingTable.SetFilter("Error Message", '%1', '');
                if StagingTable.FindFirst() then
                    repeat
                        if not Employee.Get(StagingTable."Employee ID") then begin
                            if not CreateDarwinEmpMaster(StagingTable) then begin
                                StagingTable."Error Message" := GetLastErrorText;
                                StagingTable."Emp Created" := false;
                                StagingTable.Modify();
                            end else begin
                                StagingTable."Emp Created" := true;
                                StagingTable.Modify();
                            end;
                        end
                        else begin
                            if not ModifyDarwinEmpMaster(StagingTable, Employee) then begin
                                StagingTable."Error Message" := GetLastErrorText;
                                StagingTable."Emp Created" := false;
                                StagingTable.Modify();
                            end else
                                StagingTable."Emp Created" := true;
                            StagingTable.Modify();
                        end;
                    // StagingTable.Delete();
                    until StagingTable.Next() = 0;
            end;
        }
    }

    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    // field(Name; SourceExpression)
                    // {

                    // }
                }
            }
        }

        actions
        {
            area(processing)
            {
                action(LayoutName)
                {

                }
            }
        }
    }


    var
        myInt: Integer;
        StagingTable: Record Stg_Vil_Employee_Master;
        Employee: Record Employee;


    [TryFunction]
    procedure CreateDarwinEmpMaster(Stg_Vil_EmployeeDetailsEmp: Record Stg_Vil_Employee_Master)
    var
        Rec_PostCode: Record "Post Code";
        Rec_EmpMst: Record "Employee";
        DimensionValue: Record "Dimension Value";
    begin
        Rec_EmpMst.Init();

        Rec_EmpMst.Validate("No.", Stg_Vil_EmployeeDetailsEmp."Employee ID");
        Rec_EmpMst.Validate("First Name", Stg_Vil_EmployeeDetailsEmp."First Name");
        Rec_EmpMst."Middle Name" := Stg_Vil_EmployeeDetailsEmp."Middle Name";
        Rec_EmpMst.Validate("Last Name", Stg_Vil_EmployeeDetailsEmp."Last Name");
        Rec_EmpMst."Search Name" := Stg_Vil_EmployeeDetailsEmp."Full Name";
        Rec_EmpMst.Validate(Active, Stg_Vil_EmployeeDetailsEmp.Active);
        Rec_EmpMst.Validate("Bank Account No.", Stg_Vil_EmployeeDetailsEmp."Bank Account");
        Rec_EmpMst."Bank Branch No." := Stg_Vil_EmployeeDetailsEmp."Bank Branch";
        if StrLen(Stg_Vil_EmployeeDetailsEmp."Current Address") > 100 then
            Rec_EmpMst.Address := CopyStr(Stg_Vil_EmployeeDetailsEmp."Current Address", 1, 100)
        else
            Rec_EmpMst.Address := Stg_Vil_EmployeeDetailsEmp."Current Address";
        Rec_EmpMst.date_of_birth := Stg_Vil_EmployeeDetailsEmp."Date of Birth";
        Rec_EmpMst.group_date_of_joining := Stg_Vil_EmployeeDetailsEmp."Date of Joining";
        Rec_EmpMst.date_of_activation := Stg_Vil_EmployeeDetailsEmp."Date of Activation";
        Rec_EmpMst."Date of Joining" := Stg_Vil_EmployeeDetailsEmp."Date of Joining";
        Rec_EmpMst.Designation := Stg_Vil_EmployeeDetailsEmp.designation;
        // Rec_EmpMst."Entry No." := Stg_Vil_EmployeeDetailsEmp.srno1;
        case Stg_Vil_EmployeeDetailsEmp.Gender of
            'Female':
                Rec_EmpMst.Gender := Rec_EmpMst.Gender::Female;
            'Male':
                Rec_EmpMst.Gender := Rec_EmpMst.Gender::Male;
            'Self-Described':
                Rec_EmpMst.Gender := Rec_EmpMst.Gender::"Self-Described";
        end;

        Rec_EmpMst.office_area := Stg_Vil_EmployeeDetailsEmp.office;
        Rec_EmpMst.personal_email_id := Stg_Vil_EmployeeDetailsEmp."Personal Email ID";
        Rec_EmpMst."Employee Bank Name" := Stg_Vil_EmployeeDetailsEmp."Bank Name";
        Rec_EmpMst."Employee Grade" := Stg_Vil_EmployeeDetailsEmp.grade;
        Rec_EmpMst.job_level := Stg_Vil_EmployeeDetailsEmp."Job Level";
        Rec_EmpMst.job_level_code := Stg_Vil_EmployeeDetailsEmp."Job Level Code";
        Rec_EmpMst.role_name := Stg_Vil_EmployeeDetailsEmp."Role Name";
        Rec_EmpMst.role_code := Stg_Vil_EmployeeDetailsEmp."Role Code";
        Rec_EmpMst."Company E-Mail" := Stg_Vil_EmployeeDetailsEmp."Company Email ID";
        Rec_EmpMst.separation_status := Stg_Vil_EmployeeDetailsEmp."Separation Status";
        Rec_EmpMst.hod_employee_id := Stg_Vil_EmployeeDetailsEmp."HOD Email ID";
        Rec_EmpMst.group_company_code := Stg_Vil_EmployeeDetailsEmp."Group Company Code";
        Rec_EmpMst.department_code := Stg_Vil_EmployeeDetailsEmp."Department Code";
        Rec_EmpMst.work_area_code := Stg_Vil_EmployeeDetailsEmp."Work Area Code";
        Rec_EmpMst.date_of_exit := Stg_Vil_EmployeeDetailsEmp."Date of Exit";
        Rec_EmpMst.office_mobile_no := Stg_Vil_EmployeeDetailsEmp."Office Mobile No";
        Rec_EmpMst.primary_mobile_number := Stg_Vil_EmployeeDetailsEmp."Primary Mobile Number";
        Rec_EmpMst.bank_pan := Stg_Vil_EmployeeDetailsEmp."Bank PAN";
        Rec_EmpMst.direct_manager_employee_id := Stg_Vil_EmployeeDetailsEmp."Direct Manager Employee ID";
        Rec_EmpMst."departments_hierarchy" := Stg_Vil_EmployeeDetailsEmp."Departments Hierarchy";
        Rec_EmpMst."Department_Name" := Stg_Vil_EmployeeDetailsEmp."Department Name";
        Rec_EmpMst.office_location := Stg_Vil_EmployeeDetailsEmp."Office Location";
        Rec_EmpMst."band" := Stg_Vil_EmployeeDetailsEmp.band;
        Rec_EmpMst.Validate(Active, Stg_Vil_EmployeeDetailsEmp.Active);
        Rec_EmpMst.attendance_policy := Stg_Vil_EmployeeDetailsEmp."Attendance Policy";
        Rec_EmpMst."business_unit" := Stg_Vil_EmployeeDetailsEmp."Business Unit";
        Rec_EmpMst.business_unit_cost_center := Stg_Vil_EmployeeDetailsEmp."Business Unit Cost Center";
        Rec_EmpMst.Validate("ctc", Stg_Vil_EmployeeDetailsEmp.ctc);
        Rec_EmpMst.Validate(ctc_in_base_currency, Stg_Vil_EmployeeDetailsEmp."CTC in Base Currency");
        Rec_EmpMst.Validate(checkin_access, Stg_Vil_EmployeeDetailsEmp."Check-in Access");
        Rec_EmpMst."Cost Center Code" := Stg_Vil_EmployeeDetailsEmp."Cost Center";
        Rec_EmpMst.cost_center_id := Stg_Vil_EmployeeDetailsEmp."Cost Center ID";
        Rec_EmpMst.cost_center_name := Stg_Vil_EmployeeDetailsEmp."Cost Center Name";
        Rec_EmpMst."department" := Stg_Vil_EmployeeDetailsEmp.department;
        Rec_EmpMst.department_cost_center := Stg_Vil_EmployeeDetailsEmp."Department Cost Center";
        Rec_EmpMst.departments_hierarchy_with_codes := Stg_Vil_EmployeeDetailsEmp."Departmnt Hierarchy with Codes";
        Rec_EmpMst.designation_alias := Stg_Vil_EmployeeDetailsEmp."Designation Alias";
        Rec_EmpMst.designation_effective_from := Stg_Vil_EmployeeDetailsEmp."Designation Effective From";
        Rec_EmpMst.direct_manager := Stg_Vil_EmployeeDetailsEmp."Direct Manager";
        Rec_EmpMst.direct_manager_position_id := Stg_Vil_EmployeeDetailsEmp."direct manager position id";
        Rec_EmpMst.direct_manager_email := Stg_Vil_EmployeeDetailsEmp."Direct Manager Email";
        Rec_EmpMst.direct_manager_name := Stg_Vil_EmployeeDetailsEmp."Direct Manager Name";
        Rec_EmpMst.Validate("division", Stg_Vil_EmployeeDetailsEmp.division);
        Rec_EmpMst.direct_reportees_employee_id := Stg_Vil_EmployeeDetailsEmp."Direct Reportees Employee ID";
        Rec_EmpMst.do_not_hire := Stg_Vil_EmployeeDetailsEmp."Do Not Hire";
        Rec_EmpMst.do_not_hire_comment := Stg_Vil_EmployeeDetailsEmp."Do Not Hire Comment";
        Rec_EmpMst.dotted_line_manager := Stg_Vil_EmployeeDetailsEmp."Dotted Line Manager";
        Rec_EmpMst.dotted_line_manager_email := Stg_Vil_EmployeeDetailsEmp."Dotted Line Manager Email";
        Rec_EmpMst.dotted_line_manager_employee_id := Stg_Vil_EmployeeDetailsEmp."Dotted Line Manager Emp ID";
        Rec_EmpMst.dotted_line_manager_name := Stg_Vil_EmployeeDetailsEmp."Dotted Line Manager Name";
        Rec_EmpMst.functional_area := Stg_Vil_EmployeeDetailsEmp."Functional Area";
        Rec_EmpMst.functional_area_code := Stg_Vil_EmployeeDetailsEmp."Functional Area Code";
        Rec_EmpMst.functional_area_cost_center := Stg_Vil_EmployeeDetailsEmp."Functional Area Cost Center";
        Rec_EmpMst."functional_head" := Stg_Vil_EmployeeDetailsEmp."Functional Head";
        Rec_EmpMst."group_company" := Stg_Vil_EmployeeDetailsEmp."Group Company";
        Rec_EmpMst."hod" := Stg_Vil_EmployeeDetailsEmp.hod;
        Rec_EmpMst.hod_email_id := Stg_Vil_EmployeeDetailsEmp."HOD Email ID";
        Rec_EmpMst.hrbp_email_id := Stg_Vil_EmployeeDetailsEmp."HRBP Email ID";
        Rec_EmpMst.hrbp_employee_id := Stg_Vil_EmployeeDetailsEmp."HRBP Employee ID";
        Rec_EmpMst.hrbp_name := Stg_Vil_EmployeeDetailsEmp."HRBP Name";
        Rec_EmpMst.is_on_notice_period := Stg_Vil_EmployeeDetailsEmp."Is on Notice Period";
        Rec_EmpMst.mobile_access := Stg_Vil_EmployeeDetailsEmp."Mobile Access";
        Rec_EmpMst.notice_period_assigned := Stg_Vil_EmployeeDetailsEmp."Notice Period Assigned";
        Rec_EmpMst.pms_active_goal_plan := Stg_Vil_EmployeeDetailsEmp."PMS Active Goal Plan";
        Rec_EmpMst.notice_period_start_date := Stg_Vil_EmployeeDetailsEmp."Notice Period Start Date";
        Rec_EmpMst.pending_employees := Stg_Vil_EmployeeDetailsEmp."Pending Employees";
        Rec_EmpMst.performance_designation_department := Stg_Vil_EmployeeDetailsEmp."Performance Desig Department";
        Rec_EmpMst."performance_manager" := Stg_Vil_EmployeeDetailsEmp."Performance Manager";
        Rec_EmpMst."probation_period" := Stg_Vil_EmployeeDetailsEmp."Probation Period";
        Rec_EmpMst."rehire_by" := Stg_Vil_EmployeeDetailsEmp."Rehire By";
        Rec_EmpMst."rehire_on" := Stg_Vil_EmployeeDetailsEmp."Rehire On";
        Rec_EmpMst."rehire_reason" := Stg_Vil_EmployeeDetailsEmp."Rehire Reason";
        Rec_EmpMst."salary_structure" := Stg_Vil_EmployeeDetailsEmp."Salary Structure";
        Rec_EmpMst."termination_comment" := Stg_Vil_EmployeeDetailsEmp."Termination Comment";
        Rec_EmpMst."total_ctc" := Stg_Vil_EmployeeDetailsEmp."Total CTC";
        Rec_EmpMst.total_ctc_in_base_currency := Stg_Vil_EmployeeDetailsEmp."Total CTC in Base Currency";
        Rec_EmpMst."variable_pay" := Stg_Vil_EmployeeDetailsEmp."Variable Pay";
        Rec_EmpMst."total_experience" := Stg_Vil_EmployeeDetailsEmp."Total Experience";
        Rec_EmpMst.variable_pay_in_base_currency := Stg_Vil_EmployeeDetailsEmp."Variable Pay in Base Currency";
        Rec_EmpMst.variable_pay_with_name := Stg_Vil_EmployeeDetailsEmp."Variable Pay with Name";
        Rec_EmpMst.variable_pay_with_name_in_base_currency := Stg_Vil_EmployeeDetailsEmp."Var Pay withName in BaseCurr";
        Rec_EmpMst."absconding_from_date" := Stg_Vil_EmployeeDetailsEmp."Absconding From Date";
        Rec_EmpMst."anniversary_date" := Stg_Vil_EmployeeDetailsEmp."Anniversary Date";
        Rec_EmpMst."base_office_location" := Stg_Vil_EmployeeDetailsEmp."Base Office Location";
        Rec_EmpMst."candidate_id" := Stg_Vil_EmployeeDetailsEmp."Candidate ID";
        Rec_EmpMst."blood_group" := Stg_Vil_EmployeeDetailsEmp."Blood Group";
        Rec_EmpMst."center_type" := Stg_Vil_EmployeeDetailsEmp."Center Type";
        Rec_EmpMst."city_type" := Stg_Vil_EmployeeDetailsEmp."City Type";
        Rec_EmpMst.date_of_birth_access := Stg_Vil_EmployeeDetailsEmp."Date of Birth Access";
        Rec_EmpMst.date_of_resignation := Stg_Vil_EmployeeDetailsEmp."Date of Resignation";
        Rec_EmpMst.esic_applicable := Stg_Vil_EmployeeDetailsEmp."ESIC Applicable";
        Rec_EmpMst.esic_applicable_from := Stg_Vil_EmployeeDetailsEmp."ESIC Applicable From";
        Rec_EmpMst."esic_number" := Stg_Vil_EmployeeDetailsEmp."ESIC Number";
        Rec_EmpMst."esic_registration_code" := Stg_Vil_EmployeeDetailsEmp."ESIC Registration Code";
        Rec_EmpMst."education_details" := Stg_Vil_EmployeeDetailsEmp."Education Details";
        Rec_EmpMst."emergency_contact_number" := Stg_Vil_EmployeeDetailsEmp."Emergency Contact Number";
        Rec_EmpMst."emergency_contact_person" := Stg_Vil_EmployeeDetailsEmp."Emergency Contact Person";
        Rec_EmpMst."emergency_contact_relation" := Stg_Vil_EmployeeDetailsEmp."Emergency Contact Relation";
        Rec_EmpMst."emergency_contact_country_code" := Stg_Vil_EmployeeDetailsEmp."Emergency Contact Country Code";
        Rec_EmpMst."existing_member_of_eps" := Stg_Vil_EmployeeDetailsEmp."Existing Member of EPS";
        Rec_EmpMst."facebook_id" := Stg_Vil_EmployeeDetailsEmp."Facebook ID";
        Rec_EmpMst."gratuity_number" := Stg_Vil_EmployeeDetailsEmp."Gratuity Number";
        Rec_EmpMst."group_date_of_joining" := Stg_Vil_EmployeeDetailsEmp."Group Date of Joining";
        Rec_EmpMst.is_aadhaar_document_uploaded := Stg_Vil_EmployeeDetailsEmp."Is Aadhaar Document Uploaded";
        Rec_EmpMst."is_absconding" := Stg_Vil_EmployeeDetailsEmp."is absconding";
        Rec_EmpMst."is_attachments_uploaded" := Stg_Vil_EmployeeDetailsEmp."Is Attachments Uploaded";
        Rec_EmpMst."is_document_for_offer_uploaded" := Stg_Vil_EmployeeDetailsEmp."Is Document for Offer Uploaded";
        Rec_EmpMst."is_documents_for_offer_uploaded" := Stg_Vil_EmployeeDetailsEmp."Is Documents for Offer Uploaded";
        Rec_EmpMst."is_driving_licence_document_uploaded" := Stg_Vil_EmployeeDetailsEmp."Is Driving Licence Document Uploaded";
        Rec_EmpMst.is_election_id_card_document_uploaded := Stg_Vil_EmployeeDetailsEmp."Is Election ID Card Document Uploaded";
        Rec_EmpMst.is_pan_card_document_uploaded := Stg_Vil_EmployeeDetailsEmp."Is PAN Card Document Uploaded";
        Rec_EmpMst.is_passbook_of_bank_or_post_office_document_uploaded := Stg_Vil_EmployeeDetailsEmp."Is Passbook of Bank or Post Office Document Uploaded";
        Rec_EmpMst.is_passport_document_uploaded := Stg_Vil_EmployeeDetailsEmp."Is Passport Document Uploaded";
        Rec_EmpMst.is_profile_picture_document_uploaded := Stg_Vil_EmployeeDetailsEmp."Is Profile Picture Document Uploaded";
        Rec_EmpMst."location_type" := Stg_Vil_EmployeeDetailsEmp."Location Type";
        Rec_EmpMst."linkedin_id" := Stg_Vil_EmployeeDetailsEmp."LinkedIn ID";
        Rec_EmpMst.marriage_anniversary_access := Stg_Vil_EmployeeDetailsEmp."Marriage Anniversary Access";
        Rec_EmpMst.name_as_per_esic := Stg_Vil_EmployeeDetailsEmp."Name as per ESIC";
        Rec_EmpMst."office_address" := Stg_Vil_EmployeeDetailsEmp."Office Address";
        Rec_EmpMst."office_area" := Stg_Vil_EmployeeDetailsEmp."Office Area";
        Rec_EmpMst."office_city" := Stg_Vil_EmployeeDetailsEmp."Office City";
        Rec_EmpMst."office_country" := Stg_Vil_EmployeeDetailsEmp."office country";
        Rec_EmpMst."office_region" := Stg_Vil_EmployeeDetailsEmp."office region";
        Rec_EmpMst.office_location_cost_center := Stg_Vil_EmployeeDetailsEmp."Office Location Cost Center";
        Rec_EmpMst.office_mobile_country_code := Stg_Vil_EmployeeDetailsEmp."Office Mobile Country Code";
        Rec_EmpMst."office_state" := Stg_Vil_EmployeeDetailsEmp."Office State";
        Rec_EmpMst."pf_contribution" := Stg_Vil_EmployeeDetailsEmp."PF Contribution";
        Rec_EmpMst."pf_applicable_from" := Stg_Vil_EmployeeDetailsEmp."PF Applicable From";
        Rec_EmpMst."pf_number" := Stg_Vil_EmployeeDetailsEmp."PF Number";
        Rec_EmpMst."pf_registration_location" := Stg_Vil_EmployeeDetailsEmp."PF Registration Location";
        Rec_EmpMst."pf_restricted" := Stg_Vil_EmployeeDetailsEmp."PF Restricted";
        Rec_EmpMst."pt_state" := Stg_Vil_EmployeeDetailsEmp."PT State";
        Rec_EmpMst."primary_mobile_country_code" := Stg_Vil_EmployeeDetailsEmp."Primary Mobile Country Code";
        Rec_EmpMst."self_service" := Stg_Vil_EmployeeDetailsEmp."Self Service";
        Rec_EmpMst."restrict_company_pf" := Stg_Vil_EmployeeDetailsEmp."Restrict Company PF";
        Rec_EmpMst."user_unique_id" := Stg_Vil_EmployeeDetailsEmp."User Unique ID";
        Rec_EmpMst."uan_number" := Stg_Vil_EmployeeDetailsEmp."UAN Number";
        Rec_EmpMst."actual_dob" := Stg_Vil_EmployeeDetailsEmp."Actual DOB";
        Rec_EmpMst."accommodation_type" := Stg_Vil_EmployeeDetailsEmp."Accommodation Type";
        Rec_EmpMst."avg_kra_rating" := Stg_Vil_EmployeeDetailsEmp."Average KRA Rating";
        Rec_EmpMst."concern_raised_by_employee" := Stg_Vil_EmployeeDetailsEmp."Concern Raised by Employee";
        Rec_EmpMst."exit_analyst_hr" := Stg_Vil_EmployeeDetailsEmp."Exit Analyst HR";
        Rec_EmpMst.fathers_name := Stg_Vil_EmployeeDetailsEmp."Father's Name";
        Rec_EmpMst.group_hr_head := Stg_Vil_EmployeeDetailsEmp."Group HR Head";
        Rec_EmpMst.gross_sal := Stg_Vil_EmployeeDetailsEmp."Gross Salary";
        Rec_EmpMst.hod_zh_fh := Stg_Vil_EmployeeDetailsEmp."HOD/ZH/FH";
        Rec_EmpMst.letter_of_concern := Stg_Vil_EmployeeDetailsEmp."Letter of Concern";
        Rec_EmpMst."letter_of_concern_detail" := Stg_Vil_EmployeeDetailsEmp."Letter of Concern Detail";
        Rec_EmpMst.md_chairman_director_group_ops := Stg_Vil_EmployeeDetailsEmp."MD/Chairman/Director/Group Ops";
        Rec_EmpMst.no_of_absent := Stg_Vil_EmployeeDetailsEmp."No. of Absent";
        Rec_EmpMst.no_of_high_negligence := Stg_Vil_EmployeeDetailsEmp."No. of High Negligence";
        Rec_EmpMst.no_of_low_negligence := Stg_Vil_EmployeeDetailsEmp."No. of Low Negligence";
        Rec_EmpMst.no_of_incidents := Stg_Vil_EmployeeDetailsEmp."No. of Incidents";
        Rec_EmpMst.no_of_shabash_cards := Stg_Vil_EmployeeDetailsEmp."No. of Shabash Cards";
        Rec_EmpMst.no_of_tickets := Stg_Vil_EmployeeDetailsEmp."No. of Tickets";
        Rec_EmpMst."pli_frequency" := Stg_Vil_EmployeeDetailsEmp."PLI Frequency";
        Rec_EmpMst."pli" := Stg_Vil_EmployeeDetailsEmp.pli; // AB 090725
        Rec_EmpMst."shirt_size" := Stg_Vil_EmployeeDetailsEmp."Shirt Size";
        Rec_EmpMst."work_from_home_applicability" := Stg_Vil_EmployeeDetailsEmp."Work from Home Applicability";
        Rec_EmpMst."work_from_home_ops" := Stg_Vil_EmployeeDetailsEmp."Work from Home Ops";
        Rec_EmpMst."current_city" := Stg_Vil_EmployeeDetailsEmp."Current City";
        Rec_EmpMst."current_state" := Stg_Vil_EmployeeDetailsEmp."Current State";
        Rec_EmpMst."current_country" := Stg_Vil_EmployeeDetailsEmp."Current Country";
        Rec_EmpMst."emergency_address" := Stg_Vil_EmployeeDetailsEmp."Emergency Address";
        Rec_EmpMst."office_mobile_access" := Stg_Vil_EmployeeDetailsEmp."Office Mobile Access";
        Rec_EmpMst."permanent_address" := Stg_Vil_EmployeeDetailsEmp."Permanent Address";
        Rec_EmpMst."permanent_pin_code" := Stg_Vil_EmployeeDetailsEmp."Permanent PIN Code";
        Rec_EmpMst."permanent_city" := Stg_Vil_EmployeeDetailsEmp."Permanent City";
        Rec_EmpMst."permanent_country" := Stg_Vil_EmployeeDetailsEmp."Permanent Country";
        Rec_EmpMst."permanent_state" := Stg_Vil_EmployeeDetailsEmp."Permanent State";
        Rec_EmpMst."personal_mobile_access" := Stg_Vil_EmployeeDetailsEmp."Personal Mobile Access";
        Rec_EmpMst."personal_mobile_no" := Stg_Vil_EmployeeDetailsEmp."Personal Mobile No";
        Rec_EmpMst.personal_email_id_access := Stg_Vil_EmployeeDetailsEmp."Personal Email ID Access";
        Rec_EmpMst."home" := Stg_Vil_EmployeeDetailsEmp.home;
        Rec_EmpMst."fax" := Stg_Vil_EmployeeDetailsEmp.fax;
        Rec_EmpMst."blackberry_pin" := Stg_Vil_EmployeeDetailsEmp."Blackberry PIN";
        Rec_EmpMst."personal" := Stg_Vil_EmployeeDetailsEmp.personal;
        Rec_EmpMst."bank_ifsc" := Stg_Vil_EmployeeDetailsEmp."Bank IFSC";
        Rec_EmpMst."aadhaar_number" := Stg_Vil_EmployeeDetailsEmp."Aadhaar Number";
        Rec_EmpMst."eps_applicability" := Stg_Vil_EmployeeDetailsEmp."EPS Applicability";
        Rec_EmpMst.Insert();

        DimensionValue.SetRange("Dimension Code", 'EMPLOYEE');
        DimensionValue.SetRange(Code, Rec_EmpMst."No.");
        if not DimensionValue.FindFirst() then begin
            DimensionValue.Init();
            DimensionValue.Validate("Dimension Code", 'EMPLOYEE');
            DimensionValue.Validate(Code, Rec_EmpMst."No.");
            DimensionValue.Validate(Name, Rec_EmpMst.FullName());
            // Evaluate(DimensionValue."Staging Code", Rec_EmpMst."No.");
            DimensionValue."Global Dimension No." := 4;
            if Rec_EmpMst.Active then
                DimensionValue.Blocked := false else
                DimensionValue.Blocked := true;
            DimensionValue.Insert();
        end else begin
            DimensionValue.Validate(Name, Rec_EmpMst.FullName());
            // Evaluate(DimensionValue."Staging Code", Rec_EmpMst."No.");
            DimensionValue."Global Dimension No." := 4;
            if Rec_EmpMst.Active then
                DimensionValue.Blocked := false else
                DimensionValue.Blocked := true;
            DimensionValue.Modify();
        end;
    end;


    [TryFunction]
    procedure ModifyDarwinEmpMaster(Stg_Vil_EmployeeDetailsEmp: Record Stg_Vil_Employee_Master; Rec_EmpMst: Record "Employee")
    var
        Rec_PostCode: Record "Post Code";
    begin
        Rec_EmpMst.Validate("First Name", Stg_Vil_EmployeeDetailsEmp."First Name");
        Rec_EmpMst."Middle Name" := Stg_Vil_EmployeeDetailsEmp."Middle Name";
        Rec_EmpMst.Validate("Last Name", Stg_Vil_EmployeeDetailsEmp."Last Name");
        Rec_EmpMst.Validate(Active, Stg_Vil_EmployeeDetailsEmp.Active);
        Rec_EmpMst.Validate("Bank Account No.", Stg_Vil_EmployeeDetailsEmp."Bank Account");
        Rec_EmpMst."Bank Branch No." := Stg_Vil_EmployeeDetailsEmp."Bank Branch";
        if StrLen(Stg_Vil_EmployeeDetailsEmp."Current Address") > 100 then
            Rec_EmpMst.Address := CopyStr(Stg_Vil_EmployeeDetailsEmp."Current Address", 1, 100)
        else
            Rec_EmpMst.Address := Stg_Vil_EmployeeDetailsEmp."Current Address";
        Rec_EmpMst.date_of_birth := Stg_Vil_EmployeeDetailsEmp."Date of Birth";
        Rec_EmpMst.group_date_of_joining := Stg_Vil_EmployeeDetailsEmp."Date of Joining";
        Rec_EmpMst.Designation := Stg_Vil_EmployeeDetailsEmp.designation;
        // Rec_EmpMst."Entry No." := Stg_Vil_EmployeeDetailsEmp.srno1;
        case Stg_Vil_EmployeeDetailsEmp.Gender of
            'Female':
                Rec_EmpMst.Gender := Rec_EmpMst.Gender::Female;
            'Male':
                Rec_EmpMst.Gender := Rec_EmpMst.Gender::Male;
            'Self-Described':
                Rec_EmpMst.Gender := Rec_EmpMst.Gender::"Self-Described";
        end;

        Rec_EmpMst.office_area := Stg_Vil_EmployeeDetailsEmp.office;
        Rec_EmpMst.personal_email_id := Stg_Vil_EmployeeDetailsEmp."Personal Email ID";
        Rec_EmpMst."Employee Bank Name" := Stg_Vil_EmployeeDetailsEmp."Bank Name";
        Rec_EmpMst."Employee Grade" := Stg_Vil_EmployeeDetailsEmp.grade;
        Rec_EmpMst.job_level := Stg_Vil_EmployeeDetailsEmp."Job Level";
        Rec_EmpMst.job_level_code := Stg_Vil_EmployeeDetailsEmp."Job Level Code";
        Rec_EmpMst.role_name := Stg_Vil_EmployeeDetailsEmp."Role Name";
        Rec_EmpMst.role_code := Stg_Vil_EmployeeDetailsEmp."Role Code";
        Rec_EmpMst."Company E-Mail" := Stg_Vil_EmployeeDetailsEmp."Company Email ID";
        Rec_EmpMst.separation_status := Stg_Vil_EmployeeDetailsEmp."Separation Status";
        Rec_EmpMst.hod_employee_id := Stg_Vil_EmployeeDetailsEmp."HOD Email ID";
        Rec_EmpMst.group_company_code := Stg_Vil_EmployeeDetailsEmp."Group Company Code";
        Rec_EmpMst.department_code := Stg_Vil_EmployeeDetailsEmp."Department Code";
        Rec_EmpMst.work_area_code := Stg_Vil_EmployeeDetailsEmp."Work Area Code";
        Rec_EmpMst.date_of_exit := Stg_Vil_EmployeeDetailsEmp."Date of Exit";
        Rec_EmpMst.office_mobile_no := Stg_Vil_EmployeeDetailsEmp."Office Mobile No";
        Rec_EmpMst.primary_mobile_number := Stg_Vil_EmployeeDetailsEmp."Primary Mobile Number";
        Rec_EmpMst.bank_pan := Stg_Vil_EmployeeDetailsEmp."Bank PAN";
        Rec_EmpMst.direct_manager_employee_id := Stg_Vil_EmployeeDetailsEmp."Direct Manager Employee ID";
        Rec_EmpMst."departments_hierarchy" := Stg_Vil_EmployeeDetailsEmp."Departments Hierarchy";
        Rec_EmpMst."Department_Name" := Stg_Vil_EmployeeDetailsEmp."Department Name";
        Rec_EmpMst.office_location := Stg_Vil_EmployeeDetailsEmp."Office Location";
        Rec_EmpMst."band" := Stg_Vil_EmployeeDetailsEmp.band;
        Rec_EmpMst.Validate(Active, Stg_Vil_EmployeeDetailsEmp.Active);
        Rec_EmpMst.attendance_policy := Stg_Vil_EmployeeDetailsEmp."Attendance Policy";
        Rec_EmpMst.date_of_activation := Stg_Vil_EmployeeDetailsEmp."Date of Activation";
        Rec_EmpMst."Date of Joining" := Stg_Vil_EmployeeDetailsEmp."Date of Joining";
        Rec_EmpMst."business_unit" := Stg_Vil_EmployeeDetailsEmp."Business Unit";
        Rec_EmpMst.business_unit_cost_center := Stg_Vil_EmployeeDetailsEmp."Business Unit Cost Center";
        Rec_EmpMst.Validate("ctc", Stg_Vil_EmployeeDetailsEmp.ctc);
        Rec_EmpMst.Validate(ctc_in_base_currency, Stg_Vil_EmployeeDetailsEmp."CTC in Base Currency");
        Rec_EmpMst.Validate(checkin_access, Stg_Vil_EmployeeDetailsEmp."Check-in Access");
        Rec_EmpMst."Cost Center Code" := Stg_Vil_EmployeeDetailsEmp."Cost Center";
        Rec_EmpMst.cost_center_id := Stg_Vil_EmployeeDetailsEmp."Cost Center ID";
        Rec_EmpMst.cost_center_name := Stg_Vil_EmployeeDetailsEmp."Cost Center Name";
        Rec_EmpMst."department" := Stg_Vil_EmployeeDetailsEmp.department;
        Rec_EmpMst.department_cost_center := Stg_Vil_EmployeeDetailsEmp."Department Cost Center";
        Rec_EmpMst.departments_hierarchy_with_codes := Stg_Vil_EmployeeDetailsEmp."Departmnt Hierarchy with Codes";
        Rec_EmpMst.designation_alias := Stg_Vil_EmployeeDetailsEmp."Designation Alias";
        Rec_EmpMst.designation_effective_from := Stg_Vil_EmployeeDetailsEmp."Designation Effective From";
        Rec_EmpMst.direct_manager := Stg_Vil_EmployeeDetailsEmp."Direct Manager";
        Rec_EmpMst."pli" := Stg_Vil_EmployeeDetailsEmp.pli;
        Rec_EmpMst.direct_manager_position_id := Stg_Vil_EmployeeDetailsEmp."direct manager position id";
        Rec_EmpMst.direct_manager_email := Stg_Vil_EmployeeDetailsEmp."Direct Manager Email";
        Rec_EmpMst.direct_manager_name := Stg_Vil_EmployeeDetailsEmp."Direct Manager Name";
        Rec_EmpMst.Validate("division", Stg_Vil_EmployeeDetailsEmp.division);
        Rec_EmpMst.direct_reportees_employee_id := Stg_Vil_EmployeeDetailsEmp."Direct Reportees Employee ID";
        Rec_EmpMst.do_not_hire := Stg_Vil_EmployeeDetailsEmp."Do Not Hire";
        Rec_EmpMst.do_not_hire_comment := Stg_Vil_EmployeeDetailsEmp."Do Not Hire Comment";
        Rec_EmpMst.dotted_line_manager := Stg_Vil_EmployeeDetailsEmp."Dotted Line Manager";
        Rec_EmpMst.dotted_line_manager_email := Stg_Vil_EmployeeDetailsEmp."Dotted Line Manager Email";
        Rec_EmpMst.dotted_line_manager_employee_id := Stg_Vil_EmployeeDetailsEmp."Dotted Line Manager Emp ID";
        Rec_EmpMst.dotted_line_manager_name := Stg_Vil_EmployeeDetailsEmp."Dotted Line Manager Name";
        Rec_EmpMst.functional_area := Stg_Vil_EmployeeDetailsEmp."Functional Area";
        Rec_EmpMst.functional_area_code := Stg_Vil_EmployeeDetailsEmp."Functional Area Code";
        Rec_EmpMst.functional_area_cost_center := Stg_Vil_EmployeeDetailsEmp."Functional Area Cost Center";
        Rec_EmpMst."functional_head" := Stg_Vil_EmployeeDetailsEmp."Functional Head";
        Rec_EmpMst."group_company" := Stg_Vil_EmployeeDetailsEmp."Group Company";
        Rec_EmpMst."hod" := Stg_Vil_EmployeeDetailsEmp.hod;
        Rec_EmpMst.hod_email_id := Stg_Vil_EmployeeDetailsEmp."HOD Email ID";
        Rec_EmpMst.hrbp_email_id := Stg_Vil_EmployeeDetailsEmp."HRBP Email ID";
        Rec_EmpMst.hrbp_employee_id := Stg_Vil_EmployeeDetailsEmp."HRBP Employee ID";
        Rec_EmpMst.hrbp_name := Stg_Vil_EmployeeDetailsEmp."HRBP Name";
        Rec_EmpMst.is_on_notice_period := Stg_Vil_EmployeeDetailsEmp."Is on Notice Period";
        Rec_EmpMst.mobile_access := Stg_Vil_EmployeeDetailsEmp."Mobile Access";
        Rec_EmpMst.notice_period_assigned := Stg_Vil_EmployeeDetailsEmp."Notice Period Assigned";
        Rec_EmpMst.pms_active_goal_plan := Stg_Vil_EmployeeDetailsEmp."PMS Active Goal Plan";
        Rec_EmpMst.notice_period_start_date := Stg_Vil_EmployeeDetailsEmp."Notice Period Start Date";
        Rec_EmpMst.pending_employees := Stg_Vil_EmployeeDetailsEmp."Pending Employees";
        Rec_EmpMst.performance_designation_department := Stg_Vil_EmployeeDetailsEmp."Performance Desig Department";
        Rec_EmpMst."performance_manager" := Stg_Vil_EmployeeDetailsEmp."Performance Manager";
        Evaluate(Rec_EmpMst."probation_period", Stg_Vil_EmployeeDetailsEmp."Probation Period");
        Rec_EmpMst."rehire_by" := Stg_Vil_EmployeeDetailsEmp."Rehire By";
        Rec_EmpMst."rehire_on" := Stg_Vil_EmployeeDetailsEmp."Rehire On";
        Rec_EmpMst."rehire_reason" := Stg_Vil_EmployeeDetailsEmp."Rehire Reason";
        Rec_EmpMst."salary_structure" := Stg_Vil_EmployeeDetailsEmp."Salary Structure";
        Rec_EmpMst."termination_comment" := Stg_Vil_EmployeeDetailsEmp."Termination Comment";
        Rec_EmpMst."total_ctc" := Stg_Vil_EmployeeDetailsEmp."Total CTC";
        Rec_EmpMst.total_ctc_in_base_currency := Stg_Vil_EmployeeDetailsEmp."Total CTC in Base Currency";
        Rec_EmpMst."variable_pay" := Stg_Vil_EmployeeDetailsEmp."Variable Pay";
        Rec_EmpMst."total_experience" := Stg_Vil_EmployeeDetailsEmp."Total Experience";
        Rec_EmpMst.variable_pay_in_base_currency := Stg_Vil_EmployeeDetailsEmp."Variable Pay in Base Currency";
        Rec_EmpMst.variable_pay_with_name := Stg_Vil_EmployeeDetailsEmp."Variable Pay with Name";
        Rec_EmpMst.variable_pay_with_name_in_base_currency := Stg_Vil_EmployeeDetailsEmp."Var Pay withName in BaseCurr";
        Rec_EmpMst."absconding_from_date" := Stg_Vil_EmployeeDetailsEmp."Absconding From Date";
        Rec_EmpMst."anniversary_date" := Stg_Vil_EmployeeDetailsEmp."Anniversary Date";
        Rec_EmpMst."base_office_location" := Stg_Vil_EmployeeDetailsEmp."Base Office Location";
        Rec_EmpMst."candidate_id" := Stg_Vil_EmployeeDetailsEmp."Candidate ID";
        Rec_EmpMst."blood_group" := Stg_Vil_EmployeeDetailsEmp."Blood Group";
        Rec_EmpMst."center_type" := Stg_Vil_EmployeeDetailsEmp."Center Type";
        Rec_EmpMst."city_type" := Stg_Vil_EmployeeDetailsEmp."City Type";
        Rec_EmpMst.date_of_birth_access := Stg_Vil_EmployeeDetailsEmp."Date of Birth Access";
        Rec_EmpMst.date_of_resignation := Stg_Vil_EmployeeDetailsEmp."Date of Resignation";
        Rec_EmpMst.esic_applicable := Stg_Vil_EmployeeDetailsEmp."ESIC Applicable";
        Rec_EmpMst.esic_applicable_from := Stg_Vil_EmployeeDetailsEmp."ESIC Applicable From";
        Rec_EmpMst."esic_number" := Stg_Vil_EmployeeDetailsEmp."ESIC Number";
        Rec_EmpMst."esic_registration_code" := Stg_Vil_EmployeeDetailsEmp."ESIC Registration Code";
        Rec_EmpMst."education_details" := Stg_Vil_EmployeeDetailsEmp."Education Details";
        Rec_EmpMst."emergency_contact_number" := Stg_Vil_EmployeeDetailsEmp."Emergency Contact Number";
        Rec_EmpMst."emergency_contact_person" := Stg_Vil_EmployeeDetailsEmp."Emergency Contact Person";
        Rec_EmpMst."emergency_contact_relation" := Stg_Vil_EmployeeDetailsEmp."Emergency Contact Relation";
        Rec_EmpMst."emergency_contact_country_code" := Stg_Vil_EmployeeDetailsEmp."Emergency Contact Country Code";
        Rec_EmpMst."existing_member_of_eps" := Stg_Vil_EmployeeDetailsEmp."Existing Member of EPS";
        Rec_EmpMst."facebook_id" := Stg_Vil_EmployeeDetailsEmp."Facebook ID";
        Rec_EmpMst."gratuity_number" := Stg_Vil_EmployeeDetailsEmp."Gratuity Number";
        Rec_EmpMst."group_date_of_joining" := Stg_Vil_EmployeeDetailsEmp."Group Date of Joining";
        Rec_EmpMst.is_aadhaar_document_uploaded := Stg_Vil_EmployeeDetailsEmp."Is Aadhaar Document Uploaded";
        Rec_EmpMst."is_absconding" := Stg_Vil_EmployeeDetailsEmp."is absconding";
        Rec_EmpMst."is_attachments_uploaded" := Stg_Vil_EmployeeDetailsEmp."Is Attachments Uploaded";
        Rec_EmpMst."is_document_for_offer_uploaded" := Stg_Vil_EmployeeDetailsEmp."Is Document for Offer Uploaded";
        Rec_EmpMst."is_documents_for_offer_uploaded" := Stg_Vil_EmployeeDetailsEmp."Is Documents for Offer Uploaded";
        Rec_EmpMst."is_driving_licence_document_uploaded" := Stg_Vil_EmployeeDetailsEmp."Is Driving Licence Document Uploaded";
        Rec_EmpMst.is_election_id_card_document_uploaded := Stg_Vil_EmployeeDetailsEmp."Is Election ID Card Document Uploaded";
        Rec_EmpMst.is_pan_card_document_uploaded := Stg_Vil_EmployeeDetailsEmp."Is PAN Card Document Uploaded";
        Rec_EmpMst.is_passbook_of_bank_or_post_office_document_uploaded := Stg_Vil_EmployeeDetailsEmp."Is Passbook of Bank or Post Office Document Uploaded";
        Rec_EmpMst.is_passport_document_uploaded := Stg_Vil_EmployeeDetailsEmp."Is Passport Document Uploaded";
        Rec_EmpMst.is_profile_picture_document_uploaded := Stg_Vil_EmployeeDetailsEmp."Is Profile Picture Document Uploaded";
        Rec_EmpMst."location_type" := Stg_Vil_EmployeeDetailsEmp."Location Type";
        Rec_EmpMst."linkedin_id" := Stg_Vil_EmployeeDetailsEmp."LinkedIn ID";
        Rec_EmpMst.marriage_anniversary_access := Stg_Vil_EmployeeDetailsEmp."Marriage Anniversary Access";
        Rec_EmpMst.name_as_per_esic := Stg_Vil_EmployeeDetailsEmp."Name as per ESIC";
        Rec_EmpMst."office_address" := Stg_Vil_EmployeeDetailsEmp."Office Address";
        Rec_EmpMst."office_area" := Stg_Vil_EmployeeDetailsEmp."Office Area";
        Rec_EmpMst."office_city" := Stg_Vil_EmployeeDetailsEmp."Office City";
        Rec_EmpMst."office_country" := Stg_Vil_EmployeeDetailsEmp."office country";
        Rec_EmpMst."office_region" := Stg_Vil_EmployeeDetailsEmp."office region";
        Rec_EmpMst.office_location_cost_center := Stg_Vil_EmployeeDetailsEmp."Office Location Cost Center";
        Rec_EmpMst.office_mobile_country_code := Stg_Vil_EmployeeDetailsEmp."Office Mobile Country Code";
        Rec_EmpMst."office_state" := Stg_Vil_EmployeeDetailsEmp."Office State";
        Rec_EmpMst."pf_contribution" := Stg_Vil_EmployeeDetailsEmp."PF Contribution";
        Rec_EmpMst."pf_applicable_from" := Stg_Vil_EmployeeDetailsEmp."PF Applicable From";
        Rec_EmpMst."pf_number" := Stg_Vil_EmployeeDetailsEmp."PF Number";
        Rec_EmpMst."pf_registration_location" := Stg_Vil_EmployeeDetailsEmp."PF Registration Location";
        Rec_EmpMst."pf_restricted" := Stg_Vil_EmployeeDetailsEmp."PF Restricted";
        Rec_EmpMst."pt_state" := Stg_Vil_EmployeeDetailsEmp."PT State";
        Rec_EmpMst."primary_mobile_country_code" := Stg_Vil_EmployeeDetailsEmp."Primary Mobile Country Code";
        Rec_EmpMst."self_service" := Stg_Vil_EmployeeDetailsEmp."Self Service";
        Rec_EmpMst."restrict_company_pf" := Stg_Vil_EmployeeDetailsEmp."Restrict Company PF";
        Rec_EmpMst."user_unique_id" := Stg_Vil_EmployeeDetailsEmp."User Unique ID";
        Rec_EmpMst."uan_number" := Stg_Vil_EmployeeDetailsEmp."UAN Number";
        Rec_EmpMst."actual_dob" := Stg_Vil_EmployeeDetailsEmp."Actual DOB";
        Rec_EmpMst."accommodation_type" := Stg_Vil_EmployeeDetailsEmp."Accommodation Type";
        Rec_EmpMst."avg_kra_rating" := Stg_Vil_EmployeeDetailsEmp."Average KRA Rating";
        Rec_EmpMst."concern_raised_by_employee" := Stg_Vil_EmployeeDetailsEmp."Concern Raised by Employee";
        Rec_EmpMst."exit_analyst_hr" := Stg_Vil_EmployeeDetailsEmp."Exit Analyst HR";
        Rec_EmpMst.fathers_name := Stg_Vil_EmployeeDetailsEmp."Father's Name";
        Rec_EmpMst.group_hr_head := Stg_Vil_EmployeeDetailsEmp."Group HR Head";
        Rec_EmpMst.gross_sal := Stg_Vil_EmployeeDetailsEmp."Gross Salary";
        Rec_EmpMst.hod_zh_fh := Stg_Vil_EmployeeDetailsEmp."HOD/ZH/FH";
        Rec_EmpMst.letter_of_concern := Stg_Vil_EmployeeDetailsEmp."Letter of Concern";
        Rec_EmpMst."letter_of_concern_detail" := Stg_Vil_EmployeeDetailsEmp."Letter of Concern Detail";
        Rec_EmpMst.md_chairman_director_group_ops := Stg_Vil_EmployeeDetailsEmp."MD/Chairman/Director/Group Ops";
        Rec_EmpMst.no_of_absent := Stg_Vil_EmployeeDetailsEmp."No. of Absent";
        Rec_EmpMst.no_of_high_negligence := Stg_Vil_EmployeeDetailsEmp."No. of High Negligence";
        Rec_EmpMst.no_of_low_negligence := Stg_Vil_EmployeeDetailsEmp."No. of Low Negligence";
        Rec_EmpMst.no_of_incidents := Stg_Vil_EmployeeDetailsEmp."No. of Incidents";
        Rec_EmpMst.no_of_shabash_cards := Stg_Vil_EmployeeDetailsEmp."No. of Shabash Cards";
        Rec_EmpMst.no_of_tickets := Stg_Vil_EmployeeDetailsEmp."No. of Tickets";
        Rec_EmpMst."pli_frequency" := Stg_Vil_EmployeeDetailsEmp."PLI Frequency";
        // Rec_EmpMst."pli" := Stg_Vil_EmployeeDetailsEmp.pli; // AB 090725
        Rec_EmpMst."shirt_size" := Stg_Vil_EmployeeDetailsEmp."Shirt Size";
        Rec_EmpMst."work_from_home_applicability" := Stg_Vil_EmployeeDetailsEmp."Work from Home Applicability";
        Rec_EmpMst."work_from_home_ops" := Stg_Vil_EmployeeDetailsEmp."Work from Home Ops";
        Rec_EmpMst."current_city" := Stg_Vil_EmployeeDetailsEmp."Current City";
        Rec_EmpMst."current_state" := Stg_Vil_EmployeeDetailsEmp."Current State";
        Rec_EmpMst."current_country" := Stg_Vil_EmployeeDetailsEmp."Current Country";
        Rec_EmpMst."emergency_address" := Stg_Vil_EmployeeDetailsEmp."Emergency Address";
        Rec_EmpMst."office_mobile_access" := Stg_Vil_EmployeeDetailsEmp."Office Mobile Access";
        Rec_EmpMst."permanent_address" := Stg_Vil_EmployeeDetailsEmp."Permanent Address";
        Rec_EmpMst."permanent_pin_code" := Stg_Vil_EmployeeDetailsEmp."Permanent PIN Code";
        Rec_EmpMst."permanent_city" := Stg_Vil_EmployeeDetailsEmp."Permanent City";
        Rec_EmpMst."permanent_country" := Stg_Vil_EmployeeDetailsEmp."Permanent Country";
        Rec_EmpMst."permanent_state" := Stg_Vil_EmployeeDetailsEmp."Permanent State";
        Rec_EmpMst."personal_mobile_access" := Stg_Vil_EmployeeDetailsEmp."Personal Mobile Access";
        Rec_EmpMst."personal_mobile_no" := Stg_Vil_EmployeeDetailsEmp."Personal Mobile No";
        Rec_EmpMst.personal_email_id_access := Stg_Vil_EmployeeDetailsEmp."Personal Email ID Access";
        Rec_EmpMst."home" := Stg_Vil_EmployeeDetailsEmp.home;
        Rec_EmpMst."fax" := Stg_Vil_EmployeeDetailsEmp.fax;
        Rec_EmpMst."blackberry_pin" := Stg_Vil_EmployeeDetailsEmp."Blackberry PIN";
        Rec_EmpMst."personal" := Stg_Vil_EmployeeDetailsEmp.personal;
        Rec_EmpMst."bank_ifsc" := Stg_Vil_EmployeeDetailsEmp."Bank IFSC";
        Rec_EmpMst."aadhaar_number" := Stg_Vil_EmployeeDetailsEmp."Aadhaar Number";
        Rec_EmpMst."eps_applicability" := Stg_Vil_EmployeeDetailsEmp."EPS Applicability";
    end;

}