codeunit 70003 "Get Status API Codeunit"
{
    trigger OnRun()
    begin

    end;

    var
        myInt: Integer;

    procedure CreateJsonBodyforStatus(var DocumentNo: Code[20]; RequestUiid: Text)
    var
        Mainbody: JsonObject;
        MainJson: JsonObject;
        SubHeaderbody: JsonObject;
        requestbodyjson: JsonObject;
        CRNArray: JsonArray;
        ResultText: Text;
        RecCompinfo: Record "Company Information";
        HTTPContent1: HttpContent;
        HttpHeader: HttpHeaders;
        Client: HttpClient;
        Response: HttpResponseMessage;
        APIurl: Text;
        JsonResponseTable: Record "API Repsonse Record";
        content: Text;
        outstr: OutStream;
        JsonTokenResult: JsonToken;
        JSONObjectResult: JsonObject;
        JSONArrayResult: JsonArray;
        JsonResultArray2: JsonArray;
        MyJsonToken: JsonToken;
        IsSuccessOnGettingToken: Boolean;
        Ok: Boolean;
        info: text;
        JSONObjectResult1: JsonObject;
        JsonTokenResult1: JsonToken;
        JsonTokenResult2: JsonToken;
        JSONMethods: codeunit JSONMethods;
        GenJnlLine: Record "Gen. Journal Line";
    begin
        RecCompinfo.get();
        SubHeaderbody.Add('requestUUID', RequestUiid); //RecCompinfo.requestUUID
        SubHeaderbody.Add('serviceRequestId', 'OpenAPI');
        SubHeaderbody.Add('serviceRequestVersion', '1.0');
        SubHeaderbody.Add('channelId', 'VARUNA');// RecCompinfo.channelId
        requestbodyjson.Add('channelId', 'VARUNA');//RecCompinfo.channelId
        requestbodyjson.Add('corpCode', RecCompinfo.corpCode);//RecCompinfo.corpCode
        CRNArray.Add(DocumentNo); //uniqueno.
        requestbodyjson.Add('crn', CRNArray);
        requestbodyjson.Add('checksum', '');
        mainbody.Add('SubHeader', SubHeaderbody);
        mainbody.Add('GetStatusRequestBody', requestbodyjson);
        MainJson.Add('GetStatusRequest', Mainbody);
        MainJson.WriteTo(ResultText);
        // Message(ResultText);

        HTTPContent1.WriteFrom(FORMAT(MainJson));
        HttpHeader.Clear();
        HTTPContent1.GetHeaders(HttpHeader);
        Client.DefaultRequestHeaders.Add('Accept', 'application/Json');
        HttpHeader.Remove('Content-Type');
        HttpHeader.Add('Content-Type', 'application/json');

        APIurl := 'https://Axis1.varuna.net/api/GetStatus';

        IF Client.Post(APiurl, HTTPContent1, Response) THEN;

        IF NOT Response.IsSuccessStatusCode THEN
            Error('Web service returned error:\\' + 'Status code: %1\' + 'Description: %2',
                Response.HttpStatusCode(), Response.ReasonPhrase());

        HttpHeader := Response.Headers;
        JsonResponseTable.SetResponseHeaders(HttpHeader);

        HTTPContent1 := Response.Content;
        JsonResponseTable.SetResponseContent(HTTPContent1);
        Message(JsonResponsetable.GetResponseContentAsText);//alka
        IF Not JsonTokenResult.ReadFrom(JsonResponsetable.GetResponseContentAsText) then
            Error('Invalid response, expected an JSON Token as root objects');
        JsonResultArray2 := JsonTokenResult.AsArray();
        IsSuccessOnGettingToken := JsonResultArray2.Get(0, MyJsonToken);
        JSONObjectResult1 := MyJsonToken.AsObject;
        if JSONObjectResult1.Contains('statusDescription') then begin
            if not JSONObjectResult1.Get('crn', JsonTokenResult1) then
                Error('Could not find a token with key');
            JsonResponseTable.SetRange("Document No.", DocumentNo);
            if JsonResponseTable.FindLast() then begin
                JsonResponsetable.corpCode := JSONMethods.GetJSONToken(JSONObjectResult1, 'corpCode').AsValue.AsCode();
                //JsonResponseTable.get
                GenJnlLine.Reset();
                GenJnlLine.SetRange("Document No.", DocumentNo);
                // GenJnlLine.SetRange("Account No.");
                if GenJnlLine.FindLast() then
                    if JSONObjectResult1.Contains('utrNo') then begin//alka
                        GenJnlLine."UTR No." :=
                            JSONMethods.GetJSONToken(JSONObjectResult1, 'utrNo').AsValue.AsText();

                        JsonResponsetable.getstatusutrNo :=
                            JSONMethods.GetJSONToken(JSONObjectResult1, 'utrNo').AsValue.AsText();
                    end;
                // GenJnlLine."UTR No." := JSONMethods.GetJSONToken(JSONObjectResult1, 'utrNo').AsValue.AsText();
                // JsonResponsetable.getstatusutrNo := JSONMethods.GetJSONToken(JSONObjectResult1, 'utrNo').AsValue.AsText();
                JsonResponsetable.getstatusutrNo := JSONMethods.GetJSONToken(JSONObjectResult1, 'utrNo').AsValue.AsText();
                Message('UTR No. Successfully Saved');
                JsonResponsetable.getstatuscrn := JSONMethods.GetJSONToken(JSONObjectResult1, 'crn').AsValue.AsText();
                JsonResponsetable.getstatustransactionStatus := JSONMethods.GetJSONToken(JSONObjectResult1, 'transactionStatus').AsValue.AsText();
                JsonResponsetable.Modify();
                GenJnlLine."StgCheque NO." := GenJnlLine."UTR No.";//Rohit310325
                GenJnlLine.Modify();
                Commit();
            end;
        end;
    end;

    procedure ViewResponseGetStatus(var JsonResponsetable: Record "API Repsonse Record")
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
        // JsonResultArray2 := JsonTokenResult.AsArray();
        // IsSuccessOnGettingToken := JsonResultArray2.Get(0, MyJsonToken);
        // JSONObjectResult1 := MyJsonToken.AsObject;
        JSONObjectResult := JsonTokenResult.AsObject();
        if JSONObjectResult1.Contains('crn') then begin
            JsonResponsetable.corpCode := JSONMethods.GetJSONToken(JSONObjectResult1, 'corpCode').AsValue.AsCode();
            // JsonResponsetable.getstatusDescription := JSONMethods.GetJSONToken(JSONObjectResult1, 'statusDescription').AsValue.AsText();
            // JsonResponsetable.getstatusbatchNo := JSONMethods.GetJSONToken(JSONObjectResult1, 'batchNo').AsValue.AsCode();
            JsonResponsetable.getstatusutrNo := JSONMethods.GetJSONToken(JSONObjectResult1, 'utrNo').AsValue.AsText();
            // JsonResponsetable.getstatusprocessingDate := JSONMethods.GetJSONToken(JSONObjectResult1, 'processingDate').AsValue.AsDate();
            // JsonResponsetable.getstatusresponseCode := JSONMethods.GetJSONToken(JSONObjectResult1, 'responseCode').AsValue.AsCode();
            JsonResponsetable.getstatuscrn := JSONMethods.GetJSONToken(JSONObjectResult1, 'crn').AsValue.AsText();
            JsonResponsetable.getstatustransactionStatus := JSONMethods.GetJSONToken(JSONObjectResult1, 'transactionStatus').AsValue.AsText();
        end;
        JsonResponsetable.Modify();
        Commit();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Bank Account Ledger Entry", OnAfterCopyFromGenJnlLine, '', false, false)]
    local procedure "Bank Account Ledger Entry_OnAfterCopyFromGenJnlLine"(var BankAccountLedgerEntry: Record "Bank Account Ledger Entry"; GenJournalLine: Record "Gen. Journal Line")
    begin
        BankAccountLedgerEntry."UTR No." := GenJournalLine."UTR No.";
    end;

}
