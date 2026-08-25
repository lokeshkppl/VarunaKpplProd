codeunit 50001 "Darwin Salary Data Process"
{
    trigger OnRun()
    begin

    end;

    var
        myInt: Integer;
        Hashid: Text;
        timestamp: Text;
        globalnull: JsonToken;
        EmployeeID: Code[20];

    procedure SendDarwinSalaryRequestToAPI()
    var
        myInt: Integer;
        APIUrl: Text;
        JsonBody: JsonObject;
        Client: HttpClient;
        ClientContent: HttpContent;
        jsontext: Text;
        ClientHeader: HttpHeaders;
        Response: HttpResponseMessage;
        ResponseText: Text;
        JArray: JsonArray;
    begin
        Clear(Client);
        Clear(ClientContent);
        Clear(Response);
        Clear(JsonBody);
        Clear(JArray);
        // EmployeeID := EmpCode;
        GetHashKeyFromAPI();
        // GlobalNull.AsValue().SetValueToNull();
        APIUrl := 'https://cafehrvarunagroup.darwinbox.in/payrollapi/getSalaryRegister';
        JsonBody.Add('Uid', 'TTEO280S99ERCL');
        JsonBody.Add('datasetKey', '66939868383187ca9508bb13e6abf60d2b5d18abdbe5c7e4f3f9746e4388914c4ac9214ccd5169ad3dbe9c5407d5c6d32eaf40d58acfb352cd490703f12aecbc');
        JsonBody.Add('timestamp', timestamp);
        JsonBody.Add('hash', Hashid);
        JsonBody.Add('for_month', '2025-11');
        // JArray.Add('00002556');
        // JsonBody.Add('employee_ids', JArray);

        Client.Clear();
        ClientContent.Clear();
        JsonBody.WriteTo(jsontext);
        ClientContent.WriteFrom(jsontext);

        // Message(jsontext);
        ClientHeader.Clear();
        ClientContent.GetHeaders(ClientHeader);
        ClientHeader.Remove('Content-Type');
        ClientHeader.Add('Content-Type', 'application/json');
        Client.Post(APIUrl, ClientContent, Response);
        if Response.Content().ReadAs(ResponseText) and Response.IsSuccessStatusCode then
            SaveSalaryData(ResponseText)
        else
            Error('Failed to response %1', Response.HttpStatusCode);

    end;

    local procedure SaveSalaryData(ResponseText: Text)
    var
        JsonObject: JsonObject;
        RegisterToken: JsonToken;
        RegisterArray: JsonArray;
        RegisterObj: JsonObject;
        jsonText: Text;
        JsonObj: JsonObject;
        EmpObj: JsonObject;
        JsonArray: JsonArray;
        EmpObject: JsonObject;
        EmpToken: JsonToken;
        Index: Text;
        SalaryToken: JsonToken;
        SalaryObj: JsonObject;
        EmployeeList: List of [Text];
    begin
        Clear(JsonObject);
        Clear(RegisterToken);
        Clear(RegisterArray);
        Clear(RegisterObj);
        Clear(jsonText);
        Clear(JsonObj);
        Clear(EmpObj);
        Clear(JsonArray);
        Clear(EmpObject);
        Clear(EmpToken);
        if not JsonObject.ReadFrom(ResponseText) then
            Error('Invalid Json');

        if JsonObject.Get('register', RegisterToken) then begin
            if RegisterToken.IsObject then begin
                RegisterObj := RegisterToken.AsObject();
                EmployeeList := RegisterObj.Keys;
                foreach index in EmployeeList do begin
                    if RegisterObj.Get(index, RegisterToken) then begin
                        RegisterObj.WriteTo(jsonText);
                        EmpObject.ReadFrom(jsonText);

                        EmpObject.Get(index, EmpToken);
                        if EmpToken.IsArray then begin
                            JsonArray := RegisterToken.AsArray();
                            WriteSalaryRecord(JsonArray);
                            Commit();
                        end;
                    end;
                end;
            end
        end else
            Error('Something went wrong');
    end;


    local procedure WriteSalaryRecord(JsonArray: JsonArray)
    var
        myInt: Integer;
        Stg_Vil_Mst_Darwin: Record Stg_Vil_Mst_Darwin;
        Jtoken: JsonToken;
        EmpCode: Code[20];
        ForMonthYYMM: Text;
        ISInsert: Boolean;
    begin
        Clear(Jtoken);
        JsonArray.Get(176, Jtoken);
        ForMonthYYMM := Jtoken.AsValue().AsText();
        JsonArray.Get(0, Jtoken);
        EmpCode := Jtoken.AsValue().AsText();
        if not Stg_Vil_Mst_Darwin.Get(EmpCode, ForMonthYYMM) then begin
            Stg_Vil_Mst_Darwin.Init();
            Stg_Vil_Mst_Darwin."Employee Code" := Jtoken.AsValue().AsText();
            Stg_Vil_Mst_Darwin."For Month (YYYY-MM)" := ForMonthYYMM;
            ISInsert := true;
        end;

        JsonArray.Get(1, Jtoken);
        Stg_Vil_Mst_Darwin."Employee Name" := Jtoken.AsValue().AsText();
        JsonArray.Get(2, Jtoken);
        Stg_Vil_Mst_Darwin."Joining Date" := Jtoken.AsValue().AsDate();
        JsonArray.Get(3, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Quit Date" := Jtoken.AsValue().AsDate();
        JsonArray.Get(4, Jtoken);
        Stg_Vil_Mst_Darwin."Total Days" := Jtoken.AsValue().AsInteger();
        JsonArray.Get(5, Jtoken);
        Stg_Vil_Mst_Darwin."Lop Days" := Jtoken.AsValue().AsInteger();
        JsonArray.Get(6, Jtoken);
        Stg_Vil_Mst_Darwin."Previous Months Lop Days" := Jtoken.AsValue().AsInteger();
        JsonArray.Get(7, Jtoken);
        Stg_Vil_Mst_Darwin."Previous Months Lop List" := Jtoken.AsValue().AsText();
        JsonArray.Get(8, Jtoken);
        Stg_Vil_Mst_Darwin."Arrear Days" := Jtoken.AsValue().AsInteger();
        JsonArray.Get(9, Jtoken);
        Stg_Vil_Mst_Darwin."Present Days" := Jtoken.AsValue().AsInteger();
        JsonArray.Get(10, Jtoken);
        Stg_Vil_Mst_Darwin."Actual Working Days" := Jtoken.AsValue().AsInteger();
        JsonArray.Get(11, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Leave Encashment Days" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(12, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Years Of Service" := Jtoken.AsValue().AsText();
        JsonArray.Get(13, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Notice Period Recovery Days" := Jtoken.AsValue().AsInteger();
        JsonArray.Get(14, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin.Designations := Jtoken.AsValue().AsText();
        JsonArray.Get(15, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin.Department := Jtoken.AsValue().AsText();
        JsonArray.Get(16, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Department Cost Center" := Jtoken.AsValue().AsText();
        JsonArray.Get(17, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Business Unit" := Jtoken.AsValue().AsText();
        JsonArray.Get(18, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Business Unit Cost Center" := Jtoken.AsValue().AsText();
        JsonArray.Get(19, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Location" := Jtoken.AsValue().AsText();
        JsonArray.Get(20, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Location Cost Center" := Jtoken.AsValue().AsText();
        JsonArray.Get(21, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Payment Mode" := Jtoken.AsValue().AsText();
        JsonArray.Get(22, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Saving Account Number" := Jtoken.AsValue().AsText();
        JsonArray.Get(23, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Bank Name" := Jtoken.AsValue().AsText();
        JsonArray.Get(24, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Monthly CTC" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(25, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."PAN Number" := Jtoken.AsValue().AsText();
        JsonArray.Get(26, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Gratuity Number" := Jtoken.AsValue().AsText();
        JsonArray.Get(27, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Basic" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(28, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Basic Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(29, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Dearness Allowance Fixed" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(30, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Dearness Allowance Fixed Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(31, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."HRA" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(32, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."HRA Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(33, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Education Allowance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(34, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Education Allowance Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(35, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Statutory Bonus" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(36, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Statutory Bonus Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(37, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."LTA" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(38, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."LTA Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(39, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Medical Allowance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(40, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Medical Allowance Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(41, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Conveyance Allowance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(42, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Conveyance Allowance Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(43, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Uniform or Attire Allowance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(44, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Uniform or Attire Allowance Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(45, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Telephone Reimbursement" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(46, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Telephone Reimbursement Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(47, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Car Repair and Maintenance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(48, Jtoken);
        Stg_Vil_Mst_Darwin."Car Repair and Maintenance Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(49, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Helper Allowance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(50, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Helper Allowance Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(51, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Books and Periodicals Reimbursement" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(52, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Books and Periodicals Reimbursement Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(53, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Medical Reimbursement" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(54, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Medical Reimbursement Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(55, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Dearness Allowance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(56, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Dearness Allowance Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(57, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Driver Reimbursement" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(58, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Driver Reimbursement Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(59, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Helper Reimbursement" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(60, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Helper Reimbursement Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(61, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."NPS" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(62, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."NPS Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(63, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Food Coupons" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(64, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Food Coupons Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(65, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Children Education Allowance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(66, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Children Education Allowance Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(67, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Employers EPF" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(68, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Employers EPF Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(69, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Car Fuel and Maintenance Reimbursement" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(70, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Car Fuel and Maintenance Reimbursement Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(71, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Other Allowances" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(72, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Other Allowances Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(73, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Allowance Item" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(74, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Allowance Item Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(75, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Transport Allowance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(76, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Transport Allowance Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(77, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Washing Allowance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(78, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Washing Allowance Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(79, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Salary Component 1" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(80, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Salary Component 1 Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(81, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Special Allowance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(82, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Special Allowance Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(83, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."NC3" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(84, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Leave Encashment" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(85, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Hold Salary Payout" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(86, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."PLI" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(87, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Conveyance Reimbursement Pay" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(88, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Birthday Allowance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(89, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Relocation Reimbursement" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(90, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Relocation Allowance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(91, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Notice Period" := Jtoken.AsValue().AsInteger();
        JsonArray.Get(92, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Notice Period Pay" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(93, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Food Allowance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(94, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Mobile Allowance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(95, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Imprest Cash" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(96, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Laptop Allowance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(97, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Telephone Allowance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(98, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Night Shift Allowance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(99, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Other_Earnings" := Jtoken.AsValue().AsText();
        JsonArray.Get(100, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Additional HRA" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(101, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Bonus" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(102, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Other Allowance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(103, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Incentive" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(104, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Driver Reimbursement Yearly" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(105, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Referral Pay" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(106, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Incentive Paid(DP)" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(107, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Notice Period Buyout" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(108, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Reward & Recognition" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(109, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Award Allowance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(110, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."L3 Incentive" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(111, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Trainer Incentive" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(112, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Referral Bonus" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(113, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Overtime Pay" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(114, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Contest Incentive" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(115, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Project Incentive" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(116, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Variable Performance Link Incentive" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(117, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Incentive for target Collection Achieved" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(118, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Spot Excellence" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(119, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Shabash Card" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(120, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."NC3 Incentive" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(121, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Lead Generation Award" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(122, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Fleet Incentive" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(123, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Encash day" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(124, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Munshiana" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(125, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Shifting Allowance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(126, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Others" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(127, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Gratuity" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(128, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Leave Encashment" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(129, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Gross Salary" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(130, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."NPS Deduction" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(131, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."NPS Deduction Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(132, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Food Coupons Deduction" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(133, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Food Coupons Deduction Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(134, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Income Tax" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(135, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Professional Tax" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(136, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Statutory ESIC" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(137, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Statutory ESIC Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(138, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Statutory PF" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(139, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Statutory PF Arrears" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(140, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."LWF" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(141, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Loan" := Jtoken.AsValue().AsText();
        JsonArray.Get(142, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Total Loan" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(143, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."REGULAR" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(144, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."VPF" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(145, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."MEDICLAIM" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(146, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."NPS(1B)" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(147, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."LICPREMIUM" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(148, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."VPFPERCENT" := Jtoken.AsValue().AsDecimal();

        JsonArray.Get(149, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."RFA/CLA" := Jtoken.AsValue().AsDecimal();

        JsonArray.Get(150, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."80D - Health Insurance Self" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(151, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."80D - Health Insurance Parents" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(152, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."80D - Health Insurance Self (SR)" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(153, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."80D - Health Insurance Parents (SR)" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(154, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."80G - Social Causes" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(155, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."80G - Pvt Entities (100%)" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(156, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."80G - Pvt Entities (50%)" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(157, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."80G - Pvt Entities Unrestricted(100%)" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(158, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."80G - Pvt Entities Unrestricted(50%)" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(159, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."80GGA - Scientific Research and Rural Dev" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(160, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."80GGC - Political Parties" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(161, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin.Advance := Jtoken.AsValue().AsText();
        JsonArray.Get(162, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Other Deduction" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(163, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Telephone" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(164, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Advance" := Jtoken.AsValue().AsText();
        JsonArray.Get(165, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Imprest" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(166, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Assets Auction" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(167, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Penalty" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(168, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Mobile Deduction" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(169, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Cab Deduction" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(170, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') and (Jtoken.AsValue().AsDecimal() <> 0) then
            Stg_Vil_Mst_Darwin."lwf" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(171, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Additional PagIBIG Contribution" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(172, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Total Advance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(173, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Notice Period Recovery Amount" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(174, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Total Deduction" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(175, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Net Salary" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(177, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."CTC" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(178, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Gratuity Exemption" := Jtoken.AsValue().AsText();
        JsonArray.Get(179, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Leave Encashment Exemption" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(180, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Relocation Reimbursement" := Jtoken.AsValue().AsDecimal();
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            JsonArray.Get(181, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Relocation Allowance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(182, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') and (Jtoken.AsValue().AsDecimal() <> 0) then
            Stg_Vil_Mst_Darwin."Food Allowance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(183, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') and (Jtoken.AsValue().AsDecimal() <> 0) then
            Stg_Vil_Mst_Darwin."Night Shift Allowance" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(184, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') and (Jtoken.AsValue().AsDecimal() <> 0) then
            Stg_Vil_Mst_Darwin.Other_Earnings := Jtoken.AsValue().AsText();
        JsonArray.Get(185, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') and (Jtoken.AsValue().AsDecimal() <> 0) then
            Stg_Vil_Mst_Darwin."Driver Reimbursement Yearly" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(186, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') and (Jtoken.AsValue().AsDecimal() <> 0) then
            Stg_Vil_Mst_Darwin."Referral Pay" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(187, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') and (Jtoken.AsValue().AsDecimal() <> 0) then
            Stg_Vil_Mst_Darwin."Spot Excellence" := Jtoken.AsValue().AsDecimal();

        JsonArray.Get(188, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') and (Jtoken.AsValue().AsDecimal() <> 0) then
            Stg_Vil_Mst_Darwin.Munshiana := Jtoken.AsValue().AsDecimal();

        JsonArray.Get(189, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            if Jtoken.AsValue().AsText() = 'No' then
                Stg_Vil_Mst_Darwin."Hold Payment?" := false
            else
                Stg_Vil_Mst_Darwin."Hold Payment?" := true;
        JsonArray.Get(190, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Hold Repayment" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(191, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Hold Payment Total" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(192, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Deductions Carry Forward" := Jtoken.AsValue().AsDecimal();
        JsonArray.Get(193, Jtoken);
        if (Jtoken.AsValue().AsText() <> 'N.A.') and (Jtoken.AsValue().AsText() <> 'N.A') then
            Stg_Vil_Mst_Darwin."Total Salary" := Jtoken.AsValue().AsDecimal();
        if ISInsert then
            Stg_Vil_Mst_Darwin.Insert() else
            Stg_Vil_Mst_Darwin.Modify();
    end;

    local procedure GetHashKeyFromAPI(): Boolean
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


    local procedure GetValue(JsonObj: JsonObject; FieldName: Text): Text
    var
        Token: JsonToken;
    begin
        if JsonObj.Get(FieldName, Token) then
            exit(Token.AsValue().AsText())
        else
            exit('');
    end;
}