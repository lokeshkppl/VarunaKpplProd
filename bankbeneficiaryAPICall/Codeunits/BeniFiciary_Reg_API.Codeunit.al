codeunit 70010 "Beneficiary Registration"
{
    var
        client: HttpClient;
        request: HttpRequestMessage;
        response: HttpResponseMessage;
        contentHeaders: HttpHeaders;
        content: HttpContent;
        StrApiAddress: Text;
        responseText: Text[299999999];
        Token: Text;
        JsonMgmt: Codeunit "JSON Management";

    procedure BenficiaryInfo(Var VendRec: Record Vendor)
    var
        JsonObject: JsonObject;
        NestedObject: JsonObject;
        ContentText: Text;
        JsonArr: JsonArray;
        SubHeaderObject: JsonObject;
        InnerBeneficiary: JsonObject;
        beneinsert: JsonObject;
        CompInfo: Record "Company Information";
        Rec_Vendor: Record Vendor;
        APIurl: Text;
        JsonResponseTable: Record "API Repsonse Record";
        testmessage: Text;
        jsonResult: Text;
    begin

        CompInfo.get();
        if Rec_Vendor.Get(VendRec."No.") then
            SubHeaderObject.add('requestUUID', '7d0d42deeae34f2598d7e1bd673f11e8');
        SubHeaderObject.add('serviceRequestId', 'OpenAPI');
        SubHeaderObject.add('serviceRequestVersion', '1.0');
        SubHeaderObject.add('channelId', CompInfo.channelId);
        NestedObject.Add('SubHeader', SubHeaderObject);
        InnerBeneficiary.add('channelId', CompInfo.channelId);
        InnerBeneficiary.add('corpCode', CompInfo.corpCode);
        InnerBeneficiary.add('userId', 'VARUNA');
        beneinsert.add('apiVersion', '1.0');
        beneinsert.add('beneLEI', '');
        beneinsert.add('beneCode', Rec_Vendor."No.");
        beneinsert.add('beneName', Format(Rec_Vendor.Name));
        beneinsert.add('beneAccNum', Rec_Vendor."vendor Bank Account No");
        beneinsert.add('beneIfscCode', Rec_Vendor."Vendor Ifsc Code");
        beneinsert.add('beneAcType', '10');
        beneinsert.add('beneBankName', Rec_Vendor."Bank Name");
        beneinsert.add('beneAddr1', Rec_Vendor.Address);
        beneinsert.add('beneAddr2', Rec_Vendor."Address 2");
        beneinsert.add('beneAddr3', '');
        beneinsert.add('beneCity', Rec_Vendor.City);
        beneinsert.add('beneState', Rec_Vendor."State Code");
        beneinsert.add('benePincode', '');
        beneinsert.add('beneEmailAddr1', Rec_Vendor."E-Mail");
        beneinsert.add('beneMobileNo', Rec_Vendor."Mobile Phone No.");
        JsonArr.Add(beneinsert);
        InnerBeneficiary.add('beneinsert', JsonArr);
        InnerBeneficiary.add('checksum', '');
        NestedObject.Add('BeneficiaryRegistrationRequestBody', InnerBeneficiary);
        JsonObject.Add('BeneficiaryRegistrationRequest', NestedObject);
        JsonObject.WriteTo(ContentText);
        Message('%1', ContentText);
        CallRestAPI('https://axis1.varuna.net/api/BeneficiaryRegistration', ContentText, Rec_Vendor."No.");
    end;

    local procedure CallRestAPI(ApiURL: Text; WebContent: Text; ParticularID: Code[20]): Text
    var

        StatusCode: Integer;
        IsSuccess: Text;
        ResStr: Text;
        ReqStr: Text;
        Vend_Rec: Record Vendor;

        JsonObject: JsonObject;
        JsonToken: JsonToken;
        JsonValue: JsonValue;
        Error: Text;
        ResponseStatusCode: Text;
        ResponseStatusMsg: Text;
    begin
        contentHeaders.Clear();
        content.Clear();
        Clear(request);
        client.Clear();
        Clear(response);
        request.GetHeaders(contentHeaders);
        request.SetRequestUri(ApiURL);
        request.Method := 'POST';
        request.Content.WriteFrom(WebContent);
        request.Content.GetHeaders(contentHeaders);
        If contentHeaders.Contains('Content-Type') then
            contentHeaders.Remove('Content-Type');
        contentHeaders.Add('Content-Type', 'application/json');
        client.Send(request, response);

        if response.IsSuccessStatusCode then begin
            content := response.Content;
            content.ReadAs(responseText);
            //// Message(responseText);
            responseText := responseText.Replace('[', '');
            responseText := responseText.Replace(']', '');
            JsonObject := ReadJson(responseText);
            JsonObject.Get('status', JsonToken);
            ResponseStatusCode := JsonToken.AsValue().AsText();

            if ResponseStatusCode = 'ACTIVE' then begin
                // Update Vendor Status

                if Vend_Rec.Get(ParticularID) then begin
                    Vend_Rec."Ben Vendor Status" := true;
                    Vend_Rec.Modify(true);
                end;
                Message('Benificiary Add Sucessfully');
            end else // AB 170626
                Message(ResponseStatusCode);
            /*
            [
                {
                    "beneMobileNo": "7719871404",
                    "beneBankName": "HDFC Bank",
                    "beneName": "KPPL Mobiles Pvt ltd.",
                    "beneIfscCode": "HDFC0000523",
                    "beneCode": "VEND01264217",
                    "beneEmailAddr1": "Bhuvaneshwari@sangeethamobiles.com ",
                    "corpCode": "DEVCORP376",
                    "status": "ACTIVE",
                    "beneAccNum": "5230330001915"
                }
            ]
            */

        end else begin
            //Error msg / insert into log table
            content := response.Content;
            content.ReadAs(responseText);
            Message(responseText);
        end;
    end;

    local procedure ReadJson(data: Text) result: JsonObject
    begin
        result.ReadFrom(data);
    end;

}