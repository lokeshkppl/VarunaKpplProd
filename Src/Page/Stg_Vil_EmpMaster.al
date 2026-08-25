page 50140 Stg_Vil_Emp_Master
{
    // APIGroup = 'Emp_Master';
    // APIPublisher = 'Bctech';
    // APIVersion = 'v1.0';
    ApplicationArea = All;
    Caption = 'Stg_Vil_Emp_Master';
    // DelayedInsert = true;
    // EntityName = 'Employee';
    // EntitySetName = 'Employees';
    // PageType = API;
    PageType=List;
    SourceTable = Stg_Vil_Employee_Master;
    UsageCategory = Lists;
    // ODataKeyFields = SystemId;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                // field(srNo; Rec."Sr. No.")
                // {
                //     Caption = 'Sr. No.';
                // }
                field(employeeID; Rec."Employee ID")
                {
                    Caption = 'Employee ID';
                }
                field(firstName; Rec."First Name")
                {
                    Caption = 'First Name';
                }
                field(fullName; Rec."Full Name")
                {
                    Caption = 'Full Name';
                }
                field("Emp Created";Rec."Emp Created"){}
                field("Error Message";Rec."Error Message"){}
                field(aadhaarNumber; Rec."Aadhaar Number")
                {
                    Caption = 'Aadhaar Number';
                }
                field(abscondingFromDate; Rec."Absconding From Date")
                {
                    Caption = 'Absconding From Date';
                }
                field(accommodationType; Rec."Accommodation Type")
                {
                    Caption = 'Accommodation Type';
                }
                field(active; Rec.Active)
                {
                    Caption = 'Active';
                }
                field(actualDOB; Rec."Actual DOB")
                {
                    Caption = 'Actual DOB';
                }
                field(adminDeactivateReason; Rec."Admin Deactivate Reason")
                {
                    Caption = 'Admin Deactivate Reason';
                }
                field(adminDeactivationType; Rec."Admin Deactivation Type")
                {
                    Caption = 'Admin Deactivation Type';
                }
                field(anniversaryDate; Rec."Anniversary Date")
                {
                    Caption = 'Anniversary Date';
                }
                field(attendancePolicy; Rec."Attendance Policy")
                {
                    Caption = 'Attendance Policy';
                }
                field(averageKRARating; Rec."Average KRA Rating")
                {
                    Caption = 'Average KRA Rating';
                }
                field(band; Rec.Band)
                {
                    Caption = 'Band';
                }
                field(bankAccount; Rec."Bank Account")
                {
                    Caption = 'Bank Account';
                }
                field(bankBranch; Rec."Bank Branch")
                {
                    Caption = 'Bank Branch';
                }
                field(bankIFSC; Rec."Bank IFSC")
                {
                    Caption = 'Bank IFSC';
                }
                field(bankName; Rec."Bank Name")
                {
                    Caption = 'Bank Name';
                }
                field(bankPAN; Rec."Bank PAN")
                {
                    Caption = 'Bank PAN';
                }
                field(baseOfficeLocation; Rec."Base Office Location")
                {
                    Caption = 'Base Office Location';
                }
                field(blackberryPIN; Rec."Blackberry PIN")
                {
                    Caption = 'Blackberry PIN';
                }
                field(bloodGroup; Rec."Blood Group")
                {
                    Caption = 'Blood Group';
                }
                field(businessUnit; Rec."Business Unit")
                {
                    Caption = 'Business Unit';
                }
                field(businessUnitCostCenter; Rec."Business Unit Cost Center")
                {
                    Caption = 'Business Unit Cost Center';
                }
                field(ctc; Rec.CTC)
                {
                    Caption = 'CTC';
                }
                field(ctcInBaseCurrency; Rec."CTC in Base Currency")
                {
                    Caption = 'CTC in Base Currency';
                }
                field(candidateID; Rec."Candidate ID")
                {
                    Caption = 'Candidate ID';
                }
                field(centerType; Rec."Center Type")
                {
                    Caption = 'Center Type';
                }
                field(checkInAccess; Rec."Check-in Access")
                {
                    Caption = 'Check-in Access';
                }
                field(cityType; Rec."City Type")
                {
                    Caption = 'City Type';
                }
                field(companyEmailID; Rec."Company Email ID")
                {
                    Caption = 'Company Email ID';
                }
                field(concernRaisedByEmployee; Rec."Concern Raised by Employee")
                {
                    Caption = 'Concern Raised by Employee';
                }
                field(costCenter; Rec."Cost Center")
                {
                    Caption = 'Cost Center';
                }
                field(costCenterID; Rec."Cost Center ID")
                {
                    Caption = 'Cost Center ID';
                }
                field(costCenterName; Rec."Cost Center Name")
                {
                    Caption = 'Cost Center Name';
                }
                field(currentAddress; Rec."Current Address")
                {
                    Caption = 'Current Address';
                }
                field(currentCity; Rec."Current City")
                {
                    Caption = 'Current City';
                }
                field(currentCountry; Rec."Current Country")
                {
                    Caption = 'Current Country';
                }
                field(currentPINCode; Rec."Current PIN Code")
                {
                    Caption = 'Current PIN Code';
                }
                field(currentState; Rec."Current State")
                {
                    Caption = 'Current State';
                }
                field(dateOfActivation; Rec."Date of Activation")
                {
                    Caption = 'Date of Activation';
                }
                field(dateOfBirth; Rec."Date of Birth")
                {
                    Caption = 'Date of Birth';
                }
                field(dateOfBirthAccess; Rec."Date of Birth Access")
                {
                    Caption = 'Date of Birth Access';
                }
                field(dateOfExit; Rec."Date of Exit")
                {
                    Caption = 'Date of Exit';
                }
                field(dateOfJoining; Rec."Date of Joining")
                {
                    Caption = 'Date of Joining';
                }
                field(dateOfResignation; Rec."Date of Resignation")
                {
                    Caption = 'Date of Resignation';
                }
                field(department; Rec.Department)
                {
                    Caption = 'Department';
                }
                field(departmentCode; Rec."Department Code")
                {
                    Caption = 'Department Code';
                }
                field(departmentCostCenter; Rec."Department Cost Center")
                {
                    Caption = 'Department Cost Center';
                }
                field(departmentName; Rec."Department Name")
                {
                    Caption = 'Department Name';
                }
                field(departmentsHierarchy; Rec."Departments Hierarchy")
                {
                    Caption = 'Departments Hierarchy';
                }
                // field(departmentsHierarchyWithCodes; Rec."Departments Hierarchy with Codes")
                // {
                //     Caption = 'Departments Hierarchy with Codes';
                // }
                field(dependents; Rec.Dependents)
                {
                    Caption = 'Dependents';
                }
                field(designation; Rec.Designation)
                {
                    Caption = 'Designation';
                }
                field(designationAlias; Rec."Designation Alias")
                {
                    Caption = 'Designation Alias';
                }
                field(designationEffectiveFrom; Rec."Designation Effective From")
                {
                    Caption = 'Designation Effective From';
                }
                field(directManager; Rec."Direct Manager")
                {
                    Caption = 'Direct Manager';
                }
                field(directManagerEmail; Rec."Direct Manager Email")
                {
                    Caption = 'Direct Manager Email';
                }
                field(directManagerEmployeeID; Rec."Direct Manager Employee ID")
                {
                    Caption = 'Direct Manager Employee ID';
                }
                field(directManagerName; Rec."Direct Manager Name")
                {
                    Caption = 'Direct Manager Name';
                }
                field(directManagerPositionID; Rec."Direct Manager Position ID")
                {
                    Caption = 'Direct Manager Position ID';
                }
                field(directReporteesEmployeeID; Rec."Direct Reportees Employee ID")
                {
                    Caption = 'Direct Reportees Employee ID';
                }
                field(division; Rec.Division)
                {
                    Caption = 'Division';
                }
                field(doNotHire; Rec."Do Not Hire")
                {
                    Caption = 'Do Not Hire';
                }
                field(doNotHireComment; Rec."Do Not Hire Comment")
                {
                    Caption = 'Do Not Hire Comment';
                }
                field(dottedLineManager; Rec."Dotted Line Manager")
                {
                    Caption = 'Dotted Line Manager';
                }
                field(dottedLineManagerEmail; Rec."Dotted Line Manager Email")
                {
                    Caption = 'Dotted Line Manager Email';
                }
                //field(dottedLineManagerEmployeeID; Rec."Dotted Line Manager Employee ID")
                //{
                //    Caption = 'Dotted Line Manager Employee ID';
                //}
                field(dottedLineManagerName; Rec."Dotted Line Manager Name")
                {
                    Caption = 'Dotted Line Manager Name';
                }
                field(epsApplicability; Rec."EPS Applicability")
                {
                    Caption = 'EPS Applicability';
                }
                field(esicApplicable; Rec."ESIC Applicable")
                {
                    Caption = 'ESIC Applicable';
                }
                field(esicApplicableFrom; Rec."ESIC Applicable From")
                {
                    Caption = 'ESIC Applicable From';
                }
                field(esicNumber; Rec."ESIC Number")
                {
                    Caption = 'ESIC Number';
                }
                field(esicRegistrationCode; Rec."ESIC Registration Code")
                {
                    Caption = 'ESIC Registration Code';
                }
                field(educationDetails; Rec."Education Details")
                {
                    Caption = 'Education Details';
                }
                field(emergencyAddress; Rec."Emergency Address")
                {
                    Caption = 'Emergency Address';
                }
                field(emergencyContactCountryCode; Rec."Emergency Contact Country Code")
                {
                    Caption = 'Emergency Contact Country Code';
                }
                field(emergencyContactNumber; Rec."Emergency Contact Number")
                {
                    Caption = 'Emergency Contact Number';
                }
                field(emergencyContactPerson; Rec."Emergency Contact Person")
                {
                    Caption = 'Emergency Contact Person';
                }
                field(emergencyContactRelation; Rec."Emergency Contact Relation")
                {
                    Caption = 'Emergency Contact Relation';
                }

                field(entryOn; Rec."Entry On")
                {
                    Caption = 'Entry On';
                }
                field(existingMemberOfEPS; Rec."Existing Member of EPS")
                {
                    Caption = 'Existing Member of EPS';
                }
                field(exitAnalystHR; Rec."Exit Analyst HR")
                {
                    Caption = 'Exit Analyst HR';
                }
                field(facebookID; Rec."Facebook ID")
                {
                    Caption = 'Facebook ID';
                }
                field(fatherSName; Rec."Father's Name")
                {
                    Caption = 'Father''s Name';
                }
                field(fax; Rec.Fax)
                {
                    Caption = 'Fax';
                }

                field(functionalArea; Rec."Functional Area")
                {
                    Caption = 'Functional Area';
                }
                field(functionalAreaCode; Rec."Functional Area Code")
                {
                    Caption = 'Functional Area Code';
                }
                field(functionalAreaCostCenter; Rec."Functional Area Cost Center")
                {
                    Caption = 'Functional Area Cost Center';
                }
                field(functionalHead; Rec."Functional Head")
                {
                    Caption = 'Functional Head';
                }
                field(gender; Rec.Gender)
                {
                    Caption = 'Gender';
                }
                field(grade; Rec.Grade)
                {
                    Caption = 'Grade';
                }
                field(gratuityNumber; Rec."Gratuity Number")
                {
                    Caption = 'Gratuity Number';
                }
                field(grossSalary; Rec."Gross Salary")
                {
                    Caption = 'Gross Salary';
                }
                field(groupCompany; Rec."Group Company")
                {
                    Caption = 'Group Company';
                }
                field(groupCompanyCode; Rec."Group Company Code")
                {
                    Caption = 'Group Company Code';
                }
                field(groupDateOfJoining; Rec."Group Date of Joining")
                {
                    Caption = 'Group Date of Joining';
                }
                field(groupHRHead; Rec."Group HR Head")
                {
                    Caption = 'Group HR Head';
                }
                field(hod; Rec.HOD)
                {
                    Caption = 'HOD';
                }
                field(hodEmailID; Rec."HOD Email ID")
                {
                    Caption = 'HOD Email ID';
                }
                field(hodEmployeeID; Rec."HOD Employee ID")
                {
                    Caption = 'HOD Employee ID';
                }
                field(hodZHFH; Rec."HOD/ZH/FH")
                {
                    Caption = 'HOD/ZH/FH';
                }
                field(hrbpEmailID; Rec."HRBP Email ID")
                {
                    Caption = 'HRBP Email ID';
                }
                field(hrbpEmployeeID; Rec."HRBP Employee ID")
                {
                    Caption = 'HRBP Employee ID';
                }
                field(hrbpName; Rec."HRBP Name")
                {
                    Caption = 'HRBP Name';
                }
                field(home; Rec.Home)
                {
                    Caption = 'Home';
                }
                field(isAadhaarDocumentUploaded; Rec."Is Aadhaar Document Uploaded")
                {
                    Caption = 'Is Aadhaar Document Uploaded';
                }
                field(isAbsconding; Rec."Is Absconding")
                {
                    Caption = 'Is Absconding';
                }
                field(isAttachmentsUploaded; Rec."Is Attachments Uploaded")
                {
                    Caption = 'Is Attachments Uploaded';
                }
                field(isDocumentForOfferUploaded; Rec."Is Document for Offer Uploaded")
                {
                    Caption = 'Is Document for Offer Uploaded';
                }
                field(isDocumentsForOfferUploaded; Rec."Is Documents for Offer Uploaded")
                {
                    Caption = 'Is Documents for Offer Uploaded';
                }
                field(isDrivingLicenceDocumentUploaded; Rec."Is Driving Licence Document Uploaded")
                {
                    Caption = 'Is Driving Licence Document Uploaded';
                }
                field(isElectionIDCardDocumentUploaded; Rec."Is Election ID Card Document Uploaded")
                {
                    Caption = 'Is Election ID Card Document Uploaded';
                }
                field(isPANCardDocumentUploaded; Rec."Is PAN Card Document Uploaded")
                {
                    Caption = 'Is PAN Card Document Uploaded';
                }
                field(isPassbookOfBankOrPostOfficeDocumentUploaded; Rec."Is Passbook of Bank or Post Office Document Uploaded")
                {
                    Caption = 'Is Passbook of Bank or Post Office Document Uploaded';
                }
                field(isPassportDocumentUploaded; Rec."Is Passport Document Uploaded")
                {
                    Caption = 'Is Passport Document Uploaded';
                }
                field(isProfilePictureDocumentUploaded; Rec."Is Profile Picture Document Uploaded")
                {
                    Caption = 'Is Profile Picture Document Uploaded';
                }
                field(isOnNoticePeriod; Rec."Is on Notice Period")
                {
                    Caption = 'Is on Notice Period';
                }
                field(jobLevel; Rec."Job Level")
                {
                    Caption = 'Job Level';
                }
                field(jobLevelCode; Rec."Job Level Code")
                {
                    Caption = 'Job Level Code';
                }
                field(lastName; Rec."Last Name")
                {
                    Caption = 'Last Name';
                }
                field(letterOfConcern; Rec."Letter of Concern")
                {
                    Caption = 'Letter of Concern';
                }
                field(letterOfConcernDetail; Rec."Letter of Concern Detail")
                {
                    Caption = 'Letter of Concern Detail';
                }
                field(linkedInID; Rec."LinkedIn ID")
                {
                    Caption = 'LinkedIn ID';
                }
                field(locationType; Rec."Location Type")
                {
                    Caption = 'Location Type';
                }
                field(mdChairmanDirectorGroupOps; Rec."MD/Chairman/Director/Group Ops")
                {
                    Caption = 'MD/Chairman/Director/Group Ops';
                }
                field(marriageAnniversaryAccess; Rec."Marriage Anniversary Access")
                {
                    Caption = 'Marriage Anniversary Access';
                }
                field(mobileAccess; Rec."Mobile Access")
                {
                    Caption = 'Mobile Access';
                }
                field(nameAsPerAadhaar; Rec."Name as per Aadhaar")
                {
                    Caption = 'Name as per Aadhaar';
                }
                field(nameAsPerESIC; Rec."Name as per ESIC")
                {
                    Caption = 'Name as per ESIC';
                }
                field(noOfAbsent; Rec."No. of Absent")
                {
                    Caption = 'No. of Absent';
                }
                field(noOfHighNegligence; Rec."No. of High Negligence")
                {
                    Caption = 'No. of High Negligence';
                }
                field(noOfIncidents; Rec."No. of Incidents")
                {
                    Caption = 'No. of Incidents';
                }
                field(noOfLowNegligence; Rec."No. of Low Negligence")
                {
                    Caption = 'No. of Low Negligence';
                }
                field(noOfShabashCards; Rec."No. of Shabash Cards")
                {
                    Caption = 'No. of Shabash Cards';
                }
                field(noOfTickets; Rec."No. of Tickets")
                {
                    Caption = 'No. of Tickets';
                }
                field(noticePeriodAssigned; Rec."Notice Period Assigned")
                {
                    Caption = 'Notice Period Assigned';
                }
                field(noticePeriodStartDate; Rec."Notice Period Start Date")
                {
                    Caption = 'Notice Period Start Date';
                }
                field(office; Rec.Office)
                {
                    Caption = 'Office';
                }
                field(officeAddress; Rec."Office Address")
                {
                    Caption = 'Office Address';
                }
                field(officeArea; Rec."Office Area")
                {
                    Caption = 'Office Area';
                }
                field(officeCity; Rec."Office City")
                {
                    Caption = 'Office City';
                }
                field(officeCountry; Rec."Office Country")
                {
                    Caption = 'Office Country';
                }
                field(officeLocation; Rec."Office Location")
                {
                    Caption = 'Office Location';
                }
                field(officeLocationCostCenter; Rec."Office Location Cost Center")
                {
                    Caption = 'Office Location Cost Center';
                }
                field(officeMobileAccess; Rec."Office Mobile Access")
                {
                    Caption = 'Office Mobile Access';
                }
                field(officeMobileCountryCode; Rec."Office Mobile Country Code")
                {
                    Caption = 'Office Mobile Country Code';
                }
                field(officeMobileNo; Rec."Office Mobile No")
                {
                    Caption = 'Office Mobile No';
                }
                field(officeRegion; Rec."Office Region")
                {
                    Caption = 'Office Region';
                }
                field(officeState; Rec."Office State")
                {
                    Caption = 'Office State';
                }
                field(pfApplicableFrom; Rec."PF Applicable From")
                {
                    Caption = 'PF Applicable From';
                }
                field(pfContribution; Rec."PF Contribution")
                {
                    Caption = 'PF Contribution';
                }
                field(pfNumber; Rec."PF Number")
                {
                    Caption = 'PF Number';
                }
                field(pfRegistrationLocation; Rec."PF Registration Location")
                {
                    Caption = 'PF Registration Location';
                }
                field(pfRestricted; Rec."PF Restricted")
                {
                    Caption = 'PF Restricted';
                }
                field(pli; Rec.PLI)
                {
                    Caption = 'PLI';
                }
                field(pliFrequency; Rec."PLI Frequency")
                {
                    Caption = 'PLI Frequency';
                }
                field(pmsActiveGoalPlan; Rec."PMS Active Goal Plan")
                {
                    Caption = 'PMS Active Goal Plan';
                }
                field(ptState; Rec."PT State")
                {
                    Caption = 'PT State';
                }
                field(pendingEmployees; Rec."Pending Employees")
                {
                    Caption = 'Pending Employees';
                }
                //   field(performanceDesignationDepartment; Rec."Performance Designation Department")
                // {
                //     Caption = 'Performance Designation Department';
                // }
                field(performanceManager; Rec."Performance Manager")
                {
                    Caption = 'Performance Manager';
                }
                field(permanentAddress; Rec."Permanent Address")
                {
                    Caption = 'Permanent Address';
                }
                field(permanentCity; Rec."Permanent City")
                {
                    Caption = 'Permanent City';
                }
                field(permanentCountry; Rec."Permanent Country")
                {
                    Caption = 'Permanent Country';
                }
                field(permanentPINCode; Rec."Permanent PIN Code")
                {
                    Caption = 'Permanent PIN Code';
                }
                field(permanentState; Rec."Permanent State")
                {
                    Caption = 'Permanent State';
                }
                field(personal; Rec.Personal)
                {
                    Caption = 'Personal';
                }
                field(personalEmailID; Rec."Personal Email ID")
                {
                    Caption = 'Personal Email ID';
                }
                field(personalEmailIDAccess; Rec."Personal Email ID Access")
                {
                    Caption = 'Personal Email ID Access';
                }
                field(personalMobileAccess; Rec."Personal Mobile Access")
                {
                    Caption = 'Personal Mobile Access';
                }
                field(personalMobileNo; Rec."Personal Mobile No")
                {
                    Caption = 'Personal Mobile No';
                }
                field(primaryMobileCountryCode; Rec."Primary Mobile Country Code")
                {
                    Caption = 'Primary Mobile Country Code';
                }
                field(primaryMobileNumber; Rec."Primary Mobile Number")
                {
                    Caption = 'Primary Mobile Number';
                }
                field(probationPeriod; Rec."Probation Period")
                {
                    Caption = 'Probation Period';
                }
                field(rehireBy; Rec."Rehire By")
                {
                    Caption = 'Rehire By';
                }
                field(rehireOn; Rec."Rehire On")
                {
                    Caption = 'Rehire On';
                }
                field(rehireReason; Rec."Rehire Reason")
                {
                    Caption = 'Rehire Reason';
                }
                field(restrictCompanyPF; Rec."Restrict Company PF")
                {
                    Caption = 'Restrict Company PF';
                }
                field(roleCode; Rec."Role Code")
                {
                    Caption = 'Role Code';
                }
                field(roleName; Rec."Role Name")
                {
                    Caption = 'Role Name';
                }
                field(salaryStructure; Rec."Salary Structure")
                {
                    Caption = 'Salary Structure';
                }
                field(selfService; Rec."Self Service")
                {
                    Caption = 'Self Service';
                }
                field(separationStatus; Rec."Separation Status")
                {
                    Caption = 'Separation Status';
                }
                field(shirtSize; Rec."Shirt Size")
                {
                    Caption = 'Shirt Size';
                }


                field(terminationComment; Rec."Termination Comment")
                {
                    Caption = 'Termination Comment';
                }
                field(totalCTC; Rec."Total CTC")
                {
                    Caption = 'Total CTC';
                }
                field(totalCTCInBaseCurrency; Rec."Total CTC in Base Currency")
                {
                    Caption = 'Total CTC in Base Currency';
                }
                field(totalExperience; Rec."Total Experience")
                {
                    Caption = 'Total Experience';
                }
                field(uanNumber; Rec."UAN Number")
                {
                    Caption = 'UAN Number';
                }
                field(updateOn; Rec."Update On")
                {
                    Caption = 'Update On';
                }
                field(userUniqueID; Rec."User Unique ID")
                {
                    Caption = 'User Unique ID';
                }
                field(variablePay; Rec."Variable Pay")
                {
                    Caption = 'Variable Pay';
                }
                field(variablePayInBaseCurrency; Rec."Variable Pay in Base Currency")
                {
                    Caption = 'Variable Pay in Base Currency';
                }
                field(variablePayWithName; Rec."Variable Pay with Name")
                {
                    Caption = 'Variable Pay with Name';
                }
                //field(variablePayWithNameInBaseCurrency; Rec."Variable Pay with Name in Base Currency")
                // {
                //     Caption = 'Variable Pay with Name in Base Currency';
                // }
                field(workAreaCode; Rec."Work Area Code")
                {
                    Caption = 'Work Area Code';
                }
                field(workFromHomeApplicability; Rec."Work from Home Applicability")
                {
                    Caption = 'Work from Home Applicability';
                }
                field(workFromHomeOps; Rec."Work from Home Ops")
                {
                    Caption = 'Work from Home Ops';
                }

            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Get Employee Master")

            {
                Caption = 'Get Employee Master';
                ApplicationArea = all;
                trigger OnAction()
                var
                    employeemastercodeunit: Codeunit Employeemastercodeunit;
                begin
                    employeemastercodeunit.SendEmployeeRequestToAPI()

                end;
            }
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

            action("Move Data To Employee")
            {
                Caption = 'Move Data To Employee';
                ApplicationArea = all;
               RunObject=report "Darwin Data Move In Emp";
            }
            action("Delete Employee")
            {
                Caption = 'Delete Employee';
                ApplicationArea = all;
              trigger OnAction()
            var
                emp: Record Employee;
            begin
                emp.DeleteAll();
                Message('Sucess');
            end;
            }
             action("Delete Education Data")
            {
                Caption = 'Delete Education Data';
                ApplicationArea = all;
              trigger OnAction()
            var
                emp: Record educationdetailsemployee;
            begin
                emp.DeleteAll();
                Message('Sucess');
            end;
            }
            
        }
    } 
}
    

