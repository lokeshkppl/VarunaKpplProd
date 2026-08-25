// codeunit 57000 CRM
// {
//     var
//         client: HttpClient;
//         request: HttpRequestMessage;
//         response: HttpResponseMessage;
//         contentHeaders: HttpHeaders;
//         content: HttpContent;
//         StrApiAddress: Text;
//         responseText: Text[299999999];
//         Token: Text;
//         JsonMgmt: Codeunit "JSON Management";


//     procedure ManageCustomer(var Customer: Record Customer; Status: Boolean)
//     var
//         ContentText: Text;
//         JsonObject: JsonObject;
//         NestedObject: JsonObject;
//         SalesPersonRec: Record "Salesperson/Purchaser";
//         ShipToAddressObj: JsonObject;
//         JsonArr: JsonArray;
//         ShipToAddressRec: Record "Ship-to Address";
//     begin
//         //The request was blocked by the runtime to prevent accidental use of production services.
//         JsonObject.Add('auth_key', '038288d292d065ef2644521b6a5b5efa');
//         NestedObject.Add('company_name', Customer.Name);
//         NestedObject.Add('party_name', Customer.Name);
//         NestedObject.Add('party_code', Customer."No.");
//         NestedObject.Add('party_type', 'Distributor');
//         NestedObject.Add('pincode', Customer."Post Code");
//         NestedObject.Add('address', Customer.Address);
//         NestedObject.Add('address2', Customer."Address 2");
//         NestedObject.Add('CountryCode', Customer."Country/Region Code");
//         NestedObject.Add('City', Customer.City);
//         NestedObject.Add('Email', Customer."E-Mail");
//         NestedObject.Add('ContactName', Customer.Contact);
//         NestedObject.Add('CustomerpriceGroup', Customer."Customer Price Group");
//         NestedObject.Add('PaymentTerm', Customer."Payment Terms Code");
//         NestedObject.Add('LocationCode', Customer."Location Code");
//         NestedObject.Add('PAN', Customer."P.A.N. No.");
//         NestedObject.Add('GSTIN', Customer."GST Registration No.");
//         NestedObject.Add('mobile', Customer."Phone No.");
//         NestedObject.Add('altNumber', Customer."Phone No.");
//         NestedObject.Add('credit_limit', Customer."Credit Limit (LCY)");
//         NestedObject.Add('SalesPersonCode', Customer."Salesperson Code");
//         if SalesPersonRec.Get(Customer."Salesperson Code") then
//             NestedObject.Add('SalesPersonName', SalesPersonRec.Name);
//         NestedObject.Add('StateCode', Customer."State Code");
//         if Status = true then
//             NestedObject.Add('party_status', 'Active')
//         else
//             NestedObject.Add('party_status', 'InActive');
//         //ShipAddress
//         ShipToAddressRec.Reset();
//         ShipToAddressRec.SetRange("Customer No.", Customer."No.");
//         if ShipToAddressRec.FindSet() then
//             repeat
//                 Clear(ShipToAddressObj);
//                 ShipToAddressObj.Add('Code', ShipToAddressRec.Code);
//                 ShipToAddressObj.Add('Name', ShipToAddressRec.Name);
//                 ShipToAddressObj.Add('address', ShipToAddressRec.Address);
//                 ShipToAddressObj.Add('address2', ShipToAddressRec."Address 2");
//                 ShipToAddressObj.Add('CountryCode', ShipToAddressRec."Country/Region Code");
//                 ShipToAddressObj.Add('City', ShipToAddressRec.City);
//                 ShipToAddressObj.Add('PostCode', ShipToAddressRec."Post Code");
//                 ShipToAddressObj.Add('Email', ShipToAddressRec."E-Mail");
//                 ShipToAddressObj.Add('ContactName', ShipToAddressRec.Contact);
//                 ShipToAddressObj.Add('ShipToGSTIN', ShipToAddressRec."GST Registration No.");
//                 ShipToAddressObj.Add('LocationCode', ShipToAddressRec."Location Code");
//                 ShipToAddressObj.Add('StateCode', ShipToAddressRec.State);
//                 ShipToAddressObj.Add('ARN', ShipToAddressRec."ARN No.");
//                 JsonArr.Add(ShipToAddressObj);
//             until ShipToAddressRec.Next() = 0;
//         NestedObject.Add('ShipToAddress', JsonArr);
//         Clear(JsonArr);
//         JsonObject.Add('data', NestedObject);
//         JsonObject.WriteTo(ContentText);
//         //Message('Generated JSON with nesting: %1', ContentText);        
//         CallRestAPI('https://dev.basiq360.com/adlerwud/api/index.php/IntegrationApi/insertParty', ContentText, 'CUSTOMER', Customer."No.");
//     end;

