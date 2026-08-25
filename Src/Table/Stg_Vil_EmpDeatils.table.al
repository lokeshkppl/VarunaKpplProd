table 50099 "Stg_Vil_EmployeeDetails"
{
    DataClassification = ToBeClassified;
    Caption = 'Employee Details';

    fields
    {
        field(1; "srno1"; Integer) { }
        field(2; "employee_id"; Code[20]) { }
        field(3; "full_name"; Text[100]) { }
        field(4; "bank_name"; Text[100]) { }
        field(5; "grade"; Text[50]) { }
        field(6; "job_level"; Text[50]) { }
        field(7; "job_level_code"; Code[20]) { }
        field(8; "role_name"; Text[100]) { }
        field(9; "role_code"; Code[20]) { }
        field(10; "bank_account"; Code[30]) { }
        field(11; "company_email_id"; Text[100]) { }
        field(12; "separation_status"; Boolean) { }
        field(13; "dependents"; Integer) { }
        field(14; "hod_employee_id"; Code[20]) { }
        field(15; "group_company_code"; Code[20]) { }
        field(16; "department_code"; Code[20]) { }
        field(17; "work_area_code"; Code[20]) { }
        field(18; "date_of_exit"; Date) { }
        field(19; "office_mobile_no"; Code[20]) { }
        field(20; "primary_mobile_number"; Code[20]) { }
        field(21; "bank_pan"; Code[20]) { }
        field(22; "direct_manager_employee_id"; Code[20]) { }
        field(23; "departments_hierarchy"; Text[250]) { }
        field(24; "department_name"; Text[100]) { }
        field(25; "office_location"; Text[100]) { }
        field(26; "band"; Text[50]) { }
        field(27; "Entryon"; DateTime) { }
        field(28; "Updateon"; DateTime) { }
        field(29; "Active"; Boolean) { }
        field(30; "admin_deactivate_reason"; Text[250]) { }
        field(31; "admin_deactivation_type"; Text[100]) { }
        field(32; "attendance_policy"; Text[100]) { }
        field(33; "business_unit"; Text[100]) { }
        field(34; "business_unit_cost_center"; Code[20]) { }
        field(35; "ctc"; Decimal) { }
        field(36; "ctc_in_base_currency"; Decimal) { }
        field(37; "checkin_access"; Boolean) { }
        field(38; "cost_center"; Text[100]) { }
        field(39; "cost_center_id"; Code[20]) { }
        field(40; "cost_center_name"; Text[100]) { }
        field(41; "date_of_activation"; Date) { }
        field(42; "date_of_joining"; Date) { }
        field(43; "department"; Text[100]) { }
        field(44; "department_cost_center"; Code[20]) { }
        field(45; "departments_hierarchy_with_codes"; Text[250]) { }
        field(46; "designation"; Text[100]) { }
        field(47; "designation_alias"; Text[100]) { }
        field(48; "designation_effective_from"; Date) { }
        field(49; "direct_manager"; Text[100]) { }
        field(50; "direct_manager_position_id"; Code[20]) { }
        field(51; "direct_manager_email"; Text[100]) { }
        field(52; "direct_manager_name"; Text[100]) { }
        field(53; "division"; Text[100]) { }
        field(54; "direct_reportees_employee_id"; Code[20]) { }
        field(55; "do_not_hire"; Boolean) { }
        field(56; "do_not_hire_comment"; Text[250]) { }
        field(57; "dotted_line_manager"; Text[100]) { }
        field(58; "dotted_line_manager_email"; Text[100]) { }
        field(59; "dotted_line_manager_employee_id"; Code[20]) { }
        field(60; "dotted_line_manager_name"; Text[100]) { }
        field(61; "functional_area"; Text[100]) { }
        field(62; "functional_area_code"; Code[20]) { }
        field(63; "functional_area_cost_center"; Code[20]) { }
        field(64; "functional_head"; Text[100]) { }
        field(65; "group_company"; Text[100]) { }
        field(66; "hod"; Text[100]) { }
        field(67; "hod_email_id"; Text[100]) { }
        field(68; "hrbp_email_id"; Text[100]) { }
        field(69; "hrbp_employee_id"; Code[20]) { }
        field(70; "hrbp_name"; Text[100]) { }
        field(71; "is_on_notice_period"; Boolean) { }
        field(72; "mobile_access"; Boolean) { }
        field(73; "notice_period_assigned"; Integer) { }
        field(74; "pms_active_goal_plan"; Text[100]) { }
        field(75; "notice_period_start_date"; Date) { }
        field(76; "pending_employees"; Integer) { }
        field(77; "performance_designation_department"; Text[100]) { }
        field(78; "performance_manager"; Text[100]) { }
        field(79; "probation_period"; Integer) { }
        field(80; "rehire_by"; Code[20]) { }
        field(81; "rehire_on"; Date) { }
        field(82; "rehire_reason"; Text[100]) { }
        field(83; "salary_structure"; Text[100]) { }
        field(84; "termination_comment"; Text[250]) { }
        field(85; "total_ctc"; Decimal) { }
        field(86; "total_ctc_in_base_currency"; Decimal) { }
        field(87; "variable_pay"; Decimal) { }
        field(88; "total_experience"; Decimal) { }
        field(89; "variable_pay_in_base_currency"; Decimal) { }
        field(100; "variable_pay_with_name"; Text[100]) { }
        field(101; "variable_pay_with_name_in_base_currency"; Text[100]) { }
        field(102; "absconding_from_date"; Date) { }
        field(103; "anniversary_date"; Date) { }
        field(104; "base_office_location"; Text[100]) { }
        field(105; "blood_group"; Text[10]) { }
        field(106; "candidate_id"; Code[20]) { }
        field(107; "center_type"; Text[50]) { }
        field(108; "city_type"; Text[50]) { }
        field(109; "date_of_birth"; Date) { }
        field(110; "date_of_birth_access"; Boolean) { }
        field(111; "date_of_resignation"; Date) { }
        field(112; "esic_applicable"; Boolean) { }
        field(113; "esic_applicable_from"; Date) { }
        field(114; "esic_number"; Code[20]) { }
        field(115; "esic_registration_code"; Code[20]) { }
        field(116; "education_details"; Text[250]) { }
        field(117; "emergency_contact_number"; Code[20]) { }
        field(118; "emergency_contact_person"; Text[100]) { }
        field(119; "emergency_contact_relation"; Text[50]) { }
        field(120; "emergency_contact_country_code"; Code[10]) { }
        field(121; "existing_member_of_eps"; Boolean) { }
        field(122; "facebook_id"; Text[100]) { }
        field(123; "first_name"; Text[50]) { }
        field(124; "gender"; Option) { OptionMembers = Male,Female,Other; }
        field(125; "gratuity_number"; Code[20]) { }
        field(126; "group_date_of_joining"; Date) { }
        field(127; "is_aadhaar_document_uploaded"; Boolean) { }
        field(128; "is_absconding"; Boolean) { }
        field(129; "is_attachments_uploaded"; Boolean) { }
        field(130; "is_document_for_offer_uploaded"; Boolean) { }
        field(131; "is_documents_for_offer_uploaded"; Boolean) { }
        field(132; "is_driving_licence_document_uploaded"; Boolean) { }
        field(133; "is_election_id_card_document_uploaded"; Boolean) { }
        field(134; "is_pan_card_document_uploaded"; Boolean) { }
        field(135; "is_passbook_of_bank_or_post_office_document_uploaded"; Boolean) { }
        field(136; "is_passport_document_uploaded"; Boolean) { }
        field(137; "is_profile_picture_document_uploaded"; Boolean) { }
        field(138; "last_name"; Text[50]) { }
        field(139; "location_type"; Text[50]) { }
        field(140; "linkedin_id"; Text[100]) { }
        field(141; "marriage_anniversary_access"; Boolean) { }
        field(142; "name_as_per_aadhar"; Text[100]) { }
        field(143; "name_as_per_esic"; Text[100]) { }
        field(144; "office_address"; Text[250]) { }
        field(145; "office_area"; Text[100]) { }
        field(146; "office_city"; Text[100]) { }
        field(147; "office_country"; Text[100]) { }
        field(148; "office_region"; Text[100]) { }
        field(149; "office_location_cost_center"; Text[100]) { }
        field(150; "office_mobile_country_code"; Code[10]) { DataClassification = SystemMetadata; }
        field(151; "office_state"; Code[50]) { DataClassification = SystemMetadata; }
        field(152; "pf_contribution"; Decimal) { DataClassification = SystemMetadata; }
        field(153; "pf_applicable_from"; Date) { DataClassification = SystemMetadata; }
        field(154; "pf_number"; Code[30]) { DataClassification = SystemMetadata; }
        field(155; "pf_registration_location"; Code[50]) { DataClassification = SystemMetadata; }
        field(156; "pf_restricted"; Boolean) { DataClassification = SystemMetadata; }
        field(157; "pt_state"; Code[50]) { DataClassification = SystemMetadata; }
        field(158; "primary_mobile_country_code"; Code[10]) { DataClassification = SystemMetadata; }
        field(159; "self_service"; Boolean) { DataClassification = SystemMetadata; }
        field(160; "restrict_company_pf"; Boolean) { DataClassification = SystemMetadata; }
        field(161; "user_unique_id"; Code[50]) { DataClassification = SystemMetadata; }
        field(162; "uan_number"; Code[30]) { DataClassification = SystemMetadata; }
        field(163; "actual_dob"; Date) { DataClassification = SystemMetadata; }
        field(164; "accommodation_type"; Code[50]) { DataClassification = SystemMetadata; }
        field(165; "avg_kra_rating"; Decimal) { DataClassification = SystemMetadata; }
        field(166; "concern_raised_by_employee"; Boolean) { DataClassification = SystemMetadata; }
        field(167; "exit_analyst_hr"; Code[50]) { DataClassification = SystemMetadata; }
        field(168; "fathers_name"; Text[100]) { DataClassification = SystemMetadata; }
        field(169; "group_hr_head"; Code[50]) { DataClassification = SystemMetadata; }
        field(170; "gross_sal"; Decimal) { DataClassification = SystemMetadata; }
        field(171; "hod_zh_fh"; Code[50]) { DataClassification = SystemMetadata; }
        field(172; "letter_of_concern"; Boolean) { DataClassification = SystemMetadata; }
        field(173; "letter_of_concern_detail"; Text[250]) { DataClassification = SystemMetadata; }
        field(174; "md_chairman_director_group_ops"; Code[50]) { DataClassification = SystemMetadata; }
        field(175; "no_of_absent"; Integer) { DataClassification = SystemMetadata; }
        field(176; "no_of_high_negligence"; Integer) { DataClassification = SystemMetadata; }
        field(177; "no_of_low_negligence"; Integer) { DataClassification = SystemMetadata; }
        field(178; "no_of_incidents"; Integer) { DataClassification = SystemMetadata; }
        field(179; "no_of_shabash_cards"; Integer) { DataClassification = SystemMetadata; }
        field(180; "no_of_tickets"; Integer) { DataClassification = SystemMetadata; }
        field(181; "pli_frequency"; Code[50]) { DataClassification = SystemMetadata; }
        field(182; "pli"; Decimal) { DataClassification = SystemMetadata; }
        field(183; "shirt_size"; Code[10]) { DataClassification = SystemMetadata; }
        field(184; "work_from_home_applicability"; Boolean) { DataClassification = SystemMetadata; }
        field(185; "work_from_home_ops"; Boolean) { DataClassification = SystemMetadata; }
        field(186; "current_address"; Text[250]) { DataClassification = SystemMetadata; }
        field(187; "current_city"; Code[50]) { DataClassification = SystemMetadata; }
        field(188; "current_pin_code"; Code[10]) { DataClassification = SystemMetadata; }
        field(189; "current_state"; Code[50]) { DataClassification = SystemMetadata; }
        field(190; "current_country"; Code[50]) { DataClassification = SystemMetadata; }
        field(191; "emergency_address"; Text[250]) { DataClassification = SystemMetadata; }
        field(192; "office_mobile_access"; Boolean) { DataClassification = SystemMetadata; }
        field(193; "permanent_address"; Text[250]) { DataClassification = SystemMetadata; }
        field(194; "permanent_pin_code"; Code[10]) { DataClassification = SystemMetadata; }
        field(195; "permanent_city"; Code[50]) { DataClassification = SystemMetadata; }
        field(196; "permanent_country"; Code[50]) { DataClassification = SystemMetadata; }
        field(197; "permanent_state"; Code[50]) { DataClassification = SystemMetadata; }
        field(198; "personal_email_id"; Text[100]) { DataClassification = SystemMetadata; }
        field(199; "personal_mobile_access"; Boolean) { DataClassification = SystemMetadata; }
        field(200; "personal_mobile_no"; Code[20]) { DataClassification = SystemMetadata; }
        field(201; "personal_email_id_access"; Boolean) { DataClassification = SystemMetadata; }
        field(202; "office"; Text[100]) { DataClassification = SystemMetadata; }
        field(203; "home"; Text[100]) { DataClassification = SystemMetadata; }
        field(204; "fax"; Code[20]) { DataClassification = SystemMetadata; }
        field(205; "blackberry_pin"; Code[20]) { DataClassification = SystemMetadata; }
        field(206; "personal"; Text[100]) { DataClassification = SystemMetadata; }
        field(207; "bank_branch"; Code[50]) { DataClassification = SystemMetadata; }
        field(208; "bank_ifsc"; Code[20]) { DataClassification = SystemMetadata; }
        field(209; "aadhaar_number"; Code[20]) { DataClassification = SystemMetadata; }
        field(210; "eps_applicability"; Boolean) { DataClassification = SystemMetadata; }
        field(211; Error; Boolean)
        {
        }
        field(212; "Error Message Dim"; Text[1024])
        {
        }
        field(215; "Error Message Emp"; Text[1024])
        {
        }
        field(216; "Error Message Darwin"; Text[1024])
        {
        }
        field(213; "Emp Created"; Boolean) { }
        field(214; "Emp No."; Code[20]) { }
    }
    keys
    {
        key(PK; "employee_id") { Clustered = true; }
    }
}
