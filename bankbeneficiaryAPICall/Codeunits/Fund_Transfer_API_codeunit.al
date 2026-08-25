codeunit 70004 "Fund Transfer API codeunit"
{
    var
        GenJourLine: Record 81;

    procedure BuildTransferPaymentRequest(var requestUIID: Text; DocNumber: code[20]; RecpaymentVoucher: Record "Gen. Journal Line")
    var
        request: HttpRequestMessage;
        contentHeaders: HttpHeaders;
        content: HttpContent;
        jsonRoot: JsonObject;
        jsonSubHeader: JsonObject;
        jsonRequestBody: JsonObject;
        jsonPaymentDetails: JsonObject;
        jsonPaymentDetailsArray: JsonArray;
        jsonAuthIdArray: JsonArray;
        jsonResult: Text;
        mainbody: JsonObject;
        jsonarr: JsonArray;
        HTTPContent1: HttpContent;
        HttpHeader: HttpHeaders;
        Client: HttpClient;
        Response: HttpResponseMessage;
        APIurl: Text;
        JsonResponseTable: Record "API Repsonse Record";
        RecCOI: Record "Company Information";
        RecVendor: Record Vendor;
        testmessage: Text;
        ContentText: Text;
        AmountStr: Text;
        CleanedAmountStr: Text;
        AmountDecimal: Decimal;
        i: Integer;
        CurrentChar: Char;
        RecBank: Record "Bank Account";
        TdsTcsAmount: Decimal;
        TaxInfomation: Record 20261;
        TaxTypeObjHelper: Codeunit "Tax Type Object Helper";
        ComponentAmt: Decimal;
    //RecpaymentVoucher: Record "Gen. Journal Line";
    begin

        GenJourLine.copy(RecpaymentVoucher); // AB 050426
        RecCOI.get();
        if RecBank.get(RecpaymentVoucher."Bal. Account No.") then;
        // if RecpaymentVoucher.get(DocNumber) then begin
        if RecVendor.get(RecpaymentVoucher."Account No.") then begin
            //TDSAmount
            TaxInfomation.Reset();
            TaxInfomation.SetFilter("Tax Record ID", '%1', RecpaymentVoucher.RecordID);
            TaxInfomation.SetFilter("Value Type", '%1', TaxInfomation."Value Type"::COMPONENT);
            TaxInfomation.SetRange("Visible on Interface", true);
            if TaxInfomation.FindFirst() then
                repeat
                    ComponentAmt := TaxTypeObjHelper.GetComponentAmountFrmTransValue(TaxInfomation);
                    if TaxInfomation.GetAttributeColumName = 'TDS' then begin
                        TdsTcsAmount += ComponentAmt;
                    end;
                until TaxInfomation.Next() = 0;

            AmountStr := Format(RecpaymentVoucher.Amount - TdsTcsAmount);
            // Loop through the string and remove commas
            CleanedAmountStr := '';
            for i := 1 to StrLen(AmountStr) do begin
                CurrentChar := AmountStr[i];
                if CurrentChar <> ',' then
                    CleanedAmountStr += Format(CurrentChar);
            end;

            // Return the decimal value
            jsonSubHeader.Add('requestUUID', requestUIID);
            jsonSubHeader.Add('serviceRequestId', 'OpenAPI');
            jsonSubHeader.Add('serviceRequestVersion', '1.0');
            jsonSubHeader.Add('channelId', 'VARUNA');

            mainbody.Add('SubHeader', jsonSubHeader);

            jsonRequestBody.Add('channelId', 'VARUNA');
            jsonRequestBody.Add('corpCode', RecCOI.corpCode);
            jsonPaymentDetails.Add('txnPaymode', 'NE');
            jsonPaymentDetails.Add('custUniqRef', requestUIID);
            jsonPaymentDetails.Add('corpAccNum', RecBank."Bank Account No.");
            jsonPaymentDetails.Add('valueDate', RecpaymentVoucher."Posting Date");
            jsonPaymentDetails.Add('txnAmount', CleanedAmountStr);
            jsonPaymentDetails.Add('beneName', RecpaymentVoucher.Description);
            jsonPaymentDetails.Add('beneCode', RecpaymentVoucher."Account No.");
            jsonPaymentDetails.Add('beneAccNum', RecVendor."vendor Bank Account No");
            jsonPaymentDetails.Add('beneAcType', '');
            jsonPaymentDetails.Add('beneAddr1', '');
            jsonPaymentDetails.Add('beneAddr2', '');
            jsonPaymentDetails.Add('beneAddr3', '');
            jsonPaymentDetails.Add('beneCity', RecVendor.City);
            jsonPaymentDetails.Add('beneState', RecVendor."State Code");
            jsonPaymentDetails.Add('benePincode', '');
            jsonPaymentDetails.Add('beneIfscCode', RecVendor."Vendor Ifsc Code");
            jsonPaymentDetails.Add('beneBankName', RecVendor."Bank Name");
            jsonPaymentDetails.Add('baseCode', '');
            jsonPaymentDetails.Add('chequeNumber', '');
            jsonPaymentDetails.Add('chequeDate', '');
            jsonPaymentDetails.Add('payableLocation', '');
            jsonPaymentDetails.Add('printLocation', '');
            jsonPaymentDetails.Add('beneEmailAddr1', 'ranco@gmail.com');
            jsonPaymentDetails.Add('beneMobileNo', '7678429077');
            jsonPaymentDetails.Add('productCode', '');
            jsonPaymentDetails.Add('txnType', '');
            jsonarr.Add('');
            jsonPaymentDetails.Add('invoiceDetails', jsonarr);
            jsonPaymentDetails.Add('enrichment1', '');
            jsonPaymentDetails.Add('enrichment2', '');
            jsonPaymentDetails.Add('enrichment3', '');
            jsonPaymentDetails.Add('enrichment4', '');
            jsonPaymentDetails.Add('enrichment5', '');
            jsonPaymentDetails.Add('senderToReceiverInfo', '');
            jsonPaymentDetails.Add('beneRegFlg', '');

            // jsonAuthIdArray:= 
            // jsonAuthIdArray.Add('DEMOCORP330_USER2');
            jsonPaymentDetails.Add('authId', jsonAuthIdArray);

            jsonPaymentDetailsArray.Add(jsonPaymentDetails);
            jsonRequestBody.Add('paymentDetails', jsonPaymentDetailsArray);

            jsonRequestBody.Add('checksum', '');
            mainbody.add('TransferPaymentRequestBody', jsonRequestBody);
            jsonRoot.Add('TransferPaymentRequest', mainbody);

            jsonRoot.WriteTo(jsonResult);
            // Message(jsonResult);
            PostTransferPaymentAPI(jsonResult, RecpaymentVoucher."Account No.", RecpaymentVoucher."Document No.");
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

        JsonResultArray2 := JsonTokenResult.AsArray();
        IsSuccessOnGettingToken := JsonResultArray2.Get(0, MyJsonToken);
        JSONObjectResult1 := MyJsonToken.AsObject;

    end;

    LOCAL PROCEDURE PostTransferPaymentAPI(var JsonText: Text; var vendorNo: Code[20]; var DocNo: Code[20]);
    VAR
        Client: HttpClient;
        HttpHeader: HttpHeaders;
        HttpContents: HttpContent;
        ResponseMessage: HttpResponseMessage;
        Url: Text;
        Jtext: Text;
        ResponseText: Text;
    BEGIN

        Url := 'https://Axis1.varuna.net/api/TransferPayment';
        HttpContents.WriteFrom(JsonText);
        HttpContents.GetHeaders(HttpHeader);
        HttpHeader.Clear();
        HttpHeader.Add('Content-Type', 'application/json');
        Client.Post(Url, HttpContents, ResponseMessage);
        ResponseMessage.Content().ReadAs(ResponseText);
        If not ResponseMessage.IsSuccessStatusCode() then
            Error('Web service returned error:\\' +
                'Status code: %1\' +
                'Description: %2',
                ResponseMessage.HttpStatusCode(),
                ResponseMessage.ReasonPhrase());
        ResponseMessage.Content.ReadAs(Jtext);
        Message(Jtext);
        JsonResponsetable.SetRange(VendorNo);
        JsonResponsetable.SetRange("Document No.");
        if JsonResponsetable.FindLast() then
            JsonResponsetable.Status := 'Success';
        JsonResponsetable.Modify();
        GenJourLine."Payment Released" := true; // AB 050426
        GenJourLine.Modify();
        Commit();

    end;

    

   

    var
        JsonResponsetable: Record "API Repsonse Record";
}