//     procedure CreateDisMaster(var DisMaster: Record "Discount Master"; Status: Boolean)
//     var
//         ContentText: Text;
//         JsonObject: JsonObject;
//         NestedObject: JsonObject;
//     begin
//         JsonObject.Add('auth_key', '038288d292d065ef2644521b6a5b5efa');
//         NestedObject.Add('CustNo', DisMaster."Customer No.");
//         NestedObject.Add('CustName', DisMaster."Customer Name");
//         NestedObject.Add('TradeDis', DisMaster."Trade Discount");
//         NestedObject.Add('IntroductoryDis', DisMaster."Introductory Discount");
//         NestedObject.Add('CashDis', DisMaster."Cash Discount");
//         NestedObject.Add('TOD', DisMaster.TOD);
//         NestedObject.Add('GradeDis', DisMaster."Grade Discount");
//         NestedObject.Add('SpecialDis', DisMaster."Special Discount");
//         NestedObject.Add('DGradeDis', DisMaster."D Grade Discount");
//         NestedObject.Add('ExFactoryDis', DisMaster."Ex-Factory Discount");
//         JsonObject.Add('data', NestedObject);
//         JsonObject.WriteTo(ContentText);
//         CallRestAPI('https://dev.basiq360.com/adlerwud/api/index.php/IntegrationApi/insertProduct', ContentText, 'DisMaster', DisMaster."Customer No.");
//     end;

//     procedure CreateItem(Var ItemRec: Record Item; Status: Boolean)
//     var
//         ContentText: Text;
//         JsonObject: JsonObject;
//         NestedObject: JsonObject;
//         VariantObject: JsonObject;
//         SalePriceObj: JsonObject;
//         AttributesObj: JsonObject;
//         JsonArr: JsonArray;
//         ItemVariantRec: Record "Item Variant";
//         SalePriceRec: Record "Sales Price";
//         ItemAttrValueMapping: Record "Item Attribute Value Mapping";
//         ItemAttrRec: Record "Item Attribute";
//         ItemAttrValRec: Record "Item Attribute Value";
//         TaxRaterec: Record "Tax Rate";

//     //GstRate: Record tax ra
//     begin
//         ItemRec.CalcFields(Inventory);
//         JsonObject.Add('auth_key', '038288d292d065ef2644521b6a5b5efa');
//         NestedObject.Add('category_name', ItemRec."Gen. Prod. Posting Group");
//         NestedObject.Add('sub_category_name', ItemRec."Inventory Posting Group");
//         NestedObject.Add('product_name', ItemRec.Description);
//         NestedObject.Add('product_code', ItemRec."No.");
//         NestedObject.Add('brand', '');
//         NestedObject.Add('color', '');
//         NestedObject.Add('qty', ItemRec.Inventory);
//         NestedObject.Add('uom', ItemRec."Base Unit of Measure");
//         NestedObject.Add('hsn', ItemRec."HSN/SAC Code");
//         NestedObject.Add('description', ItemRec.Description);
//         NestedObject.Add('mrp', 1);
//         NestedObject.Add('NetWeight', ItemRec."Net Weight");
//         NestedObject.Add('UnitVolume', ItemRec."Unit Volume");
//         NestedObject.Add('GrossWeight', ItemRec."Gross Weight");
//         NestedObject.Add('Area/SQFT', ItemRec."Area/SQFT");
//         NestedObject.Add('AREA/CQM', ItemRec."Area/CQM");
//         NestedObject.Add('GSTGroupCode', ItemRec."GST Group Code");
//         NestedObject.Add('GST Per', 18);
//         NestedObject.Add('HSNCode', ItemRec."HSN/SAC Code");
//         NestedObject.Add('Exempted', ItemRec.Exempted);
//         // Attribute
//         ItemAttrValueMapping.Reset();
//         ItemAttrValueMapping.SetRange("No.", ItemRec."No.");
//         if ItemAttrValueMapping.FindSet() then
//             repeat
//                 Clear(AttributesObj);
//                 if ItemAttrRec.Get(ItemAttrValueMapping."Item Attribute ID") then begin
//                     AttributesObj.Add('AttKey', ItemAttrRec.Name);
//                     if ItemAttrValRec.Get(ItemAttrValueMapping."Item Attribute ID", ItemAttrValueMapping."Item Attribute Value ID") then begin
//                         AttributesObj.Add('AttValue', ItemAttrValRec.Value)
//                     end else
//                         AttributesObj.Add('AttValue', '');
//                     JsonArr.Add(AttributesObj);
//                 end;
//             until ItemAttrValueMapping.Next() = 0;
//         NestedObject.Add('attribute', JsonArr);
//         Clear(JsonArr);
//         //Variants
//         ItemVariantRec.Reset();
//         ItemVariantRec.SetRange("Item No.", ItemRec."No.");
//         if ItemVariantRec.FindSet() then
//             repeat
//                 Clear(VariantObject);
//                 VariantObject.Add('Code', ItemVariantRec.Code);
//                 VariantObject.Add('Name', ItemVariantRec.Name);
//                 VariantObject.Add('DESC', ItemVariantRec.Description);
//                 JsonArr.Add(VariantObject);
//             until ItemVariantRec.Next() = 0;
//         NestedObject.Add('varient', JsonArr);
//         Clear(JsonArr);
//         //SalePrice
//         SalePriceRec.Reset();
//         SalePriceRec.SetRange("Item No.", ItemRec."No.");
//         if SalePriceRec.FindSet() then
//             repeat
//                 Clear(SalePriceObj);
//                 SalePriceObj.Add('SaleType', SalePriceRec."Sales Type");
//                 SalePriceObj.Add('SaleCode', SalePriceRec."Sales Code");
//                 SalePriceObj.Add('MinQty', SalePriceRec."Minimum Quantity");
//                 SalePriceObj.Add('VariantCoe', SalePriceRec."Variant Code");
//                 SalePriceObj.Add('UnitPrice/SQM', SalePriceRec."Unit Price Per Sqm");
//                 SalePriceObj.Add('UnitPice', SalePriceRec."Unit Price");
//                 SalePriceObj.Add('StartDate', SalePriceRec."Starting Date");
//                 SalePriceObj.Add('EndDate', SalePriceRec."Ending Date");
//                 JsonArr.Add(SalePriceObj);
//             until SalePriceRec.Next() = 0;
//         NestedObject.Add('SalePrice', JsonArr);
//         Clear(JsonArr);
//         JsonObject.Add('data', NestedObject);
//         JsonObject.WriteTo(ContentText);
//         CallRestAPI('https://dev.basiq360.com/lipkagroup/api/index.php/IntegrationApi/insertProduct', ContentText, 'ITEM', ItemRec."No.");


//     end;

//     local procedure CallRestAPI(ApiURL: Text; WebContent: Text; Type: Text; ParticularID: Code[20]): Text
//     var
//         ApiLogTbl: Record CRMLogEntry;
//         StatusCode: Integer;
//         IsSuccess: Text;
//         ResStr: Text;
//         ReqStr: Text;
//         CustRec: Record Customer;
//         ItemRec: Record Item;
//         DisMaster: Record "Discount Master";

//         JsonObject: JsonObject;
//         JsonToken: JsonToken;
//         JsonValue: JsonValue;
//         Error: Text;
//         ResponseStatusCode: Integer;
//         ResponseStatusMsg: Text;
//     begin

//         contentHeaders.Clear();
//         content.Clear();
//         Clear(request);
//         client.Clear();

//         request.GetHeaders(contentHeaders);
//         request.SetRequestUri(ApiURL);
//         request.Method := 'POST';
//         request.Content.WriteFrom(WebContent);
//         request.Content.GetHeaders(contentHeaders);
//         If contentHeaders.Contains('Content-Type') then
//             contentHeaders.Remove('Content-Type');
//         contentHeaders.Add('Content-Type', 'application/json');
//         client.Send(request, response);

//         if response.IsSuccessStatusCode then begin
//             content := response.Content;

//             content.ReadAs(responseText);

//             //"statusMsg":"Success","statusCode":200,"id":7803
//             //"statusMsg":"Product Data Updated Successfully","statusCode":200
//             JsonObject := ReadJson(responseText);
//             JsonObject.Get('statusCode', JsonToken);
//             ResponseStatusCode := JsonToken.AsValue().AsInteger();
//             Clear(JsonToken);
//             JsonObject.Get('statusMsg', JsonToken);
//             ResponseStatusMsg := JsonToken.AsValue().AsText();

//             if ResponseStatusCode = 200 then begin
//                 if Type = 'CUSTOMER' then begin
//                     if CustRec.Get(ParticularID) then begin
//                         CustRec.ExportToCRM := true;
//                         CustRec.Modify();
//                     end;
//                 end;
//                 if Type = 'ITEM' then begin
//                     if ItemRec.Get(ParticularID) then begin
//                         ItemRec.ExportToCRM := true;
//                         ItemRec.Modify();
//                     end;
//                 end;
//                 if Type = 'DisMaster' then begin
//                     if DisMaster.Get(ParticularID) then begin
//                         DisMaster.ExportToCRM := true;
//                         DisMaster.Modify();
//                     end;

//                 end;
//             end;
//             ApiLogTbl.Init();
//             ApiLogTbl.URL := ApiURL;
//             ApiLogTbl.Type := Type;
//             ApiLogTbl."Status Code" := StatusCode;
//             ReqStr := CopyStr(WebContent, 1, 2048);
//             ResStr := CopyStr(responseText, 1, 2048);
//             ApiLogTbl.RequestData := ReqStr;
//             ApiLogTbl.ResponseData := ResStr;
//             ApiLogTbl."Req. Date" := Today;
//             ApiLogTbl.Insert(true);
//         end else begin
//             content := response.Content;
//             content.ReadAs(responseText);
//             StatusCode := response.HttpStatusCode();
//             ApiLogTbl.Init();
//             ApiLogTbl.URL := ApiURL;
//             ApiLogTbl.Type := Type;
//             ApiLogTbl."Status Code" := StatusCode;
//             ReqStr := CopyStr(WebContent, 1, 2048);
//             ResStr := CopyStr(responseText, 1, 2048);
//             ApiLogTbl.RequestData := ReqStr;
//             ApiLogTbl.ResponseData := ResStr;
//             ApiLogTbl."Req. Date" := Today;
//             ApiLogTbl.Insert(true);
//         end;
//     end;

//     local procedure ReadJson(data: Text) result: JsonObject
//     begin
//         result.ReadFrom(data);
//     end;
// }