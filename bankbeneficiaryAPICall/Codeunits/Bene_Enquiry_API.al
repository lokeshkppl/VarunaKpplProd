codeunit 70001 BeneEnquiryCodeunit

{
    trigger OnRun()
    begin

    end;

    var
        RecVend: Record Vendor;
        CompInfo: Record "Company Information";
        JsonResponsetable: Record "API Repsonse Record";
        JsonMethods: Codeunit JSONMethods;
    // LocalMainResponse: record "API Repsonse Record";

    procedure WriteBeneEnquiryBody(var Requesuiid: Text; Benecode: Code[20])
    var
        Mainbody: JsonObject;
        Mainbody2: JsonObject;
        Benbody: JsonObject;
        Subbody: JsonObject;
        JsonTokeninner: JsonToken;
        jsonarr: JsonArray;
        Jsontext: Text;
        content: Text;
        APiurl: Text;
        HTTPContent1: HttpContent;
        HttpHeader: HttpHeaders;
        Client: HttpClient;
        Response: HttpResponseMessage;
        jsonResponse: JsonObject;
    // Reccompinfo: Record "Company Information";
    begin
        CompInfo.get();
        // Mainbody := Mainbody.
        // Subbody := Mainbody.Get('BeneficiaryEnquiryRequest').Init();
        if RecVend.get(Benecode) then begin
            Subbody.Add('requestUUID', Requesuiid);
            Subbody.Add('serviceRequestId', 'OpenAPI');
            Subbody.Add('serviceRequestVersion', '1.0');
            Subbody.Add('channelId', CompInfo.channelId);
            Subbody.Add('testId', '0');

            //BeneficiaryRequestBody := JsonObject.Get('BeneficiaryEnquiryRequestBody').Init();
            Benbody.Add('channelId', CompInfo.channelId);
            Benbody.Add('corpCode', CompInfo.corpCode);
            Benbody.Add('fromDate', '2020-01-01'); //vendor
            Benbody.Add('toDate', '2021-11-01');//vendor
            Benbody.Add('emailId', '');
            Benbody.Add('status', 'All');
            Benbody.Add('checksum', '');

            jsonarr.Add(Benecode);
            Benbody.Add('beneCode', jsonarr);
            Mainbody.Add('SubHeader', Subbody);
            Mainbody.Add('BeneficiaryEnquiryRequestBody', Benbody);
            Mainbody2.Add('BeneficiaryEnquiryRequest', Mainbody);
            // Jsontext := Mainbody.();
            Mainbody2.WriteTo(Jsontext);
            Message(Jsontext);
            //exit(JsonString);

            HTTPContent1.WriteFrom(FORMAT(Mainbody2));
            HttpHeader.Clear();
            HTTPContent1.GetHeaders(HttpHeader);
            Client.DefaultRequestHeaders.Add('Accept', 'application/Json');
            HttpHeader.Remove('Content-Type');
            HttpHeader.Add('Content-Type', 'application/json');

            APIurl := 'https://axis1.varuna.net/api/BeneficiaryEnquiry';

            IF Client.Post(APiurl, HTTPContent1, Response) THEN;

            IF NOT Response.IsSuccessStatusCode THEN
                Error('Web service returned error:\\' + 'Status code: %1\' + 'Description: %2',
                    Response.HttpStatusCode(), Response.ReasonPhrase())
            else
                response.Content.ReadAs(content);
            // if JsonTokeninner.ReadFrom(content) then begin
            //     ViewResponseBene(JsonTokeninner, Benecode);
            //     // jsonArray := JsonTokeninner.Get('data').AsArray(); 
            // end;
            HttpHeader := Response.Headers;
            JsonResponsetable.SetResponseHeaders(HttpHeader);

            HTTPContent1 := Response.Content;
            JsonResponsetable.SetResponseContent(HTTPContent1);
            // //EXIT(Response.IsSuccessStatusCode);
            // ViewResponseBene(LocalMainResponse, Benecode);
            // if jsonResponse.ReadFrom(content) then begin
            ViewResponseBene(jsonResponse, Benecode);
            // end;
        end;
    end;

    procedure ViewResponseBene(var jsonResponse: JsonObject; BeneCode: code[20])
    var
        JSONMethods: codeunit JSONMethods;
        JSONObjectResult: JsonObject;
        JSONArrayResult: JsonArray;
        JsonTokenResult: JsonToken;
        info: text;
        JSONObjectResult1: JsonObject;
        JsonTokenResult1: JsonToken;
        JsonTokenResult2: JsonToken;
        JsonResultArray2: JsonArray;
        MyJsonToken: JsonToken;
        IsSuccessOnGettingToken: Boolean;
        jsontext: Text;
        jsontextResult: Text;
    begin
        IF Not JsonTokenResult.ReadFrom(JsonResponsetable.GetResponseContentAsText) then
            Error('Invalid response, expected an JSON Token as root objects');
        // if jsonResponse.Get('BeneficiaryEnquiryResponse', JsonTokenResult) then

        JsonResultArray2 := JsonTokenResult.AsArray();
        //JSONObjectResult := JsonTokenResult.AsObject();
        //info := LocalMainResponse.GetResponseContentAsText();
        //Message(info);
        IsSuccessOnGettingToken := JsonResultArray2.Get(0, MyJsonToken);
        //JsonTokenResult1 := JSONMethods.GetJSONToken(JsonResultArray2, 'Data');
        JSONObjectResult1 := MyJsonToken.AsObject;
        // if JSONObjectResult1.Contains('ErrorMessage') then begin
        // jsonResponse.WriteTo(jsontext);
        // JsonTokenResult.ReadFrom(jsontext);
        // JsonResultArray2 := JsonTokenResult.AsArray();

        // // jsontextResult := jsontext;
        // // jsontextResult := jsontextResult.Replace('{', '[');
        // // jsontextResult := jsontextResult.Replace('}', ']');
        // JsonTokenResult.ReadFrom(jsontextResult);
        // JsonResultArray2 := JsonTokenResult.AsArray();
        // IsSuccessOnGettingToken := JsonResultArray2.Get(0, MyJsonToken);
        // JSONObjectResult1 := MyJsonToken.AsObject;
        //  if jsonResponse.ReadFrom(content) then begin
        // Navigate to BeneficiaryEnquiryResponse
        // if jsonResponse.Get('BeneficiaryEnquiryResponseBody', JsonTokenResult) then
        //     JsonTokenResult.WriteTo(jsontext);
        // if JSONObjectResult.Get('data', JsonTokenResult) then

        //     // Get SubHeader to retrieve requestUUID
        //    if JsonTokenResult.IsObject then
        //    // JsonTokenResult.('SubHeader', beneficiaryEnquiryResponseBody);
        //     beneficiaryEnquiryResponseBody.Get('requestUUID', beneficiaryRecord.RequestUUID);

        //     // Access the response body
        //     beneficiaryEnquiryResponse.Get('BeneficiaryEnquiryResponseBody', beneficiaryEnquiryResponseBody);
        //     beneficiaryEnquiryResponseBody.Get('data', dataObject);

        //     // Get beneDetails array
        //     dataObject.Get('beneDetails', beneDetailsArray);
        // end;

        if JSONObjectResult1.Contains('benePincode') then begin
            // if not jsonResponse.Get('message', JsonTokenResult1) then
            //     Error('Could not find a token with key');
            if JsonResponsetable.get(BeneCode) then begin
                JsonResponsetable."Benecode" := JSONMethods.GetJSONToken(JSONObjectResult1, 'beneCode').AsValue.AsCode();
                //  JsonResponsetable."Bene requestUUID" := JSONMethods.GetJSONToken(JSONObjectResult1, 'requestUUID').AsValue.AsCode();
                // JsonResponsetable."Bene serviceRequestId" := JSONMethods.GetJSONToken(JSONObjectResult1, 'serviceRequestId').AsValue.AsCode();
                // JsonResponsetable."Bene channelId" := JSONMethods.GetJSONToken(JSONObjectResult1, 'channelId').AsValue.AsText();
                // JsonResponsetable."Bene checksum" := JSONMethods.GetJSONToken(JSONObjectResult1, 'checksum').AsValue.AsText();
                JsonResponsetable."corpCode" := JSONMethods.GetJSONToken(JSONObjectResult1, 'corpCode').AsValue.AsText();
                JsonResponsetable.status := JSONMethods.GetJSONToken(JSONObjectResult1, 'status').AsValue.AsText();
                // JsonResponsetable.benePincode := JSONMethods.GetJSONToken(JSONObjectResult1, 'benePincode').AsValue.AsText();
                // JsonResponsetable.beneBankName := JSONMethods.GetJSONToken(JSONObjectResult1, 'beneBankName').AsValue.AsText();
                JsonResponsetable.beneName := JSONMethods.GetJSONToken(JSONObjectResult1, 'beneName').AsValue.AsText();
                JsonResponsetable.beneIfscCode := JSONMethods.GetJSONToken(JSONObjectResult1, 'beneIfscCode').AsValue.AsText();
                JsonResponsetable.beneAccNum := JSONMethods.GetJSONToken(JSONObjectResult1, 'beneAccNum').AsValue.AsText();
            end;
            JsonResponsetable.Modify();
            Commit();
        end;
    end;
}