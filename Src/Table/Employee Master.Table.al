table 50031 "Employee Master"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer) { }
        field(2; "Employee Code"; Text[50]) { }
        field(3; "Employee Name"; Text[250]) { }
        field(4; "Employee Bank Name"; Text[250]) { }
        field(5; "Employee Grade"; Text[50]) { }
        field(6; "Job Level"; Text[50]) { }
        field(7; "Job Level Code"; Text[50]) { }
        field(8; "Role Name"; Text[250]) { }
        field(9; "Role Code"; Text[50]) { }
        field(10; "Bank Account"; Text[50]) { }
        field(11; "Company E-mail ID"; Text[100]) { }
        field(12; "Separate Status"; Boolean) { }
        field(13; "Departments"; Text[250]) { }
        field(14; "HOD Emp Code"; Text[50]) { }
        field(15; "Group Company Code"; Text[50]) { }
        field(16; "Department Code"; Text[50]) { }
        field(17; "Work Area Code"; Text[50]) { }
        field(18; "Date of Exit"; Date) { }
        field(19; "Office Mob No."; Text[20]) { }
        field(20; "Primary Mob No."; Text[20]) { }
        field(21; "PAN No."; Text[20]) { }
        field(22; "Direct Manager Emp ID"; Text[50]) { }
        field(23; "Department Hierarchy"; Text[250]) { }
        field(24; "Department Name"; Text[250]) { }
        field(25; "Off Location"; Text[250]) { }
        field(26; "Band"; Text[50]) { }
        field(27; "Entry Date"; Date) { }
        field(28; "Updated Date"; Date) { }
        field(29; "Employee Status"; Boolean) { }
        field(30; "Deactivate Reason"; Text[250]) { }
        field(31; "Deactivation Type"; Text[50]) { }
        field(32; "Attendance Policy"; Text[250]) { }
        field(33; "Business Unit"; Text[250]) { }
        field(34; "Business Unit Cost Centre"; Text[250]) { }
        field(35; "CTC"; Decimal) { }
        field(36; "CTC in Base Currency"; Decimal) { }
        field(37; "Check in Access"; Boolean) { }
        field(38; "Cost Centre"; Text[250]) { }
        field(39; "Cost Centre ID"; Text[50]) { }
        field(40; "Cost Centre Name"; Text[250]) { }
        field(41; "Date of Deactivation"; Date) { }
        field(42; "Department"; Text[250]) { }
        field(43; "Department Cost Centre"; Text[250]) { }
        field(44; "Department Cost Center"; Text[250]) { }
        field(45; "Departments Hierarchy with Codes"; Text[250]) { }
        field(46; "Designation"; Text[250]) { }
        field(47; "Designation Alias"; Text[250]) { }
        field(48; "Designation Effective From"; Date) { }
        field(49; "Direct Manager"; Text[250]) { }
        field(50; "Direct Manager Position ID"; Text[50]) { }
        field(51; "Direct Manager Email"; Text[100]) { }
        field(52; "Direct Manager Name"; Text[250]) { }
        field(53; "Division"; Text[250]) { }
        field(54; "Direct Reportees Employee ID"; Text[250]) { }
        field(55; "Do Not Hire"; Boolean) { }
        field(56; "Do Not Hire Comment"; Text[250]) { }
        field(57; "Dotted Line Manager"; Text[250]) { }
        field(58; "Dotted Line Manager Email"; Text[100]) { }
        field(59; "Dotted Line Manager Employee ID"; Text[50]) { }
        field(60; "Dotted Line Manager Name"; Text[250]) { }
        field(61; "Functional Area"; Text[250]) { }
        field(62; "Functional Area Code"; Text[50]) { }
        field(63; "Functional Area Cost Center"; Text[250]) { }
        field(64; "Functional Head"; Text[250]) { }
        field(65; "Group Company"; Text[250]) { }
        field(66; "HOD"; Text[250]) { }
        field(67; "HOD Email ID"; Text[100]) { }
        field(211; "HOD Employee ID"; Text[50]) { }
        field(68; "HRBP Email ID"; Text[100]) { }
        field(69; "HRBP Employee ID"; Text[50]) { }
        field(70; "HRBP Name"; Text[250]) { }
        field(71; "Is On Notice Period"; Boolean) { }
        field(72; "Mobile Access"; Boolean) { }
        field(73; "Notice Period Assigned"; Integer) { }
        field(74; "PMS Active Goal Plan"; Text[100]) { }
        field(75; "Notice Period Start Date"; Date) { }
        field(76; "Pending Employees"; Integer) { }
        field(77; "Performance Designation Department"; Text[250]) { }
        field(78; "Performance Manager"; Text[250]) { }
        field(79; "Probation Period"; Integer) { }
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
        field(91; "Variable Pay with Name in Base Currency"; Text[250]) { }
        field(92; "Absconding From Date"; Date) { }
        field(93; "Anniversary Date"; Date) { }
        field(94; "Base Office Location"; Text[250]) { }
        field(95; "Blood Group"; Text[10]) { }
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
        field(107; "Emergency Contact Number"; Text[20]) { }
        field(108; "Emergency Contact Person"; Text[100]) { }
        field(109; "Emergency Contact Relation"; Text[50]) { }
        field(110; "Emergency Contact Country Code"; Text[10]) { }
        field(111; "Existing Member of EPS"; Boolean) { }
        field(112; "Facebook ID"; Text[100]) { }
        field(113; "First Name"; Text[50]) { }
        field(114; "Gender"; Option)
        {
            OptionMembers = Male,Female,Other;
        }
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
        field(128; "Last Name"; Text[50]) { }
        field(129; "Location Type"; Text[50]) { }
        field(130; "LinkedIn ID"; Text[100]) { }
        field(131; "Marriage Anniversary Access"; Boolean) { }
        field(132; "Name as Per Aadhaar"; Text[100]) { }
        field(133; "Name as Per ESIC"; Text[100]) { }
        field(134; "Office Address"; Text[250]) { }
        field(135; "Office Area"; Text[50]) { }
        field(136; "Office City"; Text[50]) { }
        field(137; "Office Country"; Text[50]) { }
        field(138; "Office Region"; Text[50]) { }
        field(139; "Office Location Cost Center"; Text[250]) { }
        field(140; "Office Mobile Country Code"; Text[10]) { }
        field(141; "Office State"; Text[50]) { }
        field(142; "PF Contribution"; Decimal) { }
        field(143; "PF Applicable From"; Date) { }
        field(144; "PF Number"; Text[50]) { }
        field(145; "PF Registration Location"; Text[50]) { }
        field(146; "PF Restricted"; Boolean) { }
        field(147; "PT State"; Text[50]) { }
        field(148; "Primary Mobile Country Code"; Text[10]) { }
        field(149; "Self Service"; Boolean) { }
        field(150; "Restrict Company PF"; Boolean) { }
        field(151; "User Unique ID"; Text[50]) { }
        field(152; "UAN Number"; Text[50]) { }
        field(153; "Actual DOB"; Date) { }
        field(154; "Accommodation Type"; Text[50]) { }
        field(155; "Avg KRA Rating"; Decimal) { }
        field(156; "Concern Raised by Employee"; Boolean) { }
        field(157; "Exit Analyst HR"; Text[250]) { }
        field(158; "Father's Name"; Text[100]) { }
        field(159; "Group HR Head"; Text[250]) { }
        field(160; "Gross Salary"; Decimal) { }
        field(161; "HOD/ZH/FH"; Text[250]) { }
        field(162; "Letter of Concern"; Boolean) { }
        field(163; "Letter of Concern Detail"; Text[250]) { }
        field(164; "MD/Chairman/Director/Group Ops"; Text[250]) { }
        field(165; "No. of Absent"; Integer) { }
        field(166; "No. of High Negligence"; Integer) { }
        field(167; "No. of Low Negligence"; Integer) { }
        field(168; "No. of Incidents"; Integer) { }
        field(169; "No. of Shabash Cards"; Integer) { }
        field(170; "No. of Tickets"; Integer) { }
        field(171; "PLI Frequency"; Text[50]) { }
        field(172; "PLI"; Decimal) { }
        field(173; "Shirt Size"; Text[10]) { }
        field(174; "Work from Home Applicability"; Boolean) { }
        field(175; "Work from Home Ops"; Boolean) { }
        field(176; "Current Address"; Text[250]) { }
        field(177; "Current City"; Text[50]) { }
        field(178; "Current Pin Code"; Text[10]) { }
        field(179; "Current State"; Text[50]) { }
        field(180; "Current Country"; Text[50]) { }
        field(181; "Emergency Address"; Text[250]) { }
        field(182; "Office Mobile Access"; Boolean) { }
        field(183; "Permanent Address"; Text[250]) { }
        field(184; "Permanent Pin Code"; Text[10]) { }
        field(185; "Permanent City"; Text[50]) { }
        field(186; "Permanent Country"; Text[50]) { }
        field(187; "Permanent State"; Text[50]) { }
        field(188; "Personal Email ID"; Text[100]) { }
        field(189; "Personal Mobile Access"; Boolean) { }
        field(190; "Personal Mobile No"; Text[20]) { }
        field(191; "Personal Email ID Access"; Boolean) { }
        field(192; "Office"; Text[250]) { }
        field(193; "Home"; Text[250]) { }
        field(194; "Fax"; Text[50]) { }
        field(195; "Blackberry Pin"; Text[50]) { }
        field(196; "Personal"; Text[250]) { }
        field(197; "Bank Branch"; Text[100]) { }
        field(198; "Bank IFSC"; Text[20]) { }
        field(199; "Aadhaar Number"; Text[20]) { }
        field(200; "EPS Applicability"; Boolean) { }
        field(201; "Active"; Boolean) { }
    }

    keys
    {
        key(PK; "Entry No.", "Employee Code") { Clustered = true; }
    }
}