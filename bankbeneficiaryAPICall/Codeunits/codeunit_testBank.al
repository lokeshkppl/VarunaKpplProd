codeunit 70005 testbankjson

{
    trigger OnRun()
    begin

    end;

    var
        RecVend: Record Vendor;
        CompInfo: Record "Company Information";
        JsonCodeunit: Codeunit JSONMethods;


    procedure WriteBeneEnquiryBody()
    var
        Mainbody: JsonObject;
        Mainbody2: JsonObject;
        Benbody: JsonObject;
        Subbody: JsonObject;
        JsonTokeninner: JsonToken;
        jsonarr: JsonArray;
        Jsontext: Text;
        APiurl: Text;
        HTTPContent1: HttpContent;
        HttpHeader: HttpHeaders;
        Client: HttpClient;
        Response: HttpResponseMessage;
    begin
        CompInfo.get();
        // Mainbody := Mainbody.
        // Subbody := Mainbody.Get('BeneficiaryEnquiryRequest').Init();

        Subbody.Add('requestUUID', 'ABC123');
        Subbody.Add('serviceRequestId', 'OpenAPI');
        Subbody.Add('serviceRequestVersion', '1.0');
        Subbody.Add('channelId', 'TXB');
        Subbody.Add('testId', '0');

        //BeneficiaryRequestBody := JsonObject.Get('BeneficiaryEnquiryRequestBody').Init();
        Benbody.Add('channelId', 'TXB');
        Benbody.Add('corpCode', 'DEMOCORP87');
        Benbody.Add('fromDate', '2020-01-01');
        Benbody.Add('toDate', '2021-11-01');
        Benbody.Add('emailId', 'Bhuvaneshwari@sangeethamobiles.com');
        Benbody.Add('status', 'All');
        Benbody.Add('checksum', '2cd88677a293aba12210a9563c93d808');

        jsonarr.Add('');
        Benbody.Add('beneCode', jsonarr);
        Mainbody.Add('SubHeader', Subbody);
        Mainbody.Add('BeneficiaryEnquiryRequestBody', Benbody);
        Mainbody2.Add('BeneficiaryEnquiryRequest', Mainbody);
        // Jsontext := Mainbody.();
        Mainbody2.WriteTo(Jsontext);
        Message(Jsontext);
        //exit(JsonString);

        HTTPContent1.WriteFrom(FORMAT(Mainbody));
        HttpHeader.Clear();
        HTTPContent1.GetHeaders(HttpHeader);
        Client.DefaultRequestHeaders.Add('Accept', 'application/Json');
        HttpHeader.Remove('Content-Type');
        HttpHeader.Add('Content-Type', 'application/json');

        APIurl := 'https://sakshamuat.axisbank.co.in/gateway/api/txb/v1/payee-mgmt/beneficiary-enquiry';

        IF Client.Post(APiurl, HTTPContent1, Response) THEN;

        IF NOT Response.IsSuccessStatusCode THEN
            Error('Web service returned error:\\' + 'Status code: %1\' + 'Description: %2',
                Response.HttpStatusCode(), Response.ReasonPhrase());

        HttpHeader := Response.Headers;
        JsonCodeunit.SetResponseHeaders(HttpHeader);

        HTTPContent1 := Response.Content;
        JsonCodeunit.SetResponseContent(HTTPContent1);
        //EXIT(Response.IsSuccessStatusCode);
    end;
}