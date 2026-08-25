tableextension 50195 "Employee TableExt" extends Employee
{

    fields
    {

        field(50004; "bank_name"; Text[100]) { }
        field(50005; "grade"; Text[50]) { }
        field(50006; "job_level"; Text[50]) { }
        field(50007; "job_level_code"; Code[20]) { }
        field(50008; "role_name"; Text[100]) { }
        field(50009; "role_code"; Code[20]) { }
        field(50011; "company_email_id"; Text[100]) { }
        field(50012; "separation_status"; Text[50]) { }
        field(50013; "dependents"; Integer) { }
        field(50014; "hod_employee_id"; Code[20]) { }
        field(50015; "group_company_code"; Code[20]) { }
        field(50016; "department_code"; Code[20]) { }
        field(50017; "work_area_code"; Code[20]) { }
        field(50018; "date_of_exit"; Date) { }
        field(50019; "office_mobile_no"; Code[20]) { }
        field(50020; "primary_mobile_number"; Code[20]) { }
        field(50021; "bank_pan"; Code[20]) { }
        field(50022; "direct_manager_employee_id"; Code[20]) { }
        field(50023; "departments_hierarchy"; Text[250]) { }
        field(50024; "department_name"; Text[100]) { }
        field(50025; "office_location"; Text[100]) { }
        field(50026; "band"; Text[50]) { }
        field(50027; "Entryon"; DateTime) { }
        field(50028; "Updateon"; DateTime) { }
        field(50029; "Active"; Boolean) { }
        field(50030; "admin_deactivate_reason"; Text[250]) { }
        field(50031; "admin_deactivation_type"; Text[100]) { }
        field(50032; "attendance_policy"; Text[100]) { }
        field(50033; "business_unit"; Text[100]) { }
        field(50034; "business_unit_cost_center"; Code[20]) { }
        field(50035; "ctc"; Decimal) { }
        field(50036; "ctc_in_base_currency"; Decimal) { }
        field(50037; "checkin_access"; Boolean) { }
        field(50038; "cost_center"; Text[100]) { }
        field(50039; "cost_center_id"; Code[20]) { }
        field(50040; "cost_center_name"; Text[100]) { }
        field(50041; "date_of_activation"; Date) { }
        field(50043; "department"; Text[100]) { }
        field(50044; "department_cost_center"; Code[20]) { }
        field(50045; "departments_hierarchy_with_codes"; Text[250]) { }
        field(50047; "designation_alias"; Text[100]) { }
        field(50048; "designation_effective_from"; Date) { }
        field(50049; "direct_manager"; Text[100]) { }
        field(50050; "direct_manager_position_id"; Code[20]) { }
        field(50051; "direct_manager_email"; Text[100]) { }
        field(50052; "direct_manager_name"; Text[100]) { }
        field(50053; "division"; Text[100]) { }
        field(50054; "direct_reportees_employee_id"; Code[20]) { }
        field(50055; "do_not_hire"; Boolean) { }
        field(50056; "do_not_hire_comment"; Text[250]) { }
        field(50057; "dotted_line_manager"; Text[100]) { }
        field(50058; "dotted_line_manager_email"; Text[100]) { }
        field(50059; "dotted_line_manager_employee_id"; Code[20]) { }
        field(50060; "dotted_line_manager_name"; Text[100]) { }
        field(50061; "functional_area"; Text[100]) { }
        field(50062; "functional_area_code"; Code[20]) { }
        field(50063; "functional_area_cost_center"; Code[20]) { }
        field(50064; "functional_head"; Text[100]) { }
        field(50065; "group_company"; Text[100]) { }
        field(50066; "hod"; Text[100]) { }
        field(50067; "hod_email_id"; Text[100]) { }
        field(50068; "hrbp_email_id"; Text[100]) { }
        field(50069; "hrbp_employee_id"; Code[20]) { }
        field(50070; "hrbp_name"; Text[100]) { }
        field(50071; "is_on_notice_period"; Boolean) { }
        field(50072; "mobile_access"; Boolean) { }
        field(50073; "notice_period_assigned"; Integer) { }
        field(50074; "pms_active_goal_plan"; Boolean) { }
        field(50075; "notice_period_start_date"; Date) { }
        field(50076; "pending_employees"; Integer) { }
        field(50077; "performance_designation_department"; Text[100]) { }
        field(50078; "performance_manager"; Text[100]) { }
        field(50079; "probation_period"; Text[200]) { }
        field(50080; "rehire_by"; Code[20]) { }
        field(50081; "rehire_on"; Date) { }
        field(50082; "rehire_reason"; Text[100]) { }
        field(50083; "salary_structure"; Text[100]) { }
        field(50084; "termination_comment"; Text[250]) { }
        field(50085; "total_ctc"; Decimal) { }
        field(50086; "total_ctc_in_base_currency"; Decimal) { }
        field(50087; "variable_pay"; Decimal) { }
        field(50088; "total_experience"; Decimal) { }
        field(50089; "variable_pay_in_base_currency"; Decimal) { }
        field(50100; "variable_pay_with_name"; Text[100]) { }
        field(50101; "variable_pay_with_name_in_base_currency"; Text[100]) { }
        field(50102; "absconding_from_date"; Date) { }
        field(50103; "anniversary_date"; Date) { }
        field(50104; "base_office_location"; Text[100]) { }
        field(50105; "blood_group"; Text[10]) { }
        field(50106; "candidate_id"; Code[20]) { }
        field(50107; "center_type"; Text[50]) { }
        field(50108; "city_type"; Text[50]) { }
        field(50110; "date_of_birth_access"; Boolean) { }
        field(50111; "date_of_resignation"; Date) { }
        field(50112; "esic_applicable"; Boolean) { }
        field(50113; "esic_applicable_from"; Date) { }
        field(50114; "esic_number"; Code[20]) { }
        field(50115; "esic_registration_code"; Code[20]) { }
        field(50116; "education_details"; Text[250]) { }
        field(50117; "emergency_contact_number"; Code[20]) { }
        field(50118; "emergency_contact_person"; Text[100]) { }
        field(50119; "emergency_contact_relation"; Text[50]) { }
        field(50120; "emergency_contact_country_code"; Code[10]) { }
        field(50121; "existing_member_of_eps"; Boolean) { }
        field(50122; "facebook_id"; Text[100]) { }
        field(50125; "gratuity_number"; Code[20]) { }
        field(50126; "group_date_of_joining"; Date) { }
        field(50127; "is_aadhaar_document_uploaded"; Boolean) { }
        field(50128; "is_absconding"; Boolean) { }
        field(50129; "is_attachments_uploaded"; Boolean) { }
        field(50130; "is_document_for_offer_uploaded"; Boolean) { }
        field(50131; "is_documents_for_offer_uploaded"; Boolean) { }
        field(50132; "is_driving_licence_document_uploaded"; Boolean) { }
        field(50133; "is_election_id_card_document_uploaded"; Boolean) { }
        field(50134; "is_pan_card_document_uploaded"; Boolean) { }
        field(50135; "is_passbook_of_bank_or_post_office_document_uploaded"; Boolean) { }
        field(50136; "is_passport_document_uploaded"; Boolean) { }
        field(50137; "is_profile_picture_document_uploaded"; Boolean) { }

        field(50139; "location_type"; Text[50]) { }
        field(50140; "linkedin_id"; Text[100]) { }
        field(50141; "marriage_anniversary_access"; Boolean) { }
        field(50142; "name_as_per_aadhar"; Text[100]) { }
        field(50143; "name_as_per_esic"; Text[100]) { }
        field(50144; "office_address"; Text[250]) { }
        field(50145; "office_area"; Text[100]) { }
        field(50146; "office_city"; Text[100]) { }
        field(50147; "office_country"; Text[100]) { }
        field(50148; "office_region"; Text[100]) { }
        field(50149; "office_location_cost_center"; Text[100]) { }
        field(50150; "office_mobile_country_code"; Code[10]) { DataClassification = SystemMetadata; }
        field(50151; "office_state"; Code[50]) { DataClassification = SystemMetadata; }
        field(50152; "pf_contribution"; Boolean) { DataClassification = SystemMetadata; }
        field(50153; "pf_applicable_from"; Date) { DataClassification = SystemMetadata; }
        field(50154; "pf_number"; Code[30]) { DataClassification = SystemMetadata; }
        field(50155; "pf_registration_location"; Code[50]) { DataClassification = SystemMetadata; }
        field(50156; "pf_restricted"; Boolean) { DataClassification = SystemMetadata; }
        field(50157; "pt_state"; Code[50]) { DataClassification = SystemMetadata; }
        field(50158; "primary_mobile_country_code"; Code[10]) { DataClassification = SystemMetadata; }
        field(50159; "self_service"; Boolean) { DataClassification = SystemMetadata; }
        field(50160; "restrict_company_pf"; Boolean) { DataClassification = SystemMetadata; }
        field(50161; "user_unique_id"; Code[50]) { DataClassification = SystemMetadata; }
        field(50162; "uan_number"; Code[30]) { DataClassification = SystemMetadata; }
        field(50163; "actual_dob"; Date) { DataClassification = SystemMetadata; }
        field(50164; "accommodation_type"; Code[50]) { DataClassification = SystemMetadata; }
        field(50165; "avg_kra_rating"; Decimal) { DataClassification = SystemMetadata; }
        field(50166; "concern_raised_by_employee"; Text[250]) { DataClassification = SystemMetadata; }
        field(50167; "exit_analyst_hr"; Code[50]) { DataClassification = SystemMetadata; }
        field(50168; "fathers_name"; Text[100]) { DataClassification = SystemMetadata; }
        field(50169; "group_hr_head"; Code[50]) { DataClassification = SystemMetadata; }
        field(50170; "gross_sal"; Decimal) { DataClassification = SystemMetadata; }
        field(50171; "hod_zh_fh"; Code[50]) { DataClassification = SystemMetadata; }
        field(50172; "letter_of_concern"; Text[250]) { DataClassification = SystemMetadata; }
        field(50173; "letter_of_concern_detail"; Text[250]) { DataClassification = SystemMetadata; }
        field(50174; "md_chairman_director_group_ops"; Code[50]) { DataClassification = SystemMetadata; }
        field(50175; "no_of_absent"; Integer) { DataClassification = SystemMetadata; }
        field(50176; "no_of_high_negligence"; Integer) { DataClassification = SystemMetadata; }
        field(50177; "no_of_low_negligence"; Integer) { DataClassification = SystemMetadata; }
        field(50178; "no_of_incidents"; Integer) { DataClassification = SystemMetadata; }
        field(50179; "no_of_shabash_cards"; Integer) { DataClassification = SystemMetadata; }
        field(50180; "no_of_tickets"; Integer) { DataClassification = SystemMetadata; }
        field(50181; "pli_frequency"; Code[50]) { DataClassification = SystemMetadata; }
        field(50182; "pli"; Text[20]) { DataClassification = SystemMetadata; }
        field(50183; "shirt_size"; Code[10]) { DataClassification = SystemMetadata; }
        field(50184; "work_from_home_applicability"; Boolean) { DataClassification = SystemMetadata; }
        field(50185; "work_from_home_ops"; Boolean) { DataClassification = SystemMetadata; }
        field(50187; "current_city"; Code[50]) { DataClassification = SystemMetadata; }
        field(50189; "current_state"; Code[50]) { DataClassification = SystemMetadata; }
        field(50190; "current_country"; Code[50]) { DataClassification = SystemMetadata; }
        field(50191; "emergency_address"; Text[250]) { DataClassification = SystemMetadata; }
        field(50192; "office_mobile_access"; Text[30]) { DataClassification = SystemMetadata; }
        field(50193; "permanent_address"; Text[250]) { DataClassification = SystemMetadata; }
        field(50194; "permanent_pin_code"; Code[10]) { DataClassification = SystemMetadata; }
        field(50195; "permanent_city"; Code[50]) { DataClassification = SystemMetadata; }
        field(50196; "permanent_country"; Code[50]) { DataClassification = SystemMetadata; }
        field(50197; "permanent_state"; Code[50]) { DataClassification = SystemMetadata; }
        field(50199; "personal_mobile_access"; Boolean) { DataClassification = SystemMetadata; }
        field(50200; "personal_mobile_no"; Code[20]) { DataClassification = SystemMetadata; }
        field(50201; "personal_email_id_access"; Boolean) { DataClassification = SystemMetadata; }
        field(50203; "home"; Text[100]) { DataClassification = SystemMetadata; }
        field(50204; "fax"; Code[20]) { DataClassification = SystemMetadata; }
        field(50205; "blackberry_pin"; Code[20]) { DataClassification = SystemMetadata; }
        field(50206; "personal"; Text[100]) { DataClassification = SystemMetadata; }

        field(50208; "bank_ifsc"; Code[20]) { DataClassification = SystemMetadata; }
        field(50209; "aadhaar_number"; Code[20]) { DataClassification = SystemMetadata; }
        field(50210; "eps_applicability"; Boolean) { DataClassification = SystemMetadata; }
        field(50220; "User Name"; Text[80])
        {
            TableRelation = User."User Name";
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                user: Record User;
            begin
                if not Active then begin
                    user.SetRange("User Name",Rec."User Name");
                    if user.FindFirst() then begin
                        user.State := user.State::Disabled;
                        user.Modify();
                    end;
                end;
            end;
        }
        field(50221; "designation"; Text[100])
        {
        }
        field(50222; "personal_email_id"; Text[100]) { }
        field(50223; "Employee Bank Name"; Text[250]) { }
        field(50224; "Employee Grade"; Text[50]) { }
        field(50225; "date_of_birth"; Date) { }
        field(50226; "Date of Joining"; Date) { }
    }

    keys
    {
        // Add changes to keys here
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
}