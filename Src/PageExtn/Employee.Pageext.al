pageextension 50190 "Employee Pageext" extends "Employee Card"
{
    layout
    {
        addafter("Last Name")
        {
            field("User Name"; Rec."User Name")
            {
                ApplicationArea = all;
            }
        }
        addafter(General)
        {
            group("Employee Details")
            {
                field(aadhaarNumber; Rec."Aadhaar_Number")
                {
                    Caption = 'Aadhaar Number';
                    ApplicationArea = all;
                }
                field(abscondingFromDate; Rec.absconding_from_date)
                {
                    Caption = 'Absconding From Date';
                    ApplicationArea = all;
                }
                field(accommodationType; Rec."Accommodation_Type")
                {
                    Caption = 'Accommodation Type';
                    ApplicationArea = all;
                }
                field(active; Rec.Active)
                {
                    Caption = 'Active';
                    ApplicationArea = all;
                }
                field(actualDOB; Rec."Actual_DOB")
                {
                    Caption = 'Actual DOB';
                    ApplicationArea = all;
                }
                field(adminDeactivateReason; Rec."Admin_Deactivate_Reason")
                {
                    Caption = 'Admin Deactivate Reason';
                    ApplicationArea = all;
                }
                field(adminDeactivationType; Rec."Admin_Deactivation_Type")
                {
                    Caption = 'Admin Deactivation Type';
                    ApplicationArea = all;
                }
                field(anniversaryDate; Rec."Anniversary_Date")
                {
                    Caption = 'Anniversary Date';
                    ApplicationArea = all;
                }
                field(attendancePolicy; Rec."Attendance_Policy")
                {
                    Caption = 'Attendance Policy';
                    ApplicationArea = all;
                }
                field(averageKRARating; Rec.avg_kra_rating)
                {
                    Caption = 'Average KRA Rating';
                    ApplicationArea = all;
                }
                field(band; Rec.Band)
                {
                    Caption = 'Band';
                    ApplicationArea = all;
                }
                field(bankAccount; Rec."Bank Account No.")
                {
                    Caption = 'Bank Account';
                    ApplicationArea = all;
                }
                field(bankBranch; Rec."Bank Branch No.")
                {
                    Caption = 'Bank Branch';
                    ApplicationArea = all;
                }
                field(bankIFSC; Rec."Bank_IFSC")
                {
                    Caption = 'Bank IFSC';
                    ApplicationArea = all;
                }
                field(bankName; Rec."Bank_Name")
                {
                    Caption = 'Bank Name';
                    ApplicationArea = all;
                }
                field(bankPAN; Rec."Bank_PAN")
                {
                    Caption = 'Bank PAN';
                    ApplicationArea = all;
                }
                field(baseOfficeLocation; Rec."Base_Office_Location")
                {
                    Caption = 'Base Office Location';
                    ApplicationArea = all;
                }
                field(blackberryPIN; Rec."Blackberry_PIN")
                {
                    Caption = 'Blackberry PIN';
                    ApplicationArea = all;
                }
                field(bloodGroup; Rec."Blood_Group")
                {
                    Caption = 'Blood Group';
                    ApplicationArea = all;
                }
                field(businessUnit; Rec."Business_Unit")
                {
                    Caption = 'Business Unit';
                    ApplicationArea = all;
                }
                field(businessUnitCostCenter; Rec.business_unit_cost_center)
                {
                    Caption = 'Business Unit Cost Center';
                    ApplicationArea = all;
                }
                field(ctc; Rec.CTC)
                {
                    Caption = 'CTC';
                    ApplicationArea = all;
                }
                field(ctcInBaseCurrency; Rec.ctc_in_base_currency)
                {
                    Caption = 'CTC in Base Currency';
                }
                field(candidateID; Rec."Candidate_ID")
                {
                    Caption = 'Candidate ID';
                    ApplicationArea = all;
                }
                field(centerType; Rec."Center_Type")
                {
                    Caption = 'Center Type';
                    ApplicationArea = all;
                }
                field(checkInAccess; Rec.checkin_access)
                {
                    Caption = 'Check-in Access';
                    ApplicationArea = all;
                }
                field(cityType; Rec."City_Type")
                {
                    Caption = 'City Type';
                    ApplicationArea = all;
                }
                field(companyEmailID; Rec.company_email_id)
                {
                    Caption = 'Company Email ID';
                    ApplicationArea = all;
                }
                field(concernRaisedByEmployee; Rec.concern_raised_by_employee)
                {
                    Caption = 'Concern Raised by Employee';
                    ApplicationArea = all;
                }
                field(costCenter; Rec."Cost_Center")
                {
                    Caption = 'Cost Center';
                    ApplicationArea = all;
                }
                field(costCenterID; Rec."Cost_Center_ID")
                {
                    Caption = 'Cost Center ID';
                    ApplicationArea = all;
                }
                field(costCenterName; Rec."Cost_Center_Name")
                {
                    Caption = 'Cost Center Name';
                    ApplicationArea = all;
                }
                // field(currentAddress; Rec.curr)
                // {
                //     Caption = 'Current Address';
                // }
                field(currentCity; Rec."Current_City")
                {
                    Caption = 'Current City';
                    ApplicationArea = all;
                }
                field(currentCountry; Rec."Current_Country")
                {
                    Caption = 'Current Country';
                    ApplicationArea = all;
                }
                // field(currentPINCode; Rec."Current_PIN_Code")
                // {
                //     Caption = 'Current PIN Code';
                // }
                field(currentState; Rec."Current_State")
                {
                    Caption = 'Current State';
                    ApplicationArea = all;
                }
                field(dateOfActivation; Rec."Date_of_Activation")
                {
                    Caption = 'Date of Activation';
                    ApplicationArea = all;
                }
                field(dateOfBirth; Rec."Date_of_Birth")
                {
                    Caption = 'Date of Birth';
                    ApplicationArea = all;
                }
                field(dateOfBirthAccess; Rec."Date_of_Birth_Access")
                {
                    Caption = 'Date of Birth Access';
                    ApplicationArea = all;
                }
                field(dateOfExit; Rec."Date_of_Exit")
                {
                    Caption = 'Date of Exit';
                    ApplicationArea = all;
                }
                field(dateOfJoining; Rec."Date of Joining")
                {
                    Caption = 'Date of Joining';
                    ApplicationArea = all;
                }
                field(dateOfResignation; Rec."Date_of_Resignation")
                {
                    Caption = 'Date of Resignation';
                    ApplicationArea = all;
                }
                field(department; Rec.Department)
                {
                    Caption = 'Department';
                    ApplicationArea = all;
                }
                field(departmentCode; Rec."Department_Code")
                {
                    Caption = 'Department Code';
                    ApplicationArea = all;
                }
                field(departmentCostCenter; Rec."Department_Cost_Center")
                {
                    Caption = 'Department Cost Center';
                    ApplicationArea = all;
                }
                field(departmentName; Rec."Department_Name")
                {
                    Caption = 'Department Name';
                    ApplicationArea = all;
                }
                field(departmentsHierarchy; Rec."Departments_Hierarchy")
                {
                    Caption = 'Departments Hierarchy';
                    ApplicationArea = all;
                }
                // field(departmentsHierarchyWithCodes; Rec."Departments Hierarchy with Codes")
                // {
                //     Caption = 'Departments Hierarchy with Codes';
                // }
                field(dependents; Rec.Dependents)
                {
                    Caption = 'Dependents';
                    ApplicationArea = all;
                }
                field(designation; Rec.Designation)
                {
                    Caption = 'Designation';
                    ApplicationArea = all;
                }
                field(designationAlias; Rec."Designation_Alias")
                {
                    Caption = 'Designation Alias';
                    ApplicationArea = all;
                }
                field(designationEffectiveFrom; Rec."Designation_Effective_From")
                {
                    Caption = 'Designation Effective From';
                    ApplicationArea = all;
                }
                field(directManager; Rec."Direct_Manager")
                {
                    Caption = 'Direct Manager';
                    ApplicationArea = all;
                }
                field(directManagerEmail; Rec."Direct_Manager_Email")
                {
                    Caption = 'Direct Manager Email';
                    ApplicationArea = all;
                }
                field(directManagerEmployeeID; Rec."Direct_Manager_Employee_ID")
                {
                    Caption = 'Direct Manager Employee ID';
                    ApplicationArea = all;
                }
                field(directManagerName; Rec."Direct_Manager_Name")
                {
                    Caption = 'Direct Manager Name';
                    ApplicationArea = all;
                }
                field(directManagerPositionID; Rec."Direct_Manager_Position_ID")
                {
                    Caption = 'Direct Manager Position ID';
                    ApplicationArea = all;
                }
                field(directReporteesEmployeeID; Rec."Direct_Reportees_Employee_ID")
                {
                    Caption = 'Direct Reportees Employee ID';
                    ApplicationArea = all;
                }
                field(division; Rec.Division)
                {
                    Caption = 'Division';
                    ApplicationArea = all;
                }
                field(doNotHire; Rec."Do_Not_Hire")
                {
                    Caption = 'Do Not Hire';
                    ApplicationArea = all;
                }
                field(doNotHireComment; Rec."Do_Not_Hire_Comment")
                {
                    Caption = 'Do Not Hire Comment';
                    ApplicationArea = all;
                }
                field(dottedLineManager; Rec."Dotted_Line_Manager")
                {
                    Caption = 'Dotted Line Manager';
                    ApplicationArea = all;
                }
                field(dottedLineManagerEmail; Rec.dotted_line_manager_email)
                {
                    Caption = 'Dotted Line Manager Email';
                    ApplicationArea = all;
                }
                //field(dottedLineManagerEmployeeID; Rec."Dotted Line Manager Employee ID")
                //{
                //    Caption = 'Dotted Line Manager Employee ID';
                //}
                field(dottedLineManagerName; Rec.dotted_line_manager_name)
                {
                    Caption = 'Dotted Line Manager Name';
                    ApplicationArea = all;
                }
                field(epsApplicability; Rec."EPS_Applicability")
                {
                    Caption = 'EPS Applicability';
                    ApplicationArea = all;
                }
                field(esicApplicable; Rec."ESIC_Applicable")
                {
                    Caption = 'ESIC Applicable';
                    ApplicationArea = all;
                }
                field(esicApplicableFrom; Rec."ESIC_Applicable_From")
                {
                    Caption = 'ESIC Applicable From';
                    ApplicationArea = all;
                }
                field(esicNumber; Rec."ESIC_Number")
                {
                    Caption = 'ESIC Number';
                    ApplicationArea = all;
                }
                field(esicRegistrationCode; Rec."ESIC_Registration_Code")
                {
                    Caption = 'ESIC Registration Code';
                    ApplicationArea = all;
                }
                field(educationDetails; Rec."Education_Details")
                {
                    Caption = 'Education Details';
                    ApplicationArea = all;
                }
                field(emergencyAddress; Rec."Emergency_Address")
                {
                    Caption = 'Emergency Address';
                    ApplicationArea = all;
                }
                field(emergencyContactCountryCode; Rec."Emergency_Contact_Country_Code")
                {
                    Caption = 'Emergency Contact Country Code';
                    ApplicationArea = all;
                }
                field(emergencyContactNumber; Rec."Emergency_Contact_Number")
                {
                    Caption = 'Emergency Contact Number';
                    ApplicationArea = all;
                }
                field(emergencyContactPerson; Rec."Emergency_Contact_Person")
                {
                    Caption = 'Emergency Contact Person';
                    ApplicationArea = all;
                }
                field(emergencyContactRelation; Rec."Emergency_Contact_Relation")
                {
                    Caption = 'Emergency Contact Relation';
                    ApplicationArea = all;
                }

                field(entryOn; Rec.Entryon)
                {
                    Caption = 'Entry On';
                    ApplicationArea = all;
                }
                field(existingMemberOfEPS; Rec.existing_member_of_eps)
                {
                    Caption = 'Existing Member of EPS';
                    ApplicationArea = all;
                }
                field(exitAnalystHR; Rec.exit_analyst_hr)
                {
                    Caption = 'Exit Analyst HR';
                    ApplicationArea = all;
                }
                field(facebookID; Rec.facebook_id)
                {
                    Caption = 'Facebook ID';
                    ApplicationArea = all;
                }
                field(fatherSName; Rec.fathers_name)
                {
                    Caption = 'Father''s Name';
                    ApplicationArea = all;
                }
                field(fax; Rec.Fax)
                {
                    Caption = 'Fax';
                    ApplicationArea = all;
                }

                field(functionalArea; Rec."Functional_Area")
                {
                    Caption = 'Functional Area';
                    ApplicationArea = all;
                }
                field(functionalAreaCode; Rec.functional_area_code)
                {
                    Caption = 'Functional Area Code';
                    ApplicationArea = all;
                }
                field(functionalAreaCostCenter; Rec.functional_area_cost_center)
                {
                    Caption = 'Functional Area Cost Center';
                    ApplicationArea = all;
                }
                field(functionalHead; Rec."Functional_Head")
                {
                    Caption = 'Functional Head';
                    ApplicationArea = all;
                }
                field(grade; Rec.Grade)
                {
                    Caption = 'Grade';
                    ApplicationArea = all;
                }
                field(gratuityNumber; Rec."Gratuity_Number")
                {
                    Caption = 'Gratuity Number';
                    ApplicationArea = all;
                }
                field(grossSalary; Rec.gross_sal)
                {
                    Caption = 'Gross Salary';
                    ApplicationArea = all;
                }
                field(groupCompany; Rec."Group_Company")
                {
                    Caption = 'Group Company';
                    ApplicationArea = all;
                }
                field(groupCompanyCode; Rec."Group_Company_Code")
                {
                    Caption = 'Group Company Code';
                    ApplicationArea = all;
                }
                field(groupDateOfJoining; Rec.group_date_of_joining)
                {
                    Caption = 'Group Date of Joining';
                    ApplicationArea = all;
                }
                field(groupHRHead; Rec."Group_HR_Head")
                {
                    Caption = 'Group HR Head';
                    ApplicationArea = all;
                }
                field(hod; Rec.HOD)
                {
                    Caption = 'HOD';
                    ApplicationArea = all;
                }
                field(hodEmailID; Rec."HOD_Email_ID")
                {
                    Caption = 'HOD Email ID';
                    ApplicationArea = all;
                }
                field(hodEmployeeID; Rec."HOD_Employee_ID")
                {
                    Caption = 'HOD Employee ID';
                    ApplicationArea = all;
                }
                field(hodZHFH; Rec.hod_zh_fh)
                {
                    Caption = 'HOD/ZH/FH';
                    ApplicationArea = all;
                }
                field(hrbpEmailID; Rec.hrbp_email_id)
                {
                    Caption = 'HRBP Email ID';
                    ApplicationArea = all;
                }
                field(hrbpEmployeeID; Rec.hrbp_employee_id)
                {
                    Caption = 'HRBP Employee ID';
                    ApplicationArea = all;
                }
                field(hrbpName; Rec."HRBP_Name")
                {
                    Caption = 'HRBP Name';
                    ApplicationArea = all;
                }
                field(home; Rec.Home)
                {
                    Caption = 'Home';
                    ApplicationArea = all;
                }
                field(isAadhaarDocumentUploaded; Rec.is_aadhaar_document_uploaded)
                {
                    Caption = 'Is Aadhaar Document Uploaded';
                    ApplicationArea = all;
                }
                field(isAbsconding; Rec."Is_Absconding")
                {
                    Caption = 'Is Absconding';
                    ApplicationArea = all;
                }
                field(isAttachmentsUploaded; Rec.is_attachments_uploaded)
                {
                    Caption = 'Is Attachments Uploaded';
                    ApplicationArea = all;
                }
                field(isDocumentForOfferUploaded; Rec.is_document_for_offer_uploaded)
                {
                    Caption = 'Is Document for Offer Uploaded';
                    ApplicationArea = all;
                }
                field(isDocumentsForOfferUploaded; Rec.is_documents_for_offer_uploaded)
                {
                    Caption = 'Is Documents for Offer Uploaded';
                    ApplicationArea = all;
                }
                field(isDrivingLicenceDocumentUploaded; Rec.is_driving_licence_document_uploaded)
                {
                    Caption = 'Is Driving Licence Document Uploaded';
                    ApplicationArea = all;
                }
                field(isElectionIDCardDocumentUploaded; Rec.is_election_id_card_document_uploaded)
                {
                    Caption = 'Is Election ID Card Document Uploaded';
                    ApplicationArea = all;
                }
                field(isPANCardDocumentUploaded; Rec.is_pan_card_document_uploaded)
                {
                    Caption = 'Is PAN Card Document Uploaded';
                    ApplicationArea = all;
                }
                field(isPassbookOfBankOrPostOfficeDocumentUploaded; Rec.is_passbook_of_bank_or_post_office_document_uploaded)
                {
                    Caption = 'Is Passbook of Bank or Post Office Document Uploaded';
                    ApplicationArea = all;
                }
                field(isPassportDocumentUploaded; Rec.is_passport_document_uploaded)
                {
                    Caption = 'Is Passport Document Uploaded';
                    ApplicationArea = all;
                }
                field(isProfilePictureDocumentUploaded; Rec.is_profile_picture_document_uploaded)
                {
                    Caption = 'Is Profile Picture Document Uploaded';
                    ApplicationArea = all;
                }
                field(isOnNoticePeriod; Rec.is_on_notice_period)
                {
                    Caption = 'Is on Notice Period';
                    ApplicationArea = all;
                }
                field(jobLevel; Rec."Job_Level")
                {
                    Caption = 'Job Level';
                    ApplicationArea = all;
                }
                field(jobLevelCode; Rec.job_level_code)
                {
                    Caption = 'Job Level Code';
                    ApplicationArea = all;
                }
                field(letterOfConcern; Rec."Letter_of_Concern")
                {
                    Caption = 'Letter of Concern';
                    ApplicationArea = all;
                }
                field(letterOfConcernDetail; Rec.letter_of_concern_detail)
                {
                    Caption = 'Letter of Concern Detail';
                    ApplicationArea = all;
                }
                field(linkedInID; Rec."LinkedIn_ID")
                {
                    Caption = 'LinkedIn ID';
                    ApplicationArea = all;
                }
                field(locationType; Rec."Location_Type")
                {
                    Caption = 'Location Type';
                    ApplicationArea = all;
                }
                field(mdChairmanDirectorGroupOps; Rec.md_chairman_director_group_ops)
                {
                    Caption = 'MD/Chairman/Director/Group Ops';
                    ApplicationArea = all;
                }
                field(marriageAnniversaryAccess; Rec.marriage_anniversary_access)
                {
                    Caption = 'Marriage Anniversary Access';
                    ApplicationArea = all;
                }
                field(mobileAccess; Rec."Mobile_Access")
                {
                    Caption = 'Mobile Access';
                    ApplicationArea = all;
                }
                field(nameAsPerAadhaar; Rec.name_as_per_aadhar)
                {
                    Caption = 'Name as per Aadhaar';
                    ApplicationArea = all;
                }
                field(nameAsPerESIC; Rec.name_as_per_esic)
                {
                    Caption = 'Name as per ESIC';
                    ApplicationArea = all;
                }
                field(noOfAbsent; Rec.no_of_absent)
                {
                    Caption = 'No. of Absent';
                    ApplicationArea = all;
                }
                field(noOfHighNegligence; Rec.no_of_high_negligence)
                {
                    Caption = 'No. of High Negligence';
                    ApplicationArea = all;
                }
                field(noOfIncidents; Rec.no_of_incidents)
                {
                    Caption = 'No. of Incidents';
                    ApplicationArea = all;
                }
                field(noOfLowNegligence; Rec.no_of_low_negligence)
                {
                    Caption = 'No. of Low Negligence';
                    ApplicationArea = all;
                }
                field(noOfShabashCards; Rec.no_of_shabash_cards)
                {
                    Caption = 'No. of Shabash Cards';
                    ApplicationArea = all;
                }
                field(noOfTickets; Rec.no_of_tickets)
                {
                    Caption = 'No. of Tickets';
                    ApplicationArea = all;
                }
                field(noticePeriodAssigned; Rec."Notice_Period_Assigned")
                {
                    Caption = 'Notice Period Assigned';
                    ApplicationArea = all;
                }
                field(noticePeriodStartDate; Rec.notice_period_start_date)
                {
                    Caption = 'Notice Period Start Date';
                    ApplicationArea = all;
                }
                // field(office; Rec.Office)
                // {
                //     Caption = 'Office';
                // }
                field(officeAddress; Rec."Office_Address")
                {
                    Caption = 'Office Address';
                    ApplicationArea = all;
                }
                field(officeArea; Rec."Office_Area")
                {
                    Caption = 'Office Area';
                    ApplicationArea = all;
                }
                field(officeCity; Rec."Office_City")
                {
                    Caption = 'Office City';
                    ApplicationArea = all;
                }
                field(officeCountry; Rec."Office_Country")
                {
                    Caption = 'Office Country';
                    ApplicationArea = all;
                }
                field(officeLocation; Rec."Office_Location")
                {
                    Caption = 'Office Location';
                    ApplicationArea = all;
                }
                field(officeLocationCostCenter; Rec.office_location_cost_center)
                {
                    Caption = 'Office Location Cost Center';
                    ApplicationArea = all;
                }
                field(officeMobileAccess; Rec."Office_Mobile_Access")
                {
                    Caption = 'Office Mobile Access';
                    ApplicationArea = all;
                }
                field(officeMobileCountryCode; Rec.office_mobile_country_code)
                {
                    Caption = 'Office Mobile Country Code';
                    ApplicationArea = all;
                }
                field(officeMobileNo; Rec."Office_Mobile_No")
                {
                    Caption = 'Office Mobile No';
                    ApplicationArea = all;
                }
                field(officeRegion; Rec."Office_Region")
                {
                    Caption = 'Office Region';
                    ApplicationArea = all;
                }
                field(officeState; Rec."Office_State")
                {
                    Caption = 'Office State';
                    ApplicationArea = all;
                }
                field(pfApplicableFrom; Rec."PF_Applicable_From")
                {
                    Caption = 'PF Applicable From';
                    ApplicationArea = all;
                }
                field(pfContribution; Rec."PF_Contribution")
                {
                    Caption = 'PF Contribution';
                    ApplicationArea = all;
                }
                field(pfNumber; Rec."PF_Number")
                {
                    Caption = 'PF Number';
                    ApplicationArea = all;
                }
                field(pfRegistrationLocation; Rec."PF_Registration_Location")
                {
                    Caption = 'PF Registration Location';
                    ApplicationArea = all;
                }
                field(pfRestricted; Rec."PF_Restricted")
                {
                    Caption = 'PF Restricted';
                    ApplicationArea = all;
                }
                field(pli; Rec.PLI)
                {
                    Caption = 'PLI';
                    ApplicationArea = all;
                }
                field(pliFrequency; Rec."PLI_Frequency")
                {
                    Caption = 'PLI Frequency';
                    ApplicationArea = all;
                }
                field(pmsActiveGoalPlan; Rec.pms_active_goal_plan)
                {
                    Caption = 'PMS Active Goal Plan';
                    ApplicationArea = all;
                }
                field(ptState; Rec."PT_State")
                {
                    Caption = 'PT State';
                    ApplicationArea = all;
                }
                field(pendingEmployees; Rec."Pending_Employees")
                {
                    Caption = 'Pending Employees';
                    ApplicationArea = all;
                }
                field(performanceManager; Rec."Performance_Manager")
                {
                    Caption = 'Performance Manager';
                    ApplicationArea = all;
                }
                field(permanentAddress; Rec."Permanent_Address")
                {
                    Caption = 'Permanent Address';
                    ApplicationArea = all;
                }
                field(permanentCity; Rec.permanent_city)
                {
                    Caption = 'Permanent City';
                    ApplicationArea = all;
                }
                field(permanentCountry; Rec.permanent_country)
                {
                    Caption = 'Permanent Country';
                    ApplicationArea = all;
                }
                field(permanentPINCode; Rec.permanent_pin_code)
                {
                    Caption = 'Permanent PIN Code';
                    ApplicationArea = all;
                }
                field(permanentState; Rec.permanent_state)
                {
                    Caption = 'Permanent State';
                    ApplicationArea = all;
                }
                field(personal1; Rec.Personal)
                {
                    Caption = 'Personal';
                    ApplicationArea = all;
                }
                field(personalEmailID; Rec.personal_email_id)
                {
                    Caption = 'Personal Email ID';
                    ApplicationArea = all;
                }
                field(personalEmailIDAccess; Rec.personal_email_id_access)
                {
                    Caption = 'Personal Email ID Access';
                    ApplicationArea = all;
                }
                field(personalMobileAccess; Rec.personal_mobile_access)
                {
                    Caption = 'Personal Mobile Access';
                    ApplicationArea = all;
                }
                field(personalMobileNo; Rec.personal_mobile_no)
                {
                    Caption = 'Personal Mobile No';
                    ApplicationArea = all;
                }
                field(primaryMobileCountryCode; Rec.primary_mobile_country_code)
                {
                    Caption = 'Primary Mobile Country Code';
                    ApplicationArea = all;
                }
                field(primaryMobileNumber; Rec.primary_mobile_number)
                {
                    Caption = 'Primary Mobile Number';
                    ApplicationArea = all;
                }
                field(probationPeriod; Rec.probation_period)
                {
                    Caption = 'Probation Period';
                    ApplicationArea = all;
                }
                field(rehireBy; Rec.rehire_by)
                {
                    Caption = 'Rehire By';
                    ApplicationArea = all;
                }
                field(rehireOn; Rec.rehire_on)
                {
                    Caption = 'Rehire On';
                    ApplicationArea = all;
                }
                field(rehireReason; Rec.rehire_reason)
                {
                    Caption = 'Rehire Reason';
                    ApplicationArea = all;
                }
                field(restrictCompanyPF; Rec.restrict_company_pf)
                {
                    Caption = 'Restrict Company PF';
                    ApplicationArea = all;
                }
                field(roleCode; Rec.role_code)
                {
                    Caption = 'Role Code';
                    ApplicationArea = all;
                }
                field(roleName; Rec.role_name)
                {
                    Caption = 'Role Name';
                    ApplicationArea = all;
                }
                field(salaryStructure; Rec.salary_structure)
                {
                    Caption = 'Salary Structure';
                    ApplicationArea = all;
                }
                field(selfService; Rec.self_service)
                {
                    Caption = 'Self Service';
                    ApplicationArea = all;
                }
                field(separationStatus; Rec.separation_status)
                {
                    Caption = 'Separation Status';
                    ApplicationArea = all;
                }
                field(shirtSize; Rec.shirt_size)
                {
                    Caption = 'Shirt Size';
                    ApplicationArea = all;
                }


                field(terminationComment; Rec.termination_comment)
                {
                    Caption = 'Termination Comment';
                    ApplicationArea = all;
                }
                field(totalCTC; Rec.total_ctc)
                {
                    Caption = 'Total CTC';
                    ApplicationArea = all;
                }
                field(totalCTCInBaseCurrency; Rec.total_ctc_in_base_currency)
                {
                    Caption = 'Total CTC in Base Currency';
                    ApplicationArea = all;
                }
                field(totalExperience; Rec.total_experience)
                {
                    Caption = 'Total Experience';
                    ApplicationArea = all;
                }
                field(uanNumber; Rec.uan_number)
                {
                    Caption = 'UAN Number';
                    ApplicationArea = all;
                }
                field(updateOn; Rec.Updateon)
                {
                    Caption = 'Update On';
                    ApplicationArea = all;
                }
                field(userUniqueID; Rec.user_unique_id)
                {
                    Caption = 'User Unique ID';
                    ApplicationArea = all;
                }
                field(variablePay; Rec.variable_pay)
                {
                    Caption = 'Variable Pay';
                    ApplicationArea = all;
                }
                field(variablePayInBaseCurrency; Rec.variable_pay_in_base_currency)
                {
                    Caption = 'Variable Pay in Base Currency';
                    ApplicationArea = all;
                }
                field(variablePayWithName; Rec.variable_pay_with_name)
                {
                    Caption = 'Variable Pay with Name';
                    ApplicationArea = all;
                }
                field(workAreaCode; Rec.work_area_code)
                {
                    Caption = 'Work Area Code';
                    ApplicationArea = all;
                }
                field(workFromHomeApplicability; Rec.work_from_home_applicability)
                {
                    Caption = 'Work from Home Applicability';
                    ApplicationArea = all;
                }
                field(workFromHomeOps; Rec.work_from_home_ops)
                {
                    Caption = 'Work from Home Ops';
                    ApplicationArea = all;
                }

            }
        }
    }

    actions
    {
        // Add changes to page actions here
        addafter(ApplyTemplate)
        {
            action("Process Salary Data")

            {
                Caption = 'Process Salary Data';
                ApplicationArea = all;
                trigger OnAction()
                var
                    DarwinSalaryDataProcess: Codeunit "Darwin Salary Data Process";
                begin
                    DarwinSalaryDataProcess.SendDarwinSalaryRequestToAPI()

                end;
            }
        }
    }

    var
        myInt: Integer;
}