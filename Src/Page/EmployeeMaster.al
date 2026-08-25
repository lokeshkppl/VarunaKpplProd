page 50096 "Employee Master"
{
    ApplicationArea = All;
    Caption = 'Employee Master';
    PageType = List;
    SourceTable = "Employee Master";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Employee Code"; Rec."Employee Code")
                {
                    ToolTip = 'Specifies the value of the Employee Code field.', Comment = '%';
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ToolTip = 'Specifies the value of the Employee Name field.', Comment = '%';
                }
                field("Aadhaar Number"; Rec."Aadhaar Number")
                {
                    ToolTip = 'Specifies the value of the Aadhaar Number field.', Comment = '%';
                }
                field("Absconding From Date"; Rec."Absconding From Date")
                {
                    ToolTip = 'Specifies the value of the Absconding From Date field.', Comment = '%';
                }
                field("Accommodation Type"; Rec."Accommodation Type")
                {
                    ToolTip = 'Specifies the value of the Accommodation Type field.', Comment = '%';
                }
                field(Active; Rec.Active)
                {
                    ToolTip = 'Specifies the value of the Active field.', Comment = '%';
                }
                field("Actual DOB"; Rec."Actual DOB")
                {
                    ToolTip = 'Specifies the value of the Actual DOB field.', Comment = '%';
                }
                field("Anniversary Date"; Rec."Anniversary Date")
                {
                    ToolTip = 'Specifies the value of the Anniversary Date field.', Comment = '%';
                }
                field("Attendance Policy"; Rec."Attendance Policy")
                {
                    ToolTip = 'Specifies the value of the Attendance Policy field.', Comment = '%';
                }
                field("Avg KRA Rating"; Rec."Avg KRA Rating")
                {
                    ToolTip = 'Specifies the value of the Avg KRA Rating field.', Comment = '%';
                }
                field(Band; Rec.Band)
                {
                    ToolTip = 'Specifies the value of the Band field.', Comment = '%';
                }
                field("Bank Account"; Rec."Bank Account")
                {
                    ToolTip = 'Specifies the value of the Bank Account field.', Comment = '%';
                }
                field("Bank Branch"; Rec."Bank Branch")
                {
                    ToolTip = 'Specifies the value of the Bank Branch field.', Comment = '%';
                }
                field("Bank IFSC"; Rec."Bank IFSC")
                {
                    ToolTip = 'Specifies the value of the Bank IFSC field.', Comment = '%';
                }
                field("Base Office Location"; Rec."Base Office Location")
                {
                    ToolTip = 'Specifies the value of the Base Office Location field.', Comment = '%';
                }
                field("Blackberry Pin"; Rec."Blackberry Pin")
                {
                    ToolTip = 'Specifies the value of the Blackberry Pin field.', Comment = '%';
                }
                field("Blood Group"; Rec."Blood Group")
                {
                    ToolTip = 'Specifies the value of the Blood Group field.', Comment = '%';
                }
                field("Business Unit"; Rec."Business Unit")
                {
                    ToolTip = 'Specifies the value of the Business Unit field.', Comment = '%';
                }
                field("Business Unit Cost Centre"; Rec."Business Unit Cost Centre")
                {
                    ToolTip = 'Specifies the value of the Business Unit Cost Centre field.', Comment = '%';
                }
                field(CTC; Rec.CTC)
                {
                    ToolTip = 'Specifies the value of the CTC field.', Comment = '%';
                }
                field("CTC in Base Currency"; Rec."CTC in Base Currency")
                {
                    ToolTip = 'Specifies the value of the CTC in Base Currency field.', Comment = '%';
                }
                field("Candidate ID"; Rec."Candidate ID")
                {
                    ToolTip = 'Specifies the value of the Candidate ID field.', Comment = '%';
                }
                field("Center Type"; Rec."Center Type")
                {
                    ToolTip = 'Specifies the value of the Center Type field.', Comment = '%';
                }
                field("Check in Access"; Rec."Check in Access")
                {
                    ToolTip = 'Specifies the value of the Check in Access field.', Comment = '%';
                }
                field("City Type"; Rec."City Type")
                {
                    ToolTip = 'Specifies the value of the City Type field.', Comment = '%';
                }
                field("Company E-mail ID"; Rec."Company E-mail ID")
                {
                    ToolTip = 'Specifies the value of the Company E-mail ID field.', Comment = '%';
                }
                field("Concern Raised by Employee"; Rec."Concern Raised by Employee")
                {
                    ToolTip = 'Specifies the value of the Concern Raised by Employee field.', Comment = '%';
                }
                field("Cost Centre"; Rec."Cost Centre")
                {
                    ToolTip = 'Specifies the value of the Cost Centre field.', Comment = '%';
                }
                field("Cost Centre ID"; Rec."Cost Centre ID")
                {
                    ToolTip = 'Specifies the value of the Cost Centre ID field.', Comment = '%';
                }
                field("Cost Centre Name"; Rec."Cost Centre Name")
                {
                    ToolTip = 'Specifies the value of the Cost Centre Name field.', Comment = '%';
                }
                field("Current Address"; Rec."Current Address")
                {
                    ToolTip = 'Specifies the value of the Current Address field.', Comment = '%';
                }
                field("Current City"; Rec."Current City")
                {
                    ToolTip = 'Specifies the value of the Current City field.', Comment = '%';
                }
                field("Current Country"; Rec."Current Country")
                {
                    ToolTip = 'Specifies the value of the Current Country field.', Comment = '%';
                }
                field("Current Pin Code"; Rec."Current Pin Code")
                {
                    ToolTip = 'Specifies the value of the Current Pin Code field.', Comment = '%';
                }
                field("Current State"; Rec."Current State")
                {
                    ToolTip = 'Specifies the value of the Current State field.', Comment = '%';
                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    ToolTip = 'Specifies the value of the Date of Birth field.', Comment = '%';
                }
                field("Date of Birth Access"; Rec."Date of Birth Access")
                {
                    ToolTip = 'Specifies the value of the Date of Birth Access field.', Comment = '%';
                }
                field("Date of Deactivation"; Rec."Date of Deactivation")
                {
                    ToolTip = 'Specifies the value of the Date of Deactivation field.', Comment = '%';
                }
                field("Date of Exit"; Rec."Date of Exit")
                {
                    ToolTip = 'Specifies the value of the Date of Exit field.', Comment = '%';
                }
                field("Date of Resignation"; Rec."Date of Resignation")
                {
                    ToolTip = 'Specifies the value of the Date of Resignation field.', Comment = '%';
                }
                field("Deactivate Reason"; Rec."Deactivate Reason")
                {
                    ToolTip = 'Specifies the value of the Deactivate Reason field.', Comment = '%';
                }
                field("Deactivation Type"; Rec."Deactivation Type")
                {
                    ToolTip = 'Specifies the value of the Deactivation Type field.', Comment = '%';
                }
                field(Department; Rec.Department)
                {
                    ToolTip = 'Specifies the value of the Department field.', Comment = '%';
                }
                field("Department Code"; Rec."Department Code")
                {
                    ToolTip = 'Specifies the value of the Department Code field.', Comment = '%';
                }
                field("Department Cost Center"; Rec."Department Cost Center")
                {
                    ToolTip = 'Specifies the value of the Department Cost Center field.', Comment = '%';
                }
                field("Department Cost Centre"; Rec."Department Cost Centre")
                {
                    ToolTip = 'Specifies the value of the Department Cost Centre field.', Comment = '%';
                }
                field("Department Hierarchy"; Rec."Department Hierarchy")
                {
                    ToolTip = 'Specifies the value of the Department Hierarchy field.', Comment = '%';
                }
                field("Department Name"; Rec."Department Name")
                {
                    ToolTip = 'Specifies the value of the Department Name field.', Comment = '%';
                }
                field(Departments; Rec.Departments)
                {
                    ToolTip = 'Specifies the value of the Departments field.', Comment = '%';
                }
                field("Departments Hierarchy with Codes"; Rec."Departments Hierarchy with Codes")
                {
                    ToolTip = 'Specifies the value of the Departments Hierarchy with Codes field.', Comment = '%';
                }
                field(Designation; Rec.Designation)
                {
                    ToolTip = 'Specifies the value of the Designation field.', Comment = '%';
                }
                field("Designation Alias"; Rec."Designation Alias")
                {
                    ToolTip = 'Specifies the value of the Designation Alias field.', Comment = '%';
                }
                field("Designation Effective From"; Rec."Designation Effective From")
                {
                    ToolTip = 'Specifies the value of the Designation Effective From field.', Comment = '%';
                }
                field("Direct Manager"; Rec."Direct Manager")
                {
                    ToolTip = 'Specifies the value of the Direct Manager field.', Comment = '%';
                }
                field("Direct Manager Email"; Rec."Direct Manager Email")
                {
                    ToolTip = 'Specifies the value of the Direct Manager Email field.', Comment = '%';
                }
                field("Direct Manager Emp ID"; Rec."Direct Manager Emp ID")
                {
                    ToolTip = 'Specifies the value of the Direct Manager Emp ID field.', Comment = '%';
                }
                field("Direct Manager Name"; Rec."Direct Manager Name")
                {
                    ToolTip = 'Specifies the value of the Direct Manager Name field.', Comment = '%';
                }
                field("Direct Manager Position ID"; Rec."Direct Manager Position ID")
                {
                    ToolTip = 'Specifies the value of the Direct Manager Position ID field.', Comment = '%';
                }
                field("Direct Reportees Employee ID"; Rec."Direct Reportees Employee ID")
                {
                    ToolTip = 'Specifies the value of the Direct Reportees Employee ID field.', Comment = '%';
                }
                field(Division; Rec.Division)
                {
                    ToolTip = 'Specifies the value of the Division field.', Comment = '%';
                }
                field("Do Not Hire"; Rec."Do Not Hire")
                {
                    ToolTip = 'Specifies the value of the Do Not Hire field.', Comment = '%';
                }
                field("Do Not Hire Comment"; Rec."Do Not Hire Comment")
                {
                    ToolTip = 'Specifies the value of the Do Not Hire Comment field.', Comment = '%';
                }
                field("Dotted Line Manager"; Rec."Dotted Line Manager")
                {
                    ToolTip = 'Specifies the value of the Dotted Line Manager field.', Comment = '%';
                }
                field("Dotted Line Manager Email"; Rec."Dotted Line Manager Email")
                {
                    ToolTip = 'Specifies the value of the Dotted Line Manager Email field.', Comment = '%';
                }
                field("Dotted Line Manager Employee ID"; Rec."Dotted Line Manager Employee ID")
                {
                    ToolTip = 'Specifies the value of the Dotted Line Manager Employee ID field.', Comment = '%';
                }
                field("Dotted Line Manager Name"; Rec."Dotted Line Manager Name")
                {
                    ToolTip = 'Specifies the value of the Dotted Line Manager Name field.', Comment = '%';
                }
                field("EPS Applicability"; Rec."EPS Applicability")
                {
                    ToolTip = 'Specifies the value of the EPS Applicability field.', Comment = '%';
                }
                field("ESIC Applicable"; Rec."ESIC Applicable")
                {
                    ToolTip = 'Specifies the value of the ESIC Applicable field.', Comment = '%';
                }
                field("ESIC Applicable From"; Rec."ESIC Applicable From")
                {
                    ToolTip = 'Specifies the value of the ESIC Applicable From field.', Comment = '%';
                }
                field("ESIC Number"; Rec."ESIC Number")
                {
                    ToolTip = 'Specifies the value of the ESIC Number field.', Comment = '%';
                }
                field("ESIC Registration Code"; Rec."ESIC Registration Code")
                {
                    ToolTip = 'Specifies the value of the ESIC Registration Code field.', Comment = '%';
                }
                field("Education Details"; Rec."Education Details")
                {
                    ToolTip = 'Specifies the value of the Education Details field.', Comment = '%';
                }
                field("Emergency Address"; Rec."Emergency Address")
                {
                    ToolTip = 'Specifies the value of the Emergency Address field.', Comment = '%';
                }
                field("Emergency Contact Country Code"; Rec."Emergency Contact Country Code")
                {
                    ToolTip = 'Specifies the value of the Emergency Contact Country Code field.', Comment = '%';
                }
                field("Emergency Contact Number"; Rec."Emergency Contact Number")
                {
                    ToolTip = 'Specifies the value of the Emergency Contact Number field.', Comment = '%';
                }
                field("Emergency Contact Person"; Rec."Emergency Contact Person")
                {
                    ToolTip = 'Specifies the value of the Emergency Contact Person field.', Comment = '%';
                }
                field("Emergency Contact Relation"; Rec."Emergency Contact Relation")
                {
                    ToolTip = 'Specifies the value of the Emergency Contact Relation field.', Comment = '%';
                }
                field("Employee Bank Name"; Rec."Employee Bank Name")
                {
                    ToolTip = 'Specifies the value of the Employee Bank Name field.', Comment = '%';
                }

                field("Employee Grade"; Rec."Employee Grade")
                {
                    ToolTip = 'Specifies the value of the Employee Grade field.', Comment = '%';
                }

                field("Employee Status"; Rec."Employee Status")
                {
                    ToolTip = 'Specifies the value of the Employee Status field.', Comment = '%';
                }
                field("Entry Date"; Rec."Entry Date")
                {
                    ToolTip = 'Specifies the value of the Entry Date field.', Comment = '%';
                }
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the value of the Entry No. field.', Comment = '%';
                }
                field("Existing Member of EPS"; Rec."Existing Member of EPS")
                {
                    ToolTip = 'Specifies the value of the Existing Member of EPS field.', Comment = '%';
                }
                field("Exit Analyst HR"; Rec."Exit Analyst HR")
                {
                    ToolTip = 'Specifies the value of the Exit Analyst HR field.', Comment = '%';
                }
                field("Facebook ID"; Rec."Facebook ID")
                {
                    ToolTip = 'Specifies the value of the Facebook ID field.', Comment = '%';
                }
                field("Father's Name"; Rec."Father's Name")
                {
                    ToolTip = 'Specifies the value of the Father''s Name field.', Comment = '%';
                }
                field(Fax; Rec.Fax)
                {
                    ToolTip = 'Specifies the value of the Fax field.', Comment = '%';
                }
                field("First Name"; Rec."First Name")
                {
                    ToolTip = 'Specifies the value of the First Name field.', Comment = '%';
                }
                field("Functional Area"; Rec."Functional Area")
                {
                    ToolTip = 'Specifies the value of the Functional Area field.', Comment = '%';
                }
                field("Functional Area Code"; Rec."Functional Area Code")
                {
                    ToolTip = 'Specifies the value of the Functional Area Code field.', Comment = '%';
                }
                field("Functional Area Cost Center"; Rec."Functional Area Cost Center")
                {
                    ToolTip = 'Specifies the value of the Functional Area Cost Center field.', Comment = '%';
                }
                field("Functional Head"; Rec."Functional Head")
                {
                    ToolTip = 'Specifies the value of the Functional Head field.', Comment = '%';
                }
                field(Gender; Rec.Gender)
                {
                    ToolTip = 'Specifies the value of the Gender field.', Comment = '%';
                }
                field("Gratuity Number"; Rec."Gratuity Number")
                {
                    ToolTip = 'Specifies the value of the Gratuity Number field.', Comment = '%';
                }
                field("Gross Salary"; Rec."Gross Salary")
                {
                    ToolTip = 'Specifies the value of the Gross Salary field.', Comment = '%';
                }
                field("Group Company"; Rec."Group Company")
                {
                    ToolTip = 'Specifies the value of the Group Company field.', Comment = '%';
                }
                field("Group Company Code"; Rec."Group Company Code")
                {
                    ToolTip = 'Specifies the value of the Group Company Code field.', Comment = '%';
                }
                field("Group Date of Joining"; Rec."Group Date of Joining")
                {
                    ToolTip = 'Specifies the value of the Group Date of Joining field.', Comment = '%';
                }
                field("Group HR Head"; Rec."Group HR Head")
                {
                    ToolTip = 'Specifies the value of the Group HR Head field.', Comment = '%';
                }
                field(HOD; Rec.HOD)
                {
                    ToolTip = 'Specifies the value of the HOD field.', Comment = '%';
                }
                field("HOD Email ID"; Rec."HOD Email ID")
                {
                    ToolTip = 'Specifies the value of the HOD Email ID field.', Comment = '%';
                }
                field("HOD Emp Code"; Rec."HOD Emp Code")
                {
                    ToolTip = 'Specifies the value of the HOD Emp Code field.', Comment = '%';
                }
                field("HOD Employee ID"; Rec."HOD Employee ID")
                {
                    ToolTip = 'Specifies the value of the HOD Employee ID field.', Comment = '%';
                }
                field("HOD/ZH/FH"; Rec."HOD/ZH/FH")
                {
                    ToolTip = 'Specifies the value of the HOD/ZH/FH field.', Comment = '%';
                }
                field("HRBP Email ID"; Rec."HRBP Email ID")
                {
                    ToolTip = 'Specifies the value of the HRBP Email ID field.', Comment = '%';
                }
                field("HRBP Employee ID"; Rec."HRBP Employee ID")
                {
                    ToolTip = 'Specifies the value of the HRBP Employee ID field.', Comment = '%';
                }
                field("HRBP Name"; Rec."HRBP Name")
                {
                    ToolTip = 'Specifies the value of the HRBP Name field.', Comment = '%';
                }
                field(Home; Rec.Home)
                {
                    ToolTip = 'Specifies the value of the Home field.', Comment = '%';
                }
                field("Is Aadhaar Document Uploaded"; Rec."Is Aadhaar Document Uploaded")
                {
                    ToolTip = 'Specifies the value of the Is Aadhaar Document Uploaded field.', Comment = '%';
                }
                field("Is Absconding"; Rec."Is Absconding")
                {
                    ToolTip = 'Specifies the value of the Is Absconding field.', Comment = '%';
                }
                field("Is Attachments Uploaded"; Rec."Is Attachments Uploaded")
                {
                    ToolTip = 'Specifies the value of the Is Attachments Uploaded field.', Comment = '%';
                }
                field("Is Document for Offer Uploaded"; Rec."Is Document for Offer Uploaded")
                {
                    ToolTip = 'Specifies the value of the Is Document for Offer Uploaded field.', Comment = '%';
                }
                field("Is Documents for Offer Uploaded"; Rec."Is Documents for Offer Uploaded")
                {
                    ToolTip = 'Specifies the value of the Is Documents for Offer Uploaded field.', Comment = '%';
                }
                field("Is Driving Licence Document Uploaded"; Rec."Is Driving Licence Document Uploaded")
                {
                    ToolTip = 'Specifies the value of the Is Driving Licence Document Uploaded field.', Comment = '%';
                }
                field("Is Election ID Card Document Uploaded"; Rec."Is Election ID Card Document Uploaded")
                {
                    ToolTip = 'Specifies the value of the Is Election ID Card Document Uploaded field.', Comment = '%';
                }
                field("Is On Notice Period"; Rec."Is On Notice Period")
                {
                    ToolTip = 'Specifies the value of the Is On Notice Period field.', Comment = '%';
                }
                field("Is PAN Card Document Uploaded"; Rec."Is PAN Card Document Uploaded")
                {
                    ToolTip = 'Specifies the value of the Is PAN Card Document Uploaded field.', Comment = '%';
                }
                field("Is Passbook of Bank or Post Office Document Uploaded"; Rec."Is Passbook of Bank or Post Office Document Uploaded")
                {
                    ToolTip = 'Specifies the value of the Is Passbook of Bank or Post Office Document Uploaded field.', Comment = '%';
                }
                field("Is Passport Document Uploaded"; Rec."Is Passport Document Uploaded")
                {
                    ToolTip = 'Specifies the value of the Is Passport Document Uploaded field.', Comment = '%';
                }
                field("Is Profile Picture Document Uploaded"; Rec."Is Profile Picture Document Uploaded")
                {
                    ToolTip = 'Specifies the value of the Is Profile Picture Document Uploaded field.', Comment = '%';
                }
                field("Job Level"; Rec."Job Level")
                {
                    ToolTip = 'Specifies the value of the Job Level field.', Comment = '%';
                }
                field("Job Level Code"; Rec."Job Level Code")
                {
                    ToolTip = 'Specifies the value of the Job Level Code field.', Comment = '%';
                }
                field("Last Name"; Rec."Last Name")
                {
                    ToolTip = 'Specifies the value of the Last Name field.', Comment = '%';
                }
                field("Letter of Concern"; Rec."Letter of Concern")
                {
                    ToolTip = 'Specifies the value of the Letter of Concern field.', Comment = '%';
                }
                field("Letter of Concern Detail"; Rec."Letter of Concern Detail")
                {
                    ToolTip = 'Specifies the value of the Letter of Concern Detail field.', Comment = '%';
                }
                field("LinkedIn ID"; Rec."LinkedIn ID")
                {
                    ToolTip = 'Specifies the value of the LinkedIn ID field.', Comment = '%';
                }
                field("Location Type"; Rec."Location Type")
                {
                    ToolTip = 'Specifies the value of the Location Type field.', Comment = '%';
                }
                field("MD/Chairman/Director/Group Ops"; Rec."MD/Chairman/Director/Group Ops")
                {
                    ToolTip = 'Specifies the value of the MD/Chairman/Director/Group Ops field.', Comment = '%';
                }
                field("Marriage Anniversary Access"; Rec."Marriage Anniversary Access")
                {
                    ToolTip = 'Specifies the value of the Marriage Anniversary Access field.', Comment = '%';
                }
                field("Mobile Access"; Rec."Mobile Access")
                {
                    ToolTip = 'Specifies the value of the Mobile Access field.', Comment = '%';
                }
                field("Name as Per Aadhaar"; Rec."Name as Per Aadhaar")
                {
                    ToolTip = 'Specifies the value of the Name as Per Aadhaar field.', Comment = '%';
                }
                field("Name as Per ESIC"; Rec."Name as Per ESIC")
                {
                    ToolTip = 'Specifies the value of the Name as Per ESIC field.', Comment = '%';
                }
                field("No. of Absent"; Rec."No. of Absent")
                {
                    ToolTip = 'Specifies the value of the No. of Absent field.', Comment = '%';
                }
                field("No. of High Negligence"; Rec."No. of High Negligence")
                {
                    ToolTip = 'Specifies the value of the No. of High Negligence field.', Comment = '%';
                }
                field("No. of Incidents"; Rec."No. of Incidents")
                {
                    ToolTip = 'Specifies the value of the No. of Incidents field.', Comment = '%';
                }
                field("No. of Low Negligence"; Rec."No. of Low Negligence")
                {
                    ToolTip = 'Specifies the value of the No. of Low Negligence field.', Comment = '%';
                }
                field("No. of Shabash Cards"; Rec."No. of Shabash Cards")
                {
                    ToolTip = 'Specifies the value of the No. of Shabash Cards field.', Comment = '%';
                }
                field("No. of Tickets"; Rec."No. of Tickets")
                {
                    ToolTip = 'Specifies the value of the No. of Tickets field.', Comment = '%';
                }
                field("Notice Period Assigned"; Rec."Notice Period Assigned")
                {
                    ToolTip = 'Specifies the value of the Notice Period Assigned field.', Comment = '%';
                }
                field("Notice Period Start Date"; Rec."Notice Period Start Date")
                {
                    ToolTip = 'Specifies the value of the Notice Period Start Date field.', Comment = '%';
                }
                field("Off Location"; Rec."Off Location")
                {
                    ToolTip = 'Specifies the value of the Off Location field.', Comment = '%';
                }
                field(Office; Rec.Office)
                {
                    ToolTip = 'Specifies the value of the Office field.', Comment = '%';
                }
                field("Office Address"; Rec."Office Address")
                {
                    ToolTip = 'Specifies the value of the Office Address field.', Comment = '%';
                }
                field("Office Area"; Rec."Office Area")
                {
                    ToolTip = 'Specifies the value of the Office Area field.', Comment = '%';
                }
                field("Office City"; Rec."Office City")
                {
                    ToolTip = 'Specifies the value of the Office City field.', Comment = '%';
                }
                field("Office Country"; Rec."Office Country")
                {
                    ToolTip = 'Specifies the value of the Office Country field.', Comment = '%';
                }
                field("Office Location Cost Center"; Rec."Office Location Cost Center")
                {
                    ToolTip = 'Specifies the value of the Office Location Cost Center field.', Comment = '%';
                }
                field("Office Mob No."; Rec."Office Mob No.")
                {
                    ToolTip = 'Specifies the value of the Office Mob No. field.', Comment = '%';
                }
                field("Office Mobile Access"; Rec."Office Mobile Access")
                {
                    ToolTip = 'Specifies the value of the Office Mobile Access field.', Comment = '%';
                }
                field("Office Mobile Country Code"; Rec."Office Mobile Country Code")
                {
                    ToolTip = 'Specifies the value of the Office Mobile Country Code field.', Comment = '%';
                }
                field("Office Region"; Rec."Office Region")
                {
                    ToolTip = 'Specifies the value of the Office Region field.', Comment = '%';
                }
                field("Office State"; Rec."Office State")
                {
                    ToolTip = 'Specifies the value of the Office State field.', Comment = '%';
                }
                field("PAN No."; Rec."PAN No.")
                {
                    ToolTip = 'Specifies the value of the PAN No. field.', Comment = '%';
                }
                field("PF Applicable From"; Rec."PF Applicable From")
                {
                    ToolTip = 'Specifies the value of the PF Applicable From field.', Comment = '%';
                }
                field("PF Contribution"; Rec."PF Contribution")
                {
                    ToolTip = 'Specifies the value of the PF Contribution field.', Comment = '%';
                }
                field("PF Number"; Rec."PF Number")
                {
                    ToolTip = 'Specifies the value of the PF Number field.', Comment = '%';
                }
                field("PF Registration Location"; Rec."PF Registration Location")
                {
                    ToolTip = 'Specifies the value of the PF Registration Location field.', Comment = '%';
                }
                field("PF Restricted"; Rec."PF Restricted")
                {
                    ToolTip = 'Specifies the value of the PF Restricted field.', Comment = '%';
                }
                field(PLI; Rec.PLI)
                {
                    ToolTip = 'Specifies the value of the PLI field.', Comment = '%';
                }
                field("PLI Frequency"; Rec."PLI Frequency")
                {
                    ToolTip = 'Specifies the value of the PLI Frequency field.', Comment = '%';
                }
                field("PMS Active Goal Plan"; Rec."PMS Active Goal Plan")
                {
                    ToolTip = 'Specifies the value of the PMS Active Goal Plan field.', Comment = '%';
                }
                field("PT State"; Rec."PT State")
                {
                    ToolTip = 'Specifies the value of the PT State field.', Comment = '%';
                }
                field("Pending Employees"; Rec."Pending Employees")
                {
                    ToolTip = 'Specifies the value of the Pending Employees field.', Comment = '%';
                }
                field("Performance Designation Department"; Rec."Performance Designation Department")
                {
                    ToolTip = 'Specifies the value of the Performance Designation Department field.', Comment = '%';
                }
                field("Performance Manager"; Rec."Performance Manager")
                {
                    ToolTip = 'Specifies the value of the Performance Manager field.', Comment = '%';
                }
                field("Permanent Address"; Rec."Permanent Address")
                {
                    ToolTip = 'Specifies the value of the Permanent Address field.', Comment = '%';
                }
                field("Permanent City"; Rec."Permanent City")
                {
                    ToolTip = 'Specifies the value of the Permanent City field.', Comment = '%';
                }
                field("Permanent Country"; Rec."Permanent Country")
                {
                    ToolTip = 'Specifies the value of the Permanent Country field.', Comment = '%';
                }
                field("Permanent Pin Code"; Rec."Permanent Pin Code")
                {
                    ToolTip = 'Specifies the value of the Permanent Pin Code field.', Comment = '%';
                }
                field("Permanent State"; Rec."Permanent State")
                {
                    ToolTip = 'Specifies the value of the Permanent State field.', Comment = '%';
                }
                field(Personal; Rec.Personal)
                {
                    ToolTip = 'Specifies the value of the Personal field.', Comment = '%';
                }
                field("Personal Email ID"; Rec."Personal Email ID")
                {
                    ToolTip = 'Specifies the value of the Personal Email ID field.', Comment = '%';
                }
                field("Personal Email ID Access"; Rec."Personal Email ID Access")
                {
                    ToolTip = 'Specifies the value of the Personal Email ID Access field.', Comment = '%';
                }
                field("Personal Mobile Access"; Rec."Personal Mobile Access")
                {
                    ToolTip = 'Specifies the value of the Personal Mobile Access field.', Comment = '%';
                }
                field("Personal Mobile No"; Rec."Personal Mobile No")
                {
                    ToolTip = 'Specifies the value of the Personal Mobile No field.', Comment = '%';
                }
                field("Primary Mob No."; Rec."Primary Mob No.")
                {
                    ToolTip = 'Specifies the value of the Primary Mob No. field.', Comment = '%';
                }
                field("Primary Mobile Country Code"; Rec."Primary Mobile Country Code")
                {
                    ToolTip = 'Specifies the value of the Primary Mobile Country Code field.', Comment = '%';
                }
                field("Probation Period"; Rec."Probation Period")
                {
                    ToolTip = 'Specifies the value of the Probation Period field.', Comment = '%';
                }
                field("Rehire By"; Rec."Rehire By")
                {
                    ToolTip = 'Specifies the value of the Rehire By field.', Comment = '%';
                }
                field("Rehire On"; Rec."Rehire On")
                {
                    ToolTip = 'Specifies the value of the Rehire On field.', Comment = '%';
                }
                field("Rehire Reason"; Rec."Rehire Reason")
                {
                    ToolTip = 'Specifies the value of the Rehire Reason field.', Comment = '%';
                }
                field("Restrict Company PF"; Rec."Restrict Company PF")
                {
                    ToolTip = 'Specifies the value of the Restrict Company PF field.', Comment = '%';
                }
                field("Role Code"; Rec."Role Code")
                {
                    ToolTip = 'Specifies the value of the Role Code field.', Comment = '%';
                }
                field("Role Name"; Rec."Role Name")
                {
                    ToolTip = 'Specifies the value of the Role Name field.', Comment = '%';
                }
                field("Salary Structure"; Rec."Salary Structure")
                {
                    ToolTip = 'Specifies the value of the Salary Structure field.', Comment = '%';
                }
                field("Self Service"; Rec."Self Service")
                {
                    ToolTip = 'Specifies the value of the Self Service field.', Comment = '%';
                }
                field("Separate Status"; Rec."Separate Status")
                {
                    ToolTip = 'Specifies the value of the Separate Status field.', Comment = '%';
                }
                field("Shirt Size"; Rec."Shirt Size")
                {
                    ToolTip = 'Specifies the value of the Shirt Size field.', Comment = '%';
                }
                field("Termination Comment"; Rec."Termination Comment")
                {
                    ToolTip = 'Specifies the value of the Termination Comment field.', Comment = '%';
                }
                field("Total CTC"; Rec."Total CTC")
                {
                    ToolTip = 'Specifies the value of the Total CTC field.', Comment = '%';
                }
                field("Total CTC in Base Currency"; Rec."Total CTC in Base Currency")
                {
                    ToolTip = 'Specifies the value of the Total CTC in Base Currency field.', Comment = '%';
                }
                field("Total Experience"; Rec."Total Experience")
                {
                    ToolTip = 'Specifies the value of the Total Experience field.', Comment = '%';
                }
                field("UAN Number"; Rec."UAN Number")
                {
                    ToolTip = 'Specifies the value of the UAN Number field.', Comment = '%';
                }
                field("Updated Date"; Rec."Updated Date")
                {
                    ToolTip = 'Specifies the value of the Updated Date field.', Comment = '%';
                }
                field("User Unique ID"; Rec."User Unique ID")
                {
                    ToolTip = 'Specifies the value of the User Unique ID field.', Comment = '%';
                }
                field("Variable Pay"; Rec."Variable Pay")
                {
                    ToolTip = 'Specifies the value of the Variable Pay field.', Comment = '%';
                }
                field("Variable Pay in Base Currency"; Rec."Variable Pay in Base Currency")
                {
                    ToolTip = 'Specifies the value of the Variable Pay in Base Currency field.', Comment = '%';
                }
                field("Variable Pay with Name"; Rec."Variable Pay with Name")
                {
                    ToolTip = 'Specifies the value of the Variable Pay with Name field.', Comment = '%';
                }
                field("Variable Pay with Name in Base Currency"; Rec."Variable Pay with Name in Base Currency")
                {
                    ToolTip = 'Specifies the value of the Variable Pay with Name in Base Currency field.', Comment = '%';
                }
                field("Work Area Code"; Rec."Work Area Code")
                {
                    ToolTip = 'Specifies the value of the Work Area Code field.', Comment = '%';
                }
                field("Work from Home Applicability"; Rec."Work from Home Applicability")
                {
                    ToolTip = 'Specifies the value of the Work from Home Applicability field.', Comment = '%';
                }
                field("Work from Home Ops"; Rec."Work from Home Ops")
                {
                    ToolTip = 'Specifies the value of the Work from Home Ops field.', Comment = '%';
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
        }
    }
}
