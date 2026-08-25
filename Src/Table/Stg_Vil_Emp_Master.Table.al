table 50030 "Stg_Vil_Employee_Master"
{
    DataClassification = ToBeClassified;
    LookupPageId = Stg_Vil_Emp_Master;
    DrillDownPageId = Stg_Vil_Emp_Master;

    fields
    {
        // field(1; "Sr. No."; Integer) { }
        field(2; "Employee ID"; Text[50]) { }
        field(3; "Full Name"; Text[250])
        {
            trigger OnValidate()
            var

            begin
                SplitFullName("Full Name");
            end;
        }
        field(4; "Bank Name"; Text[250]) { }
        field(5; "Grade"; Text[50]) { }
        field(6; "Job Level"; Text[50]) { }
        field(7; "Job Level Code"; Text[50]) { }
        field(8; "Role Name"; Text[250]) { }
        field(9; "Role Code"; Text[50]) { }
        field(10; "Bank Account"; Text[50]) { }
        field(11; "Company Email ID"; Text[250]) { }
        field(12; "Separation Status"; Text[50]) { }
        field(13; "Dependents"; Text[250]) { }
        field(14; "HOD Employee ID"; Text[50]) { }
        field(15; "Group Company Code"; Text[50]) { }
        field(16; "Department Code"; Text[50]) { }
        field(17; "Work Area Code"; Text[50]) { }
        field(18; "Date of Exit"; Date) { }
        field(19; "Office Mobile No"; Text[50]) { }
        field(20; "Primary Mobile Number"; Text[50]) { }
        field(21; "Bank PAN"; Text[50]) { }
        field(22; "Direct Manager Employee ID"; Text[50]) { }
        field(23; "Departments Hierarchy"; Text[250]) { }
        field(24; "Department Name"; Text[250]) { }
        field(25; "Office Location"; Text[250]) { }
        field(26; "Band"; Text[50]) { }
        field(27; "Entry On"; DateTime) { }
        field(28; "Update On"; DateTime) { }
        field(29; "Active"; Boolean) { }
        field(30; "Admin Deactivate Reason"; Text[250]) { }
        field(31; "Admin Deactivation Type"; Text[250]) { }
        field(32; "Attendance Policy"; Text[250]) { }
        field(33; "Business Unit"; Text[250]) { }
        field(34; "Business Unit Cost Center"; Text[250]) { }
        field(35; "CTC"; Decimal) { }
        field(36; "CTC in Base Currency"; Decimal) { }
        field(37; "Check-in Access"; Boolean) { }
        field(38; "Cost Center"; Text[250]) { }
        field(39; "Cost Center ID"; Text[50]) { }
        field(40; "Cost Center Name"; Text[250]) { }
        field(41; "Date of Activation"; Date) { }
        field(42; "Date of Joining"; Date) { }
        field(43; "Department"; Text[250]) { }
        field(44; "Department Cost Center"; Text[250]) { }
        field(45; "Departmnt Hierarchy with Codes"; Text[250]) { }
        field(46; "Designation"; Text[250]) { }
        field(47; "Designation Alias"; Text[250]) { }
        field(48; "Designation Effective From"; Date) { }
        field(49; "Direct Manager"; Text[250]) { }
        field(50; "Direct Manager Position ID"; Text[50]) { }
        field(51; "Direct Manager Email"; Text[250]) { }
        field(52; "Direct Manager Name"; Text[250]) { }
        field(53; "Division"; Text[250]) { }
        field(54; "Direct Reportees Employee ID"; Text[50]) { }
        field(55; "Do Not Hire"; Boolean) { }
        field(56; "Do Not Hire Comment"; Text[250]) { }
        field(57; "Dotted Line Manager"; Text[250]) { }
        field(58; "Dotted Line Manager Email"; Text[250]) { }
        field(59; "Dotted Line Manager Emp ID"; Text[50]) { }
        field(60; "Dotted Line Manager Name"; Text[250]) { }
        field(61; "Functional Area"; Text[250]) { }
        field(62; "Functional Area Code"; Text[50]) { }
        field(63; "Functional Area Cost Center"; Text[250]) { }
        field(64; "Functional Head"; Text[250]) { }
        field(65; "Group Company"; Text[250]) { }
        field(66; "HOD"; Text[250]) { }
        field(67; "HOD Email ID"; Text[250]) { }
        field(68; "HRBP Email ID"; Text[250]) { }
        field(69; "HRBP Employee ID"; Text[50]) { }
        field(70; "HRBP Name"; Text[250]) { }
        field(71; "Is on Notice Period"; Boolean) { }
        field(72; "Mobile Access"; Boolean) { }
        field(73; "Notice Period Assigned"; Integer) { }
        field(74; "PMS Active Goal Plan"; Boolean) { }
        field(75; "Notice Period Start Date"; Date) { }
        field(76; "Pending Employees"; Integer) { }
        field(77; "Performance Desig Department"; Text[250]) { }
        field(78; "Performance Manager"; Text[250]) { }
        field(79; "Probation Period"; Text[100]) { }
        field(80; "Rehire By"; Text[250]) { }
        field(81; "Rehire On"; Date) { }
        field(82; "Rehire Reason"; Text[250]) { }
        field(83; "Salary Structure"; Text[250]) { }
        field(84; "Termination Comment"; Text[250]) { }
        field(85; "Total CTC"; Decimal) { }
        field(86; "Total CTC in Base Currency"; Decimal) { }
        field(87; "Variable Pay"; Decimal) { }
        field(88; "Total Experience"; Decimal) { }
        field(89; "Variable Pay in Base Currency"; Decimal) { }
        field(90; "Variable Pay with Name"; Text[250]) { }
        field(91; "Var Pay withName in BaseCurr"; Text[250]) { }
        field(92; "Absconding From Date"; Date) { }
        field(93; "Anniversary Date"; Date) { }
        field(94; "Base Office Location"; Text[250]) { }
        field(95; "Blood Group"; Text[50]) { }
        field(96; "Candidate ID"; Text[50]) { }
        field(97; "Center Type"; Text[50]) { }
        field(98; "City Type"; Text[50]) { }
        field(99; "Date of Birth"; Date) { }
        field(100; "Date of Birth Access"; Boolean) { }
        field(101; "Date of Resignation"; Date) { }
        field(102; "ESIC Applicable"; Boolean) { }
        field(103; "ESIC Applicable From"; Date) { }
        field(104; "ESIC Number"; Text[50]) { }
        field(105; "ESIC Registration Code"; Text[50]) { }
        field(106; "Education Details"; Text[250]) { }
        field(107; "Emergency Contact Number"; Text[50]) { }
        field(108; "Emergency Contact Person"; Text[250]) { }
        field(109; "Emergency Contact Relation"; Text[100]) { }
        field(110; "Emergency Contact Country Code"; Text[10]) { }
        field(111; "Existing Member of EPS"; Boolean) { }
        field(112; "Facebook ID"; Text[100]) { }
        field(113; "First Name"; Text[100]) { }
        field(114; "Gender"; Text[10]) { }
        field(115; "Gratuity Number"; Text[50]) { }
        field(116; "Group Date of Joining"; Date) { }
        field(117; "Is Aadhaar Document Uploaded"; Boolean) { }
        field(118; "Is Absconding"; Boolean) { }
        field(119; "Is Attachments Uploaded"; Boolean) { }
        field(120; "Is Document for Offer Uploaded"; Boolean) { }
        field(121; "Is Documents for Offer Uploaded"; Boolean) { }
        field(122; "Is Driving Licence Document Uploaded"; Boolean) { }
        field(123; "Is Election ID Card Document Uploaded"; Boolean) { }
        field(124; "Is PAN Card Document Uploaded"; Boolean) { }
        field(125; "Is Passbook of Bank or Post Office Document Uploaded"; Boolean) { }
        field(126; "Is Passport Document Uploaded"; Boolean) { }
        field(127; "Is Profile Picture Document Uploaded"; Boolean) { }
        field(128; "Last Name"; Text[100]) { }
        field(129; "Location Type"; Text[50]) { }
        field(130; "LinkedIn ID"; Text[100]) { }
        field(131; "Marriage Anniversary Access"; Boolean) { }
        field(132; "Name as per Aadhaar"; Text[250]) { }
        field(133; "Name as per ESIC"; Text[250]) { }
        field(134; "Office Address"; Text[250]) { }
        field(135; "Office Area"; Text[100]) { }
        field(136; "Office City"; Text[100]) { }
        field(137; "Office Country"; Text[100]) { }
        field(138; "Office Region"; Text[100]) { }
        field(139; "Office Location Cost Center"; Text[100]) { }
        field(140; "Office Mobile Country Code"; Text[10]) { }
        field(141; "Office State"; Text[100]) { }
        field(142; "PF Contribution"; Boolean) { }
        field(143; "PF Applicable From"; Date) { }
        field(144; "PF Number"; Text[50]) { }
        field(145; "PF Registration Location"; Text[100]) { }
        field(146; "PF Restricted"; Boolean) { }
        field(147; "PT State"; Text[50]) { }
        field(148; "Primary Mobile Country Code"; Text[10]) { }
        field(149; "Self Service"; Boolean) { }
        field(150; "Restrict Company PF"; Boolean) { }
        field(151; "User Unique ID"; Text[50]) { }
        field(152; "UAN Number"; Text[50]) { }
        field(153; "Actual DOB"; Date) { }
        field(154; "Accommodation Type"; Text[50]) { }
        field(155; "Average KRA Rating"; Decimal) { }
        field(156; "Concern Raised by Employee"; Text[250]) { }
        field(157; "Exit Analyst HR"; Text[250]) { }
        field(158; "Father's Name"; Text[100]) { }
        field(159; "Group HR Head"; Text[250]) { }
        field(160; "Gross Salary"; Decimal) { }
        field(161; "HOD/ZH/FH"; Text[250]) { }
        field(162; "Letter of Concern"; Text[250]) { }
        field(163; "Letter of Concern Detail"; Text[250]) { }
        field(164; "MD/Chairman/Director/Group Ops"; Text[250]) { }
        field(165; "No. of Absent"; Integer) { }
        field(166; "No. of High Negligence"; Integer) { }
        field(167; "No. of Low Negligence"; Integer) { }
        field(168; "No. of Incidents"; Integer) { }
        field(169; "No. of Shabash Cards"; Integer) { }
        field(170; "No. of Tickets"; Integer) { }
        field(171; "PLI Frequency"; Text[50]) { }
        field(172; "PLI"; Text[20]) { }
        field(173; "Shirt Size"; Text[10]) { }
        field(174; "Work from Home Applicability"; Boolean) { }
        field(175; "Work from Home Ops"; Boolean) { }
        field(176; "Current Address"; Text[250]) { }
        field(177; "Current City"; Text[100]) { }
        field(178; "Current PIN Code"; Text[10]) { }
        field(179; "Current State"; Text[100]) { }
        field(180; "Current Country"; Text[100]) { }
        field(181; "Emergency Address"; Text[250]) { }
        field(182; "Office Mobile Access"; Text[30]) { }
        field(183; "Permanent Address"; Text[250]) { }
        field(184; "Permanent PIN Code"; Text[10]) { }
        field(185; "Permanent City"; Text[100]) { }
        field(186; "Permanent Country"; Text[100]) { }
        field(187; "Permanent State"; Text[100]) { }
        field(188; "Personal Email ID"; Text[100]) { }
        field(189; "Personal Mobile Access"; Boolean) { }
        field(190; "Personal Mobile No"; Text[50]) { }
        field(191; "Personal Email ID Access"; Boolean) { }
        field(192; "Office"; Text[50]) { }
        field(193; "Home"; Text[50]) { }
        field(194; "Fax"; Text[50]) { }
        field(195; "Blackberry PIN"; Text[50]) { }
        field(196; "Personal"; Text[50]) { }
        field(197; "Bank Branch"; Text[250]) { }
        field(198; "Bank IFSC"; Text[50]) { }
        field(199; "Aadhaar Number"; Text[50]) { }
        field(200; "EPS Applicability"; Boolean) { }
        field(201; "Designation code"; Code[20]) { }
        field(202; "Designation Name"; Text[250]) { }
        field(203; "Institution Name"; Text[250]) { }
        field(204; "Level of Study"; Text[100]) { }
        field(205; "Education Category"; Text[150]) { }
        field(206; "Gpa Percentage"; Decimal) { }
        field(207; "Course Type"; Text[150]) { }
        field(208; "University"; Text[250]) { }
        field(209; "Completed By To"; Date) { }
        field(210; "Completed by From"; Date) { }
        field(211; "High Edu Qualification"; Text[150]) { }
        field(212; "Field of Study"; Text[100]) { }
        field(213; "Error Message"; Text[1024])
        {
        }
        field(214; "Emp Created"; Boolean) { }
        field(215; "Middle Name"; Text[250])
        {
            trigger OnValidate()
            var
            begin
            end;
        }
    }

    keys
    {
        key(PK; "Employee ID") { Clustered = true; }
    }



    procedure SplitFullName(FullName: Text[100])
    var
        FirstName: Text[50];
        LastName: Text[50];
        SpacePos: Integer;
        SpacePos1: Integer;
        DouleSpace: Integer;
        Threepule: Integer;
    begin

        // Find the position of the first space
        SpacePos := StrPos(FullName, ' ');

        if SpacePos > 0 then begin
            Rec."First Name" := CopyStr(FullName, 1, SpacePos - 1);
            DouleSpace := StrPos(CopyStr(FullName, SpacePos + 1, StrLen(FullName) - 1), ' ');

            if DouleSpace > 0 then begin
                Threepule := StrPos(CopyStr(FullName, DouleSpace + 1, StrLen(FullName) - 1), ' ');
                Rec."Middle Name" := CopyStr(FullName, DouleSpace + 1, Threepule - 1);
                LastName := CopyStr(FullName, DouleSpace + 1, StrLen(FullName));
                Rec."Last Name" := CopyStr(LastName, Threepule + 1);
            end
            else
                Rec."Last Name" := CopyStr(FullName, SpacePos + 1);

        end else begin
            // If no space found, treat the entire name as FirstName
            FirstName := FullName;
            LastName := '';
        end;
    end;

}