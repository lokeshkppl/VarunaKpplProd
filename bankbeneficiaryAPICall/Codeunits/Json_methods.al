codeunit 70002 JSONMethods
{
    procedure GetJsonValueAsText(var JSonObject: JsonObject; Property: Text) Value: text
    var
        JsonValue: JsonValue;
    begin
        if not GetJsonValue(JSonObject, Property, JsonValue) then
            exit;
        Value := JsonValue.AsText;
    end;

    procedure GetJsonValue(var JSonObject: JsonObject; Property: Text; var JsonValue: JsonValue): Boolean
    var
        JsonToken: JsonToken;
    begin
        if not JSonObject.Get(Property, JsonToken) then
            exit;
        JsonValue := JsonToken.AsValue();
        exit(true);
    end;

    procedure GetJSONToken(JsonObj: JsonObject; TokenKey: text) JsonToken: JsonToken;
    begin
        IF not JsonObj.get(TokenKey, JsonToken) then
            Error('Could not find a token with key %1', TokenKey);
    end;

    procedure SetRequestContent(var value: HttpContent)
    begin
        RequestContent := value;
        RequestContentSet := true;
    end;

    procedure HasRequestContent(): Boolean
    begin
        exit(RequestContentSet);
    end;

    procedure GetRequestContent(var value: HttpContent)
    begin
        value := RequestContent;
    end;

    procedure SetResponseContent(var value: HttpContent)
    var
        InStr: InStream;
        OutStr: OutStream;
    begin
        RecAPIResponse.Blob.CreateInStream(InStr);
        value.ReadAs(InStr);

        RecAPIResponse.Blob.CreateOutStream(OutStr);
        CopyStream(OutStr, InStr);
    end;

    procedure HasResponseContent(): Boolean
    begin
        exit(RecAPIResponse.Blob.HasValue);
    end;

    procedure GetResponseContent(var value: HttpContent)
    var
        InStr: InStream;
    begin
        RecAPIResponse.Blob.CreateInStream(InStr);
        value.Clear();
        value.WriteFrom(InStr);
    end;

    procedure GetResponseContentAsText() ReturnValue: text
    var
        InStr: InStream;
        Line: text;
    begin
        if not HasResponseContent then
            exit;

        RecAPIResponse.Blob.CreateInStream(InStr);
        InStr.ReadText(ReturnValue);

        while not InStr.EOS do begin
            InStr.ReadText(Line);
            ReturnValue += Line;
        end;
    end;

    procedure SetResponseHeaders(var value: HttpHeaders)
    begin
        ResponseHeaders := value;
    end;

    procedure GetResponseHeaders(var value: HttpHeaders)
    begin
        value := ResponseHeaders;
    end;

    var
        ResponseHeaders: HttpHeaders;
        RecAPIResponse: Record "API Repsonse Record";
        RequestContent: HttpContent;
        RequestContentSet: Boolean;
}