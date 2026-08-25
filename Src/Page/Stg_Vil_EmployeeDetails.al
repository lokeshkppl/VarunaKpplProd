page 50031 Stg_Vil_EmployeeDetails
{
    ApplicationArea = All;
    Caption = 'Stg_Vil_EmployeeDetails';
    PageType = List;
    SourceTable = Stg_Vil_EmployeeDetails;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(srno1; Rec.srno1)
                {
                    ToolTip = 'Specifies the value of the srno1 field.', Comment = '%';
                }
                field(employee_id; Rec.employee_id)
                {
                    ToolTip = 'Specifies the value of the employee_id field.', Comment = '%';
                }
                field(first_name; Rec.first_name)
                {
                    ToolTip = 'Specifies the value of the first_name field.', Comment = '%';
                }
                field(full_name; Rec.full_name)
                {
                    ToolTip = 'Specifies the value of the full_name field.', Comment = '%';
                }
                field(Active; Rec.Active)
                {
                    ToolTip = 'Specifies the value of the Active field.', Comment = '%';
                }
                field(Entryon; Rec.Entryon)
                {
                    ToolTip = 'Specifies the value of the Entryon field.', Comment = '%';
                }
                field(Updateon; Rec.Updateon)
                {
                    ToolTip = 'Specifies the value of the Updateon field.', Comment = '%';
                }
                field(aadhaar_number; Rec.aadhaar_number)
                {
                    ToolTip = 'Specifies the value of the aadhaar_number field.', Comment = '%';
                }
                field(absconding_from_date; Rec.absconding_from_date)
                {
                    ToolTip = 'Specifies the value of the absconding_from_date field.', Comment = '%';
                }
                field(accommodation_type; Rec.accommodation_type)
                {
                    ToolTip = 'Specifies the value of the accommodation_type field.', Comment = '%';
                }
                field(actual_dob; Rec.actual_dob)
                {
                    ToolTip = 'Specifies the value of the actual_dob field.', Comment = '%';
                }
                field(admin_deactivate_reason; Rec.admin_deactivate_reason)
                {
                    ToolTip = 'Specifies the value of the admin_deactivate_reason field.', Comment = '%';
                }
                field(admin_deactivation_type; Rec.admin_deactivation_type)
                {
                    ToolTip = 'Specifies the value of the admin_deactivation_type field.', Comment = '%';
                }
                field(anniversary_date; Rec.anniversary_date)
                {
                    ToolTip = 'Specifies the value of the anniversary_date field.', Comment = '%';
                }
                field(attendance_policy; Rec.attendance_policy)
                {
                    ToolTip = 'Specifies the value of the attendance_policy field.', Comment = '%';
                }
                field(avg_kra_rating; Rec.avg_kra_rating)
                {
                    ToolTip = 'Specifies the value of the avg_kra_rating field.', Comment = '%';
                }
                field(band; Rec.band)
                {
                    ToolTip = 'Specifies the value of the band field.', Comment = '%';
                }
                field(bank_account; Rec.bank_account)
                {
                    ToolTip = 'Specifies the value of the bank_account field.', Comment = '%';
                }
                field(bank_branch; Rec.bank_branch)
                {
                    ToolTip = 'Specifies the value of the bank_branch field.', Comment = '%';
                }
                field(bank_ifsc; Rec.bank_ifsc)
                {
                    ToolTip = 'Specifies the value of the bank_ifsc field.', Comment = '%';
                }
                field(bank_name; Rec.bank_name)
                {
                    ToolTip = 'Specifies the value of the bank_name field.', Comment = '%';
                }
                field(bank_pan; Rec.bank_pan)
                {
                    ToolTip = 'Specifies the value of the bank_pan field.', Comment = '%';
                }
                field(base_office_location; Rec.base_office_location)
                {
                    ToolTip = 'Specifies the value of the base_office_location field.', Comment = '%';
                }
                field(blackberry_pin; Rec.blackberry_pin)
                {
                    ToolTip = 'Specifies the value of the blackberry_pin field.', Comment = '%';
                }
                field(blood_group; Rec.blood_group)
                {
                    ToolTip = 'Specifies the value of the blood_group field.', Comment = '%';
                }
                field(business_unit; Rec.business_unit)
                {
                    ToolTip = 'Specifies the value of the business_unit field.', Comment = '%';
                }
                field(business_unit_cost_center; Rec.business_unit_cost_center)
                {
                    ToolTip = 'Specifies the value of the business_unit_cost_center field.', Comment = '%';
                }
                field(candidate_id; Rec.candidate_id)
                {
                    ToolTip = 'Specifies the value of the candidate_id field.', Comment = '%';
                }
                field(center_type; Rec.center_type)
                {
                    ToolTip = 'Specifies the value of the center_type field.', Comment = '%';
                }
                field(checkin_access; Rec.checkin_access)
                {
                    ToolTip = 'Specifies the value of the checkin_access field.', Comment = '%';
                }
                field(city_type; Rec.city_type)
                {
                    ToolTip = 'Specifies the value of the city_type field.', Comment = '%';
                }
                field(company_email_id; Rec.company_email_id)
                {
                    ToolTip = 'Specifies the value of the company_email_id field.', Comment = '%';
                }
                field(concern_raised_by_employee; Rec.concern_raised_by_employee)
                {
                    ToolTip = 'Specifies the value of the concern_raised_by_employee field.', Comment = '%';
                }
                field(cost_center; Rec.cost_center)
                {
                    ToolTip = 'Specifies the value of the cost_center field.', Comment = '%';
                }
                field(cost_center_id; Rec.cost_center_id)
                {
                    ToolTip = 'Specifies the value of the cost_center_id field.', Comment = '%';
                }
                field(cost_center_name; Rec.cost_center_name)
                {
                    ToolTip = 'Specifies the value of the cost_center_name field.', Comment = '%';
                }
                field(ctc; Rec.ctc)
                {
                    ToolTip = 'Specifies the value of the ctc field.', Comment = '%';
                }
                field(ctc_in_base_currency; Rec.ctc_in_base_currency)
                {
                    ToolTip = 'Specifies the value of the ctc_in_base_currency field.', Comment = '%';
                }
                field(current_address; Rec.current_address)
                {
                    ToolTip = 'Specifies the value of the current_address field.', Comment = '%';
                }
                field(current_city; Rec.current_city)
                {
                    ToolTip = 'Specifies the value of the current_city field.', Comment = '%';
                }
                field(current_country; Rec.current_country)
                {
                    ToolTip = 'Specifies the value of the current_country field.', Comment = '%';
                }
                field(current_pin_code; Rec.current_pin_code)
                {
                    ToolTip = 'Specifies the value of the current_pin_code field.', Comment = '%';
                }
                field(current_state; Rec.current_state)
                {
                    ToolTip = 'Specifies the value of the current_state field.', Comment = '%';
                }
                field(date_of_activation; Rec.date_of_activation)
                {
                    ToolTip = 'Specifies the value of the date_of_activation field.', Comment = '%';
                }
                field(date_of_birth; Rec.date_of_birth)
                {
                    ToolTip = 'Specifies the value of the date_of_birth field.', Comment = '%';
                }
                field(date_of_birth_access; Rec.date_of_birth_access)
                {
                    ToolTip = 'Specifies the value of the date_of_birth_access field.', Comment = '%';
                }
                field(date_of_exit; Rec.date_of_exit)
                {
                    ToolTip = 'Specifies the value of the date_of_exit field.', Comment = '%';
                }
                field(date_of_joining; Rec.date_of_joining)
                {
                    ToolTip = 'Specifies the value of the date_of_joining field.', Comment = '%';
                }
                field(date_of_resignation; Rec.date_of_resignation)
                {
                    ToolTip = 'Specifies the value of the date_of_resignation field.', Comment = '%';
                }
                field(department; Rec.department)
                {
                    ToolTip = 'Specifies the value of the department field.', Comment = '%';
                }
                field(department_code; Rec.department_code)
                {
                    ToolTip = 'Specifies the value of the department_code field.', Comment = '%';
                }
                field(department_cost_center; Rec.department_cost_center)
                {
                    ToolTip = 'Specifies the value of the department_cost_center field.', Comment = '%';
                }
                field(department_name; Rec.department_name)
                {
                    ToolTip = 'Specifies the value of the department_name field.', Comment = '%';
                }
                field(departments_hierarchy; Rec.departments_hierarchy)
                {
                    ToolTip = 'Specifies the value of the departments_hierarchy field.', Comment = '%';
                }
                field(departments_hierarchy_with_codes; Rec.departments_hierarchy_with_codes)
                {
                    ToolTip = 'Specifies the value of the departments_hierarchy_with_codes field.', Comment = '%';
                }
                field(dependents; Rec.dependents)
                {
                    ToolTip = 'Specifies the value of the dependents field.', Comment = '%';
                }
                field(designation; Rec.designation)
                {
                    ToolTip = 'Specifies the value of the designation field.', Comment = '%';
                }
                field(designation_alias; Rec.designation_alias)
                {
                    ToolTip = 'Specifies the value of the designation_alias field.', Comment = '%';
                }
                field(designation_effective_from; Rec.designation_effective_from)
                {
                    ToolTip = 'Specifies the value of the designation_effective_from field.', Comment = '%';
                }
                field(direct_manager; Rec.direct_manager)
                {
                    ToolTip = 'Specifies the value of the direct_manager field.', Comment = '%';
                }
                field(direct_manager_email; Rec.direct_manager_email)
                {
                    ToolTip = 'Specifies the value of the direct_manager_email field.', Comment = '%';
                }
                field(direct_manager_employee_id; Rec.direct_manager_employee_id)
                {
                    ToolTip = 'Specifies the value of the direct_manager_employee_id field.', Comment = '%';
                }
                field(direct_manager_name; Rec.direct_manager_name)
                {
                    ToolTip = 'Specifies the value of the direct_manager_name field.', Comment = '%';
                }
                field(direct_manager_position_id; Rec.direct_manager_position_id)
                {
                    ToolTip = 'Specifies the value of the direct_manager_position_id field.', Comment = '%';
                }
                field(direct_reportees_employee_id; Rec.direct_reportees_employee_id)
                {
                    ToolTip = 'Specifies the value of the direct_reportees_employee_id field.', Comment = '%';
                }
                field(division; Rec.division)
                {
                    ToolTip = 'Specifies the value of the division field.', Comment = '%';
                }
                field(do_not_hire; Rec.do_not_hire)
                {
                    ToolTip = 'Specifies the value of the do_not_hire field.', Comment = '%';
                }
                field(do_not_hire_comment; Rec.do_not_hire_comment)
                {
                    ToolTip = 'Specifies the value of the do_not_hire_comment field.', Comment = '%';
                }
                field(dotted_line_manager; Rec.dotted_line_manager)
                {
                    ToolTip = 'Specifies the value of the dotted_line_manager field.', Comment = '%';
                }
                field(dotted_line_manager_email; Rec.dotted_line_manager_email)
                {
                    ToolTip = 'Specifies the value of the dotted_line_manager_email field.', Comment = '%';
                }
                field(dotted_line_manager_employee_id; Rec.dotted_line_manager_employee_id)
                {
                    ToolTip = 'Specifies the value of the dotted_line_manager_employee_id field.', Comment = '%';
                }
                field(dotted_line_manager_name; Rec.dotted_line_manager_name)
                {
                    ToolTip = 'Specifies the value of the dotted_line_manager_name field.', Comment = '%';
                }
                field(education_details; Rec.education_details)
                {
                    ToolTip = 'Specifies the value of the education_details field.', Comment = '%';
                }
                field(emergency_address; Rec.emergency_address)
                {
                    ToolTip = 'Specifies the value of the emergency_address field.', Comment = '%';
                }
                field(emergency_contact_country_code; Rec.emergency_contact_country_code)
                {
                    ToolTip = 'Specifies the value of the emergency_contact_country_code field.', Comment = '%';
                }
                field(emergency_contact_number; Rec.emergency_contact_number)
                {
                    ToolTip = 'Specifies the value of the emergency_contact_number field.', Comment = '%';
                }
                field(emergency_contact_person; Rec.emergency_contact_person)
                {
                    ToolTip = 'Specifies the value of the emergency_contact_person field.', Comment = '%';
                }
                field(emergency_contact_relation; Rec.emergency_contact_relation)
                {
                    ToolTip = 'Specifies the value of the emergency_contact_relation field.', Comment = '%';
                }

                field(eps_applicability; Rec.eps_applicability)
                {
                    ToolTip = 'Specifies the value of the eps_applicability field.', Comment = '%';
                }
                field(esic_applicable; Rec.esic_applicable)
                {
                    ToolTip = 'Specifies the value of the esic_applicable field.', Comment = '%';
                }
                field(esic_applicable_from; Rec.esic_applicable_from)
                {
                    ToolTip = 'Specifies the value of the esic_applicable_from field.', Comment = '%';
                }
                field(esic_number; Rec.esic_number)
                {
                    ToolTip = 'Specifies the value of the esic_number field.', Comment = '%';
                }
                field(esic_registration_code; Rec.esic_registration_code)
                {
                    ToolTip = 'Specifies the value of the esic_registration_code field.', Comment = '%';
                }
                field(existing_member_of_eps; Rec.existing_member_of_eps)
                {
                    ToolTip = 'Specifies the value of the existing_member_of_eps field.', Comment = '%';
                }
                field(exit_analyst_hr; Rec.exit_analyst_hr)
                {
                    ToolTip = 'Specifies the value of the exit_analyst_hr field.', Comment = '%';
                }
                field(facebook_id; Rec.facebook_id)
                {
                    ToolTip = 'Specifies the value of the facebook_id field.', Comment = '%';
                }
                field(fathers_name; Rec.fathers_name)
                {
                    ToolTip = 'Specifies the value of the fathers_name field.', Comment = '%';
                }
                field(fax; Rec.fax)
                {
                    ToolTip = 'Specifies the value of the fax field.', Comment = '%';
                }

                field(functional_area; Rec.functional_area)
                {
                    ToolTip = 'Specifies the value of the functional_area field.', Comment = '%';
                }
                field(functional_area_code; Rec.functional_area_code)
                {
                    ToolTip = 'Specifies the value of the functional_area_code field.', Comment = '%';
                }
                field(functional_area_cost_center; Rec.functional_area_cost_center)
                {
                    ToolTip = 'Specifies the value of the functional_area_cost_center field.', Comment = '%';
                }
                field(functional_head; Rec.functional_head)
                {
                    ToolTip = 'Specifies the value of the functional_head field.', Comment = '%';
                }
                field(gender; Rec.gender)
                {
                    ToolTip = 'Specifies the value of the gender field.', Comment = '%';
                }
                field(grade; Rec.grade)
                {
                    ToolTip = 'Specifies the value of the grade field.', Comment = '%';
                }
                field(gratuity_number; Rec.gratuity_number)
                {
                    ToolTip = 'Specifies the value of the gratuity_number field.', Comment = '%';
                }
                field(gross_sal; Rec.gross_sal)
                {
                    ToolTip = 'Specifies the value of the gross_sal field.', Comment = '%';
                }
                field(group_company; Rec.group_company)
                {
                    ToolTip = 'Specifies the value of the group_company field.', Comment = '%';
                }
                field(group_company_code; Rec.group_company_code)
                {
                    ToolTip = 'Specifies the value of the group_company_code field.', Comment = '%';
                }
                field(group_date_of_joining; Rec.group_date_of_joining)
                {
                    ToolTip = 'Specifies the value of the group_date_of_joining field.', Comment = '%';
                }
                field(group_hr_head; Rec.group_hr_head)
                {
                    ToolTip = 'Specifies the value of the group_hr_head field.', Comment = '%';
                }
                field(hod; Rec.hod)
                {
                    ToolTip = 'Specifies the value of the hod field.', Comment = '%';
                }
                field(hod_email_id; Rec.hod_email_id)
                {
                    ToolTip = 'Specifies the value of the hod_email_id field.', Comment = '%';
                }
                field(hod_employee_id; Rec.hod_employee_id)
                {
                    ToolTip = 'Specifies the value of the hod_employee_id field.', Comment = '%';
                }
                field(hod_zh_fh; Rec.hod_zh_fh)
                {
                    ToolTip = 'Specifies the value of the hod_zh_fh field.', Comment = '%';
                }
                field(home; Rec.home)
                {
                    ToolTip = 'Specifies the value of the home field.', Comment = '%';
                }
                field(hrbp_email_id; Rec.hrbp_email_id)
                {
                    ToolTip = 'Specifies the value of the hrbp_email_id field.', Comment = '%';
                }
                field(hrbp_employee_id; Rec.hrbp_employee_id)
                {
                    ToolTip = 'Specifies the value of the hrbp_employee_id field.', Comment = '%';
                }
                field(hrbp_name; Rec.hrbp_name)
                {
                    ToolTip = 'Specifies the value of the hrbp_name field.', Comment = '%';
                }
                field(is_aadhaar_document_uploaded; Rec.is_aadhaar_document_uploaded)
                {
                    ToolTip = 'Specifies the value of the is_aadhaar_document_uploaded field.', Comment = '%';
                }
                field(is_absconding; Rec.is_absconding)
                {
                    ToolTip = 'Specifies the value of the is_absconding field.', Comment = '%';
                }
                field(is_attachments_uploaded; Rec.is_attachments_uploaded)
                {
                    ToolTip = 'Specifies the value of the is_attachments_uploaded field.', Comment = '%';
                }
                field(is_document_for_offer_uploaded; Rec.is_document_for_offer_uploaded)
                {
                    ToolTip = 'Specifies the value of the is_document_for_offer_uploaded field.', Comment = '%';
                }
                field(is_documents_for_offer_uploaded; Rec.is_documents_for_offer_uploaded)
                {
                    ToolTip = 'Specifies the value of the is_documents_for_offer_uploaded field.', Comment = '%';
                }
                field(is_driving_licence_document_uploaded; Rec.is_driving_licence_document_uploaded)
                {
                    ToolTip = 'Specifies the value of the is_driving_licence_document_uploaded field.', Comment = '%';
                }
                field(is_election_id_card_document_uploaded; Rec.is_election_id_card_document_uploaded)
                {
                    ToolTip = 'Specifies the value of the is_election_id_card_document_uploaded field.', Comment = '%';
                }
                field(is_on_notice_period; Rec.is_on_notice_period)
                {
                    ToolTip = 'Specifies the value of the is_on_notice_period field.', Comment = '%';
                }
                field(is_pan_card_document_uploaded; Rec.is_pan_card_document_uploaded)
                {
                    ToolTip = 'Specifies the value of the is_pan_card_document_uploaded field.', Comment = '%';
                }
                field(is_passbook_of_bank_or_post_office_document_uploaded; Rec.is_passbook_of_bank_or_post_office_document_uploaded)
                {
                    ToolTip = 'Specifies the value of the is_passbook_of_bank_or_post_office_document_uploaded field.', Comment = '%';
                }
                field(is_passport_document_uploaded; Rec.is_passport_document_uploaded)
                {
                    ToolTip = 'Specifies the value of the is_passport_document_uploaded field.', Comment = '%';
                }
                field(is_profile_picture_document_uploaded; Rec.is_profile_picture_document_uploaded)
                {
                    ToolTip = 'Specifies the value of the is_profile_picture_document_uploaded field.', Comment = '%';
                }
                field(job_level; Rec.job_level)
                {
                    ToolTip = 'Specifies the value of the job_level field.', Comment = '%';
                }
                field(job_level_code; Rec.job_level_code)
                {
                    ToolTip = 'Specifies the value of the job_level_code field.', Comment = '%';
                }
                field(last_name; Rec.last_name)
                {
                    ToolTip = 'Specifies the value of the last_name field.', Comment = '%';
                }
                field(letter_of_concern; Rec.letter_of_concern)
                {
                    ToolTip = 'Specifies the value of the letter_of_concern field.', Comment = '%';
                }
                field(letter_of_concern_detail; Rec.letter_of_concern_detail)
                {
                    ToolTip = 'Specifies the value of the letter_of_concern_detail field.', Comment = '%';
                }
                field(linkedin_id; Rec.linkedin_id)
                {
                    ToolTip = 'Specifies the value of the linkedin_id field.', Comment = '%';
                }
                field(location_type; Rec.location_type)
                {
                    ToolTip = 'Specifies the value of the location_type field.', Comment = '%';
                }
                field(marriage_anniversary_access; Rec.marriage_anniversary_access)
                {
                    ToolTip = 'Specifies the value of the marriage_anniversary_access field.', Comment = '%';
                }
                field(md_chairman_director_group_ops; Rec.md_chairman_director_group_ops)
                {
                    ToolTip = 'Specifies the value of the md_chairman_director_group_ops field.', Comment = '%';
                }
                field(mobile_access; Rec.mobile_access)
                {
                    ToolTip = 'Specifies the value of the mobile_access field.', Comment = '%';
                }
                field(name_as_per_aadhar; Rec.name_as_per_aadhar)
                {
                    ToolTip = 'Specifies the value of the name_as_per_aadhar field.', Comment = '%';
                }
                field(name_as_per_esic; Rec.name_as_per_esic)
                {
                    ToolTip = 'Specifies the value of the name_as_per_esic field.', Comment = '%';
                }
                field(no_of_absent; Rec.no_of_absent)
                {
                    ToolTip = 'Specifies the value of the no_of_absent field.', Comment = '%';
                }
                field(no_of_high_negligence; Rec.no_of_high_negligence)
                {
                    ToolTip = 'Specifies the value of the no_of_high_negligence field.', Comment = '%';
                }
                field(no_of_incidents; Rec.no_of_incidents)
                {
                    ToolTip = 'Specifies the value of the no_of_incidents field.', Comment = '%';
                }
                field(no_of_low_negligence; Rec.no_of_low_negligence)
                {
                    ToolTip = 'Specifies the value of the no_of_low_negligence field.', Comment = '%';
                }
                field(no_of_shabash_cards; Rec.no_of_shabash_cards)
                {
                    ToolTip = 'Specifies the value of the no_of_shabash_cards field.', Comment = '%';
                }
                field(no_of_tickets; Rec.no_of_tickets)
                {
                    ToolTip = 'Specifies the value of the no_of_tickets field.', Comment = '%';
                }
                field(notice_period_assigned; Rec.notice_period_assigned)
                {
                    ToolTip = 'Specifies the value of the notice_period_assigned field.', Comment = '%';
                }
                field(notice_period_start_date; Rec.notice_period_start_date)
                {
                    ToolTip = 'Specifies the value of the notice_period_start_date field.', Comment = '%';
                }
                field(office; Rec.office)
                {
                    ToolTip = 'Specifies the value of the office field.', Comment = '%';
                }
                field(office_address; Rec.office_address)
                {
                    ToolTip = 'Specifies the value of the office_address field.', Comment = '%';
                }
                field(office_area; Rec.office_area)
                {
                    ToolTip = 'Specifies the value of the office_area field.', Comment = '%';
                }
                field(office_city; Rec.office_city)
                {
                    ToolTip = 'Specifies the value of the office_city field.', Comment = '%';
                }
                field(office_country; Rec.office_country)
                {
                    ToolTip = 'Specifies the value of the office_country field.', Comment = '%';
                }
                field(office_location; Rec.office_location)
                {
                    ToolTip = 'Specifies the value of the office_location field.', Comment = '%';
                }
                field(office_location_cost_center; Rec.office_location_cost_center)
                {
                    ToolTip = 'Specifies the value of the office_location_cost_center field.', Comment = '%';
                }
                field(office_mobile_access; Rec.office_mobile_access)
                {
                    ToolTip = 'Specifies the value of the office_mobile_access field.', Comment = '%';
                }
                field(office_mobile_country_code; Rec.office_mobile_country_code)
                {
                    ToolTip = 'Specifies the value of the office_mobile_country_code field.', Comment = '%';
                }
                field(office_mobile_no; Rec.office_mobile_no)
                {
                    ToolTip = 'Specifies the value of the office_mobile_no field.', Comment = '%';
                }
                field(office_region; Rec.office_region)
                {
                    ToolTip = 'Specifies the value of the office_region field.', Comment = '%';
                }
                field(office_state; Rec.office_state)
                {
                    ToolTip = 'Specifies the value of the office_state field.', Comment = '%';
                }
                field(pending_employees; Rec.pending_employees)
                {
                    ToolTip = 'Specifies the value of the pending_employees field.', Comment = '%';
                }
                field(performance_designation_department; Rec.performance_designation_department)
                {
                    ToolTip = 'Specifies the value of the performance_designation_department field.', Comment = '%';
                }
                field(performance_manager; Rec.performance_manager)
                {
                    ToolTip = 'Specifies the value of the performance_manager field.', Comment = '%';
                }
                field(permanent_address; Rec.permanent_address)
                {
                    ToolTip = 'Specifies the value of the permanent_address field.', Comment = '%';
                }
                field(permanent_city; Rec.permanent_city)
                {
                    ToolTip = 'Specifies the value of the permanent_city field.', Comment = '%';
                }
                field(permanent_country; Rec.permanent_country)
                {
                    ToolTip = 'Specifies the value of the permanent_country field.', Comment = '%';
                }
                field(permanent_pin_code; Rec.permanent_pin_code)
                {
                    ToolTip = 'Specifies the value of the permanent_pin_code field.', Comment = '%';
                }
                field(permanent_state; Rec.permanent_state)
                {
                    ToolTip = 'Specifies the value of the permanent_state field.', Comment = '%';
                }
                field(personal; Rec.personal)
                {
                    ToolTip = 'Specifies the value of the personal field.', Comment = '%';
                }
                field(personal_email_id; Rec.personal_email_id)
                {
                    ToolTip = 'Specifies the value of the personal_email_id field.', Comment = '%';
                }
                field(personal_email_id_access; Rec.personal_email_id_access)
                {
                    ToolTip = 'Specifies the value of the personal_email_id_access field.', Comment = '%';
                }
                field(personal_mobile_access; Rec.personal_mobile_access)
                {
                    ToolTip = 'Specifies the value of the personal_mobile_access field.', Comment = '%';
                }
                field(personal_mobile_no; Rec.personal_mobile_no)
                {
                    ToolTip = 'Specifies the value of the personal_mobile_no field.', Comment = '%';
                }
                field(pf_applicable_from; Rec.pf_applicable_from)
                {
                    ToolTip = 'Specifies the value of the pf_applicable_from field.', Comment = '%';
                }
                field(pf_contribution; Rec.pf_contribution)
                {
                    ToolTip = 'Specifies the value of the pf_contribution field.', Comment = '%';
                }
                field(pf_number; Rec.pf_number)
                {
                    ToolTip = 'Specifies the value of the pf_number field.', Comment = '%';
                }
                field(pf_registration_location; Rec.pf_registration_location)
                {
                    ToolTip = 'Specifies the value of the pf_registration_location field.', Comment = '%';
                }
                field(pf_restricted; Rec.pf_restricted)
                {
                    ToolTip = 'Specifies the value of the pf_restricted field.', Comment = '%';
                }
                field(pli; Rec.pli)
                {
                    ToolTip = 'Specifies the value of the pli field.', Comment = '%';
                }
                field(pli_frequency; Rec.pli_frequency)
                {
                    ToolTip = 'Specifies the value of the pli_frequency field.', Comment = '%';
                }
                field(pms_active_goal_plan; Rec.pms_active_goal_plan)
                {
                    ToolTip = 'Specifies the value of the pms_active_goal_plan field.', Comment = '%';
                }
                field(primary_mobile_country_code; Rec.primary_mobile_country_code)
                {
                    ToolTip = 'Specifies the value of the primary_mobile_country_code field.', Comment = '%';
                }
                field(primary_mobile_number; Rec.primary_mobile_number)
                {
                    ToolTip = 'Specifies the value of the primary_mobile_number field.', Comment = '%';
                }
                field(probation_period; Rec.probation_period)
                {
                    ToolTip = 'Specifies the value of the probation_period field.', Comment = '%';
                }
                field(pt_state; Rec.pt_state)
                {
                    ToolTip = 'Specifies the value of the pt_state field.', Comment = '%';
                }
                field(rehire_by; Rec.rehire_by)
                {
                    ToolTip = 'Specifies the value of the rehire_by field.', Comment = '%';
                }
                field(rehire_on; Rec.rehire_on)
                {
                    ToolTip = 'Specifies the value of the rehire_on field.', Comment = '%';
                }
                field(rehire_reason; Rec.rehire_reason)
                {
                    ToolTip = 'Specifies the value of the rehire_reason field.', Comment = '%';
                }
                field(restrict_company_pf; Rec.restrict_company_pf)
                {
                    ToolTip = 'Specifies the value of the restrict_company_pf field.', Comment = '%';
                }
                field(role_code; Rec.role_code)
                {
                    ToolTip = 'Specifies the value of the role_code field.', Comment = '%';
                }
                field(role_name; Rec.role_name)
                {
                    ToolTip = 'Specifies the value of the role_name field.', Comment = '%';
                }
                field(salary_structure; Rec.salary_structure)
                {
                    ToolTip = 'Specifies the value of the salary_structure field.', Comment = '%';
                }
                field(self_service; Rec.self_service)
                {
                    ToolTip = 'Specifies the value of the self_service field.', Comment = '%';
                }
                field(separation_status; Rec.separation_status)
                {
                    ToolTip = 'Specifies the value of the separation_status field.', Comment = '%';
                }
                field(shirt_size; Rec.shirt_size)
                {
                    ToolTip = 'Specifies the value of the shirt_size field.', Comment = '%';
                }

                field(termination_comment; Rec.termination_comment)
                {
                    ToolTip = 'Specifies the value of the termination_comment field.', Comment = '%';
                }
                field(total_ctc; Rec.total_ctc)
                {
                    ToolTip = 'Specifies the value of the total_ctc field.', Comment = '%';
                }
                field(total_ctc_in_base_currency; Rec.total_ctc_in_base_currency)
                {
                    ToolTip = 'Specifies the value of the total_ctc_in_base_currency field.', Comment = '%';
                }
                field(total_experience; Rec.total_experience)
                {
                    ToolTip = 'Specifies the value of the total_experience field.', Comment = '%';
                }
                field(uan_number; Rec.uan_number)
                {
                    ToolTip = 'Specifies the value of the uan_number field.', Comment = '%';
                }
                field(user_unique_id; Rec.user_unique_id)
                {
                    ToolTip = 'Specifies the value of the user_unique_id field.', Comment = '%';
                }
                field(variable_pay; Rec.variable_pay)
                {
                    ToolTip = 'Specifies the value of the variable_pay field.', Comment = '%';
                }
                field(variable_pay_in_base_currency; Rec.variable_pay_in_base_currency)
                {
                    ToolTip = 'Specifies the value of the variable_pay_in_base_currency field.', Comment = '%';
                }
                field(variable_pay_with_name; Rec.variable_pay_with_name)
                {
                    ToolTip = 'Specifies the value of the variable_pay_with_name field.', Comment = '%';
                }
                field(variable_pay_with_name_in_base_currency; Rec.variable_pay_with_name_in_base_currency)
                {
                    ToolTip = 'Specifies the value of the variable_pay_with_name_in_base_currency field.', Comment = '%';
                }
                field(work_area_code; Rec.work_area_code)
                {
                    ToolTip = 'Specifies the value of the work_area_code field.', Comment = '%';
                }
                field(work_from_home_applicability; Rec.work_from_home_applicability)
                {
                    ToolTip = 'Specifies the value of the work_from_home_applicability field.', Comment = '%';
                }
                field(work_from_home_ops; Rec.work_from_home_ops)
                {
                    ToolTip = 'Specifies the value of the work_from_home_ops field.', Comment = '%';
                }
                field(Error; Rec.Error) { }
                field("Error Message Dim"; Rec."Error Message Dim") { }
                field("Error Message Emp"; Rec."Error Message Emp") { }
                field("Error Message Darwin"; Rec."Error Message Darwin") { }
                field("Emp Created"; Rec."Emp Created")
                {
                    ApplicationArea = all;
                }
                field("Emp No."; Rec."Emp No.")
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
                    Integration.ProcessDarwinEmp();
                    Integration.ProcessDarwinEmp1();
                    Integration.ProcessDarwinEmp2();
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
                    Stg_Vil_EmployeeDetails: Record Stg_Vil_EmployeeDetails;
                begin
                    CurrPage.SetSelectionFilter(Stg_Vil_EmployeeDetails);
                    if Stg_Vil_EmployeeDetails.FindSet() then begin
                        repeat
                            if Stg_Vil_EmployeeDetails."Emp Created" then
                                Error('Reprocessing is not possible once the Employee has been Created.');
                            if not Stg_Vil_EmployeeDetails.Error then
                                Error('Please process the entries first.');
                            Stg_Vil_EmployeeDetails.Error := false;
                            Stg_Vil_EmployeeDetails."Error Message Dim" := '';
                            Stg_Vil_EmployeeDetails."Error Message Emp" := '';
                            Stg_Vil_EmployeeDetails."Error Message Darwin" := '';
                            Stg_Vil_EmployeeDetails.Modify();
                        until Stg_Vil_EmployeeDetails.Next() = 0;
                        Integration.ProcessDarwinEmp();
                        Integration.ProcessDarwinEmp1();
                        Integration.ProcessDarwinEmp2();
                    end;
                    CurrPage.Update();
                end;
            }
            action("GET EMPLOYEE DETAILS")
            {
                trigger OnAction()
                begin
                    
                end;
            }
        }
    }
}

