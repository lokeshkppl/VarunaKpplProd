codeunit 60018 Employeemastercodeunit
{
    trigger OnRun()
    begin
        SendEmployeeRequestToAPI();
    end;

    procedure SendEmployeeRequestToAPI()
    var
        Client: HttpClient;
        Request: HttpRequestMessage;
        Response: HttpResponseMessage;
        Content: HttpContent;
        JsonBody: JsonObject;
        JsonEmployeeIDs: JsonArray;
        ResponseText: Text;
        APIUrl: Text;
        i: Integer;
        ClientHeader: HttpHeaders;
        ClientContent: HttpContent;
        RecRef: RecordRef;
        JArray: JsonArray;
        jsontext: Text;
        JsonValue: JsonValue;
        JsonToken: JsonToken;
    begin
        GetHashKeyFromAPI();
        GlobalNull.AsValue().SetValueToNull();
        APIUrl := 'https://cafehrvarunagroup.darwinbox.in/masterapi/employee';
        JsonBody.Add('Uid', 'TTEO280S99ERCL');
        JsonBody.Add('datasetKey', '66939868383187ca9508bb13e6abf60d2b5d18abdbe5c7e4f3f9746e4388914c4ac9214ccd5169ad3dbe9c5407d5c6d32eaf40d58acfb352cd490703f12aecbc');
        JsonBody.Add('timestamp', timestamp);
        JsonBody.Add('hash', Hashid);
        // JsonBody.Add('last_modified', '07-07-2025');
        // JArray.Add('00002010');
        // JArray.Add('00000991');
        // JArray.Add('00002586');
        // JArray.Add('00004597');
        // JArray.Add('00001980');
        // Handle employee_ids (null or array)
        // if EmployeeIDs.Count = 0 then
        // JsonBody.Add('employee_ids', '00004845');
        // else begin
        //     foreach var empId in EmployeeIDs do
        //JsonEmployeeIDs.Add(empId);

        JsonBody.Add('employee_ids', GlobalNull);
        // Message(Format(JsonBody));
        // end;

        Client.Clear();
        ClientContent.Clear();
        JsonBody.WriteTo(jsontext);
        ClientContent.WriteFrom(jsontext);

        Message(jsontext);
        ClientHeader.Clear();
        ClientContent.GetHeaders(ClientHeader);
        ClientHeader.Remove('Content-Type');
        ClientHeader.Add('Content-Type', 'application/json');
        Client.Post(APIUrl, ClientContent, Response);

        if Response.Content().ReadAs(ResponseText) and Response.IsSuccessStatusCode then begin
            SaveEmployeeData(ResponseText)
        end else begin

        end;

    end;

    procedure GetHashKeyFromAPI(): Boolean
    var
        Client: HttpClient;
        Response: HttpResponseMessage;
        ResponseContent: Text;
        URL: Text;
        hashobject: JsonObject;
    begin
        Hashid := '';
        URL := 'http://uat.vilbc365vapi.varuna.net/api/ReverseIntegration/generate-hash-key';

        if Client.Get(URL, Response) then begin
            if Response.IsSuccessStatusCode() then begin
                Response.Content().ReadAs(ResponseContent);
                hashobject.ReadFrom(ResponseContent);

                Hashid := GetValue(hashobject, 'hash');
                timestamp := GetValue(hashobject, 'timestamp');
                exit(true);
            end else begin
                Error('API error: %1 - %2', Response.HttpStatusCode(), Response.ReasonPhrase());
            end;
        end else
            Error('Failed to reach the hash key API.');

        exit(false);
    end;


    local procedure SaveEmployeeData(JsonResponse: Text)
    var
        JsonObject: JsonObject;
        EmployeeArray: JsonArray;
        i: Integer;
        EmployeeToken: JsonToken;
        banknamejsonvalue: JsonValue;
        banknametoken: JsonToken;
        Employee: Record Stg_Vil_Employee_Master;
        TempText: Text;
        IsInsertRecord: Boolean;
        Index: Integer;
        Index2: Integer;
        EmployeeObj: JsonObject;
        checkinaccess: Text;
        mobileaccess: Text;
        escic: Text;
        EducationDetailsArray: JsonArray;
        EducationToken: JsonToken;
        EducationObj: JsonObject;
        InstitutionName: Text;
        LevelOfStudy: Text;
        fieldofstudy: Text;
        educationcat: Text;
        coursetype: Text;
        university: Text;
        completedfrom: Text;
        completedTo: Text;
        higheduqualification: Text;
        FieldToken: JsonToken;
        epsapplicable: Text;
        pfrestricted: Text;
        selfservice: Text;
        restrictedcomppf: Text;
        officemobileaccess: Text;
        personalmobileaccess: Text;
        personalemailidaccess: Text;
        probationperiod: Text;
        pfcontribution: Text;
        Noofabsent: Text;
        noofhighnegle: Text;
        nooflownegle: Text;
        noofincident: Text;
        noofshabashcards: Text;
        nooftickets: Text;
        bankbranchtoken: JsonToken;
        bankifctoken: JsonToken;
        gpapercent: text;
        gpapercentdecimal: Decimal;
        PLI: Text;
        // DimensionValue: Record "Dimension Value";
        EmployeeBase: Record Employee;
    begin
        if not JsonObject.ReadFrom(JsonResponse) then
            Error('Invalid JSON');
        if JsonObject.Get('employee_data', EmployeeToken) then begin
            if EmployeeToken.IsArray then begin
                EmployeeArray := EmployeeToken.AsArray();
                i := EmployeeArray.Count();
                for Index := 0 to EmployeeArray.Count() - 1 do begin
                    EmployeeArray.Get(Index, EmployeeToken);
                    if EmployeeToken.IsObject then begin
                        EmployeeObj := EmployeeToken.AsObject();
                        if not Employee.Get(GetValue(EmployeeObj, 'employee_id')) then begin
                            Employee.Init();
                            Employee."Employee ID" := GetValue(EmployeeObj, 'employee_id');
                            IsInsertRecord := true;
                        end else
                            IsInsertRecord := false;
                        // if GetValue(EmployeeObj, 'employee_id') = '00004845' then
                        //     Message('FIND');
                        Employee.Validate("Full Name", GetValue(EmployeeObj, 'full_name'));
                        Employee."Company Email ID" := GetValue(EmployeeObj, 'company_email_id');
                        Employee."Office Mobile No" := GetValue(EmployeeObj, 'office_mobile_no');
                        Employee."Primary Mobile Number" := GetValue(EmployeeObj, 'primary_mobile_number');
                        Employee.Band := GetValue(EmployeeObj, 'band');
                        Employee."Job Level" := GetValue(EmployeeObj, 'job_level');
                        Employee."Job Level Code" := GetValue(EmployeeObj, 'job_level_code');
                        Employee."Department Name" := GetValue(EmployeeObj, 'department_name');
                        Employee."Departments Hierarchy" := GetValue(EmployeeObj, 'departments_hierarchy');
                        Employee."Department Code" := GetValue(EmployeeObj, 'department_code');
                        Employee."Designation Name" := GetValue(EmployeeObj, 'designation_name');
                        Employee."Department Code" := GetValue(EmployeeObj, 'designation_code');
                        Employee."Group Company Code" := GetValue(EmployeeObj, 'group_company_code');
                        Employee."Office Location" := GetValue(EmployeeObj, 'office_location');
                        Employee."Work Area Code" := GetValue(EmployeeObj, 'work_area_code');
                        Employee."HOD Employee ID" := GetValue(EmployeeObj, 'hod_employee_id');
                        Employee."Direct Manager Employee ID" := GetValue(EmployeeObj, 'direct_manager_employee_id');

                        if EmployeeObj.Get('bank_name', banknametoken) then begin
                            if banknametoken.AsValue().IsNull then
                                Employee."Bank Name" := '' else
                                Employee."Bank Name" := GetValue(EmployeeObj, 'bank_name');
                        end;

                        Employee."Bank Account" := GetValue(EmployeeObj, 'bank_account');

                        if EmployeeObj.Get('bank_pan', banknametoken) then begin
                            if banknametoken.AsValue().IsNull then
                                Employee."Bank PAN"  := '' else
                                Employee."Bank PAN"  := GetValue(EmployeeObj, 'bank_pan');
                        end;
                        // Employee."Bank PAN" := GetValue(EmployeeObj, 'bank_pan');
                        Evaluate(Employee."Date of Exit", GetValue(EmployeeObj, 'date_of_exit'));
                        Employee."Separation Status" := GetValue(EmployeeObj, 'separation_status');
                        Employee."Admin Deactivate Reason" := GetValue(EmployeeObj, 'admin_deactivate_reason');
                        Employee."Admin Deactivation Type" := GetValue(EmployeeObj, 'admin_deactivation_type');
                        Employee."Business Unit" := GetValue(EmployeeObj, 'business_unit');
                        Employee."Business Unit Cost Center" := GetValue(EmployeeObj, 'business_unit_cost_center');
                        if (GetValue(EmployeeObj, 'ctc') <> 'N.A.') and (GetValue(EmployeeObj, 'ctc') <> 'NA') then
                            Evaluate(Employee.CTC, GetValue(EmployeeObj, 'ctc'));

                        checkinaccess := GetValue(EmployeeObj, 'checkin_access');
                        if checkinaccess = 'No' then
                            Employee."Check-in Access" := false
                        else
                            Employee."Check-in Access" := true;
                        Employee."Cost Center ID" := GetValue(EmployeeObj, 'cost_center_id');
                        Employee."Cost Center Name" := GetValue(EmployeeObj, 'cost_center_name');
                        Evaluate(Employee."Date of Activation", GetValue(EmployeeObj, 'date_of_activation'));
                        Evaluate(Employee."Date of Joining", GetValue(EmployeeObj, 'date_of_joining'));
                        Employee.Department := GetValue(EmployeeObj, 'department');
                        Employee.Designation := GetValue(EmployeeObj, 'designation');
                        Evaluate(Employee."Designation Effective From", GetValue(EmployeeObj, 'designation_effective_from'));
                        Employee."Direct Manager" := GetValue(EmployeeObj, 'direct_manager');
                        Employee."Direct Manager Name" := GetValue(EmployeeObj, 'direct_manager_name');

                        Employee.Division := GetValue(EmployeeObj, 'division');
                        Employee."Dotted Line Manager" := GetValue(EmployeeObj, 'dotted_line_manager');
                        Employee."Dotted Line Manager Email" := GetValue(EmployeeObj, 'dotted_line_manager_email');
                        Employee."Dotted Line Manager Emp ID" := GetValue(EmployeeObj, 'dotted_line_manager_employee_id');
                        Employee."Dotted Line Manager Name" := GetValue(EmployeeObj, 'dotted_line_manager_name');
                        Employee."Functional Head" := GetValue(EmployeeObj, 'functional_head');
                        Employee."Group Company" := GetValue(EmployeeObj, 'group_company');
                        Employee.HOD := GetValue(EmployeeObj, 'hod');
                        Employee."HRBP Employee ID" := GetValue(EmployeeObj, 'hrbp_employee_id');
                        mobileaccess := GetValue(EmployeeObj, 'mobile_access');
                        if mobileaccess = 'No' then
                            Employee."Mobile Access" := false
                        else
                            Employee."Mobile Access" := true;
                        probationperiod := GetValue(EmployeeObj, 'probation_period');
                        if probationperiod = '' then
                            Employee."Probation Period" := ''
                        else
                            Evaluate(Employee."Probation Period", GetValue(EmployeeObj, 'probation_period'));
                        Employee."Termination Comment" := GetValue(EmployeeObj, 'termination_comment');
                        Evaluate(Employee."Variable Pay", GetValue(EmployeeObj, 'variable_pay'));
                        Employee."Candidate ID" := GetValue(EmployeeObj, 'candidate_id');
                        Employee."Center Type" := GetValue(EmployeeObj, 'center_type');
                        Evaluate(Employee."Date of Birth", GetValue(EmployeeObj, 'date_of_birth'));
                        Evaluate(Employee."Date of Resignation", GetValue(EmployeeObj, 'date_of_resignation'));
                        escic := GetValue(EmployeeObj, 'esic_applicable');
                        if escic = 'No' then
                            Employee."ESIC Applicable" := false
                        else
                            Employee."ESIC Applicable" := true;
                        Employee."ESIC Number" := GetValue(EmployeeObj, 'esic_number');

                        // if EmployeeObj.Get('education_details', EducationToken) then begin
                        //     if EducationToken.IsArray then begin
                        //         EducationDetailsArray := EducationToken.AsArray();

                        //         // Optional: Check if it’s not empty or not just "N.A"
                        //         for Index2 := 0 to EducationDetailsArray.Count() - 1 do begin
                        //             EducationDetailsArray.Get(Index2, EducationToken);
                        //             if EducationToken.IsObject then begin
                        //                 EducationObj := EducationToken.AsObject();
                        //                 Clear(RecEducation);
                        //                 RecEducation.Init();
                        //                 RecEducation."Employye ID" := GetValue(EmployeeObj, 'employee_id');
                        //                 if EducationObj.Get('level_of_study', FieldToken) then begin
                        //                     LevelOfStudy := FieldToken.AsValue().AsText();
                        //                     if (LevelOfStudy <> '10th\/SSC\/Matriculation') and (LevelOfStudy <> '12th\/HSC\/Intermediate') then
                        //                         RecEducation."Education Code" := 'High Education';
                        //                     if LevelOfStudy = '10th\/SSC\/Matriculation' then
                        //                         RecEducation."Education Code" := 'Matriculation';
                        //                     if LevelOfStudy = '12th\/HSC\/Intermediate' then
                        //                         RecEducation."Education Code" := 'Intermediate';
                        //                 end;

                        //                 if EducationObj.Get('institution_name', FieldToken) then begin
                        //                     InstitutionName := FieldToken.AsValue().AsText();
                        //                     if InstitutionName <> 'N.A' then
                        //                         RecEducation."Institution Name" := InstitutionName;
                        //                 end;
                        //                 //  else begin
                        //                 //     InstitutionName := 'N.A';
                        //                 //     RecEducation."Institution Name" := '';
                        //                 // end;

                        //                 if EducationObj.Get('level_of_study', FieldToken) then begin
                        //                     LevelOfStudy := FieldToken.AsValue().AsText();
                        //                     if fieldofstudy <> 'N.A' then
                        //                         RecEducation."Level of Study" := LevelOfStudy;
                        //                 end;
                        //                 // else begin
                        //                 //     LevelOfStudy := 'N.A';
                        //                 //     RecEducation."Level of Study" := LevelOfStudy;
                        //                 // end;

                        //                 if EducationObj.Get('field_of_study', FieldToken) then begin
                        //                     fieldofstudy := FieldToken.AsValue().AsText();
                        //                     if fieldofstudy <> 'N.A' then
                        //                         RecEducation."Field of Study" := fieldofstudy;
                        //                 end;
                        //                 // else begin
                        //                 //     fieldofstudy := 'N.A';
                        //                 //     RecEducation."Field of Study" := fieldofstudy;
                        //                 // end;

                        //                 if EducationObj.Get('education_category', FieldToken) then begin
                        //                     educationcat := FieldToken.AsValue().AsText();
                        //                     if coursetype <> 'N.A' then
                        //                         RecEducation."Education Category" := educationcat;
                        //                 end;
                        //                 // else begin
                        //                 //     educationcat := 'N.A';
                        //                 //     RecEducation."Education Category" := educationcat;
                        //                 // end;

                        //                 if EducationObj.Get('gpa_percentage', FieldToken) then begin
                        //                     // if FieldToken.AsValue().AsText() <> 'N.A' then begin
                        //                     // gpapercentdecimal := FieldToken.AsValue().AsDecimal();
                        //                     RecEducation."Gpa Percentage" := FieldToken.AsValue().AsText();
                        //                     // end;

                        //                 end;
                        //             end;


                        //             if EducationObj.Get('course_type', FieldToken) then begin
                        //                 coursetype := FieldToken.AsValue().AsText();
                        //                 if coursetype <> 'N.A' then
                        //                     RecEducation."Course Type" := coursetype;
                        //             end;
                        //             // else begin
                        //             //     coursetype := 'N.A';
                        //             //     RecEducation."Course Type" := coursetype;
                        //             // end;

                        //             if EducationObj.Get('university', FieldToken) then begin
                        //                 university := FieldToken.AsValue().AsText();
                        //                 if university <> 'N.A' then
                        //                     RecEducation.University := university;
                        //             end;
                        //             // else begin
                        //             //     university := 'N.A';
                        //             //     RecEducation.University := university;
                        //             // end;

                        //             if EducationObj.Get('completed_by_from', FieldToken) then begin
                        //                 completedfrom := FieldToken.AsValue().AsText();
                        //                 if completedfrom <> 'N.A' then
                        //                     Evaluate(RecEducation."Completed by From", completedfrom);
                        //             end;

                        //             if EducationObj.Get('completed_by_to', FieldToken) then begin
                        //                 completedTo := FieldToken.AsValue().AsText();
                        //                 if completedTo <> 'N.A' then
                        //                     Evaluate(RecEducation."Completed By To", completedTo);
                        //             end;

                        //             if EducationObj.Get('high_edu_qualification', FieldToken) then begin
                        //                 higheduqualification := FieldToken.AsValue().AsText();
                        //                 if higheduqualification <> 'N.A' then
                        //                     RecEducation."High Edu Qualification" := higheduqualification;
                        //                 // end else begin
                        //                 //     higheduqualification := 'N.A';
                        //                 //     RecEducation."High Edu Qualification" := higheduqualification;
                        //             end;
                        //             RecEducation.Insert(true);
                        //         end;
                        //     end;
                        // end;

                        Employee."Emergency Contact Number" := GetValue(EmployeeObj, 'emergency_contact_number');
                        Employee."Emergency Contact Person" := GetValue(EmployeeObj, 'emergency_contact_person');
                        Employee."Emergency Contact Relation" := GetValue(EmployeeObj, 'emergency_contact_relation');
                        Employee."Emergency Contact Country Code" := GetValue(EmployeeObj, 'emergency_contact_country_code');
                        epsapplicable := GetValue(EmployeeObj, 'eps_applicability');
                        if epsapplicable = 'Yes' then
                            Employee."EPS Applicability" := true
                        else
                            Employee."EPS Applicability" := false;
                        Employee.Gender := GetValue(EmployeeObj, 'gender');
                        Employee."Last Name" := GetValue(EmployeeObj, 'last_name');
                        Employee."Location Type" := GetValue(EmployeeObj, 'location_type');
                        pfcontribution := GetValue(EmployeeObj, 'pf_contribution');
                        if pfcontribution = 'No' then
                            Employee."PF Contribution" := false
                        else
                            Employee."PF Contribution" := true;
                        Evaluate(Employee."PF Applicable From", GetValue(EmployeeObj, 'pf_applicable_from'));
                        Employee."PF Number" := GetValue(EmployeeObj, 'pf_number');
                        pfrestricted := GetValue(EmployeeObj, 'pf_restricted');
                        if pfrestricted = 'Yes' then
                            Employee."PF Restricted" := true
                        else
                            Employee."PF Restricted" := false;

                        Employee."PT State" := GetValue(EmployeeObj, 'pt_state');

                        selfservice := GetValue(EmployeeObj, 'self_service');
                        if selfservice = 'Yes' then
                            Employee."Self Service" := true
                        else
                            Employee."Self Service" := false;
                        restrictedcomppf := GetValue(EmployeeObj, 'restrict_company_pf');
                        if restrictedcomppf = 'Yes' then
                            Employee."Restrict Company PF" := true
                        else
                            Employee."Restrict Company PF" := false;

                        Employee."UAN Number" := GetValue(EmployeeObj, 'uan_number');
                        Employee."Accommodation Type" := GetValue(EmployeeObj, 'accommodation_type');
                        // Employee.HOD := GetValue(EmployeeObj, 'father's_name');
                        if GetValue(EmployeeObj, 'gross_sal') <> 'test' then
                            Evaluate(Employee."Gross Salary", GetValue(EmployeeObj, 'gross_sal'));
                        Employee."HOD/ZH/FH" := GetValue(EmployeeObj, 'hod\/_zh\/_fh');
                        Noofabsent := GetValue(EmployeeObj, 'no_of_absent');
                        if Noofabsent = '' then
                            Employee."No. of Absent" := 0
                        else
                            Evaluate(Employee."No. of Absent", GetValue(EmployeeObj, 'no_of_absent'));
                        noofhighnegle := GetValue(EmployeeObj, 'no_of_high_negligence');
                        if noofhighnegle = '' then
                            Employee."No. of High Negligence" := 0
                        else
                            Evaluate(Employee."No. of High Negligence", GetValue(EmployeeObj, 'no_of_high_negligence'));
                        nooflownegle := GetValue(EmployeeObj, 'no_of_low_negligence');
                        if nooflownegle = '' then
                            Employee."No. of Low Negligence" := 0
                        else
                            Evaluate(Employee."No. of Low Negligence", GetValue(EmployeeObj, 'no_of_low_negligence'));
                        noofincident := GetValue(EmployeeObj, 'no_of_incidents');
                        if noofincident = '' then
                            Employee."No. of Incidents" := 0
                        else
                            Evaluate(Employee."No. of Incidents", GetValue(EmployeeObj, 'no_of_incidents'));
                        noofshabashcards := GetValue(EmployeeObj, 'no_of_shabash_cards');
                        if noofshabashcards = '' then
                            Employee."No. of Shabash Cards" := 0
                        else
                            Evaluate(Employee."No. of Shabash Cards", GetValue(EmployeeObj, 'no_of_shabash_cards'));
                        nooftickets := GetValue(EmployeeObj, 'no_of_tickets');
                        if nooftickets = '' then
                            Employee."No. of Tickets" := 0
                        else
                            Evaluate(Employee."No. of Tickets", GetValue(EmployeeObj, 'no_of_tickets'));
                        Employee."PLI Frequency" := GetValue(EmployeeObj, 'pli_frequency');
                        PLI := GetValue(EmployeeObj, 'pli');
                        if PLI <> '' then
                            Evaluate(Employee.PLI, GetValue(EmployeeObj, 'pli'));
                        if StrLen(GetValue(EmployeeObj, 'current_address')) > 250 then
                            Employee."Current Address" := CopyStr(GetValue(EmployeeObj, 'current_address'), 1, 250) else
                            Employee."Current Address" := GetValue(EmployeeObj, 'current_address');
                        Employee."Current City" := GetValue(EmployeeObj, 'current_city');
                        Employee."Current PIN Code" := GetValue(EmployeeObj, 'current_pin_code');
                        Employee."Current State" := GetValue(EmployeeObj, 'current_state');
                        Employee."Current Country" := GetValue(EmployeeObj, 'current_country');
                        if StrLen(GetValue(EmployeeObj, 'emergency_address')) > 250 then
                            Employee."Emergency Address" := CopyStr(GetValue(EmployeeObj, 'emergency_address'), 1, 250) else
                            Employee."Emergency Address" := GetValue(EmployeeObj, 'emergency_address');
                        officemobileaccess := GetValue(EmployeeObj, 'office_mobile_access');
                        Employee."Office Mobile Access" := GetValue(EmployeeObj, 'office_mobile_access');
                        if StrLen(GetValue(EmployeeObj, 'permanent_address')) > 250 then
                            Employee."Permanent Address" := CopyStr(GetValue(EmployeeObj, 'permanent_address'), 1, 250) else
                            Employee."Permanent Address" := GetValue(EmployeeObj, 'permanent_address');
                        if StrLen(GetValue(EmployeeObj, 'permanent_pin_code')) > 10 then
                            Employee."Permanent PIN Code" := CopyStr(GetValue(EmployeeObj, 'permanent_pin_code'), 1, 10) else
                            Employee."Permanent PIN Code" := GetValue(EmployeeObj, 'permanent_pin_code');
                        Employee."Permanent City" := GetValue(EmployeeObj, 'permanent_city');
                        Employee."Permanent Country" := GetValue(EmployeeObj, 'permanent_country');
                        Employee."Permanent State" := GetValue(EmployeeObj, 'permanent_state');
                        Employee."Personal Email ID" := GetValue(EmployeeObj, 'personal_email_id');

                        personalmobileaccess := GetValue(EmployeeObj, 'personal_mobile_access');
                        if personalmobileaccess = 'Yes' then
                            Employee."Personal Mobile Access" := true
                        else
                            Employee."Personal Mobile Access" := false;
                        Employee."Personal Mobile No" := GetValue(EmployeeObj, 'personal_mobile_no');

                        personalemailidaccess := GetValue(EmployeeObj, 'personal_email_id_access');
                        if personalemailidaccess = 'Yes' then
                            Employee."Personal Email ID Access" := true
                        else
                            Employee."Personal Email ID Access" := false;
                        Employee.Office := GetValue(EmployeeObj, 'office');
                        Employee.Home := GetValue(EmployeeObj, 'home');
                        Employee.Personal := GetValue(EmployeeObj, 'personal');
                        if EmployeeObj.Get('bank_branch', bankbranchtoken) then begin
                            if bankbranchtoken.AsValue().IsNull then
                                Employee."Bank Branch" := '';
                        end;
                        if EmployeeObj.Get('bank_branch', bankifctoken) then begin
                            if bankifctoken.AsValue().IsNull then
                                Employee."Bank IFSC" := '';
                        end;
                        Employee."Emp Created" := false;
                        Employee."Error Message" := '';
                        Employee."Aadhaar Number" := GetValue(EmployeeObj, 'aadhaar_number');
                        if IsInsertRecord then
                            Employee.Insert()
                        else
                            if Employee."Employee ID" <> '' then
                                Employee.Modify();
                    end;
                    Commit();

                end;
            end;

        end;
    end;

    // local procedure GetNextSrNo(): Integer
    // var
    //     EmployeeRec: Record Stg_Vil_Employee_Master;
    // begin
    //     if EmployeeRec.FindLast() then
    //         exit(EmployeeRec."Sr. No." + 1)
    //     else
    //         exit(1);
    // end;


    local procedure GetValue(JsonObj: JsonObject; FieldName: Text): Text
    var
        Token: JsonToken;
    begin
        if JsonObj.Get(FieldName, Token) then
            exit(Token.AsValue().AsText())
        else
            exit('');
    end;




    // local procedure SaveResponseJson(RecRef: RecordRef; JsonText: Text[100000])
    // var
    //     JObject: JsonObject;
    //     JArray: JsonArray;
    //     JToken: JsonToken;
    //     EmpObject: JsonObject;
    //     //EmpRec: Record EmployeeData;
    //     DateTemp: Date;
    //     EmployeeRec: Record Stg_Vil_Employee_Master;
    // begin
    //     JsonObjects.ReadFrom(JsonText);

    //     if JsonObject.Get('employee_data', JsonTokenValue) then begin

    // if JsonObjects.Get('employee_data', JArray) then begin
    //     for i := 0 to JArray.Count() - 1 do begin
    //         JArray.Get(i, JToken);

    //         JObject := JToken.AsObject();
    //         EmployeeRec.Init();
    //     EmployeeRec."Employee ID" := GetJsonTextValue(JObject, 'employee_id');
    //     EmployeeRec."Full Name" := GetJsonTextValue(JObject, 'full_name');
    //     end;
    // end;
    // end;
    // end;

    var
        myInt: Integer;
        Hashid: Text;
        timestamp: Text;
        globalnull: JsonToken;
        RecEducation: Record educationdetailsemployee;
}