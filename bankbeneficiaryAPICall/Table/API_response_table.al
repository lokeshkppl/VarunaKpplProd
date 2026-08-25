table 70001 "API Repsonse Record"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(70001; Blob; Blob)
        {
            DataClassification = ToBeClassified;

        }

        field(70002; "Benecode"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(70003; "RequestUUID"; Code[40])
        {
            DataClassification = ToBeClassified;
        }
        field(70004; "S No."; Integer)
        {
            DataClassification = ToBeClassified;
        }

        field(70005; "ChannelId"; Text[10])
        {

            DataClassification = ToBeClassified;
        }
        field(70006; "CorpCode"; Text[20])
        {
            DataClassification = ToBeClassified;
        }

        field(70008; "Checksum"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(70013; beneName; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(70014; beneIfscCode; code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(70015; beneEmailAddr1; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(70016; beneAccNum; code[30])
        {
            DataClassification = ToBeClassified;
        }


        field(70020; getstatusutrNo; Text[40])
        {
            DataClassification = ToBeClassified;
        }


        field(70023; GetstatusTransactionStatus; Text[10])
        {
            DataClassification = ToBeClassified;
        }
        field(70024; GetStatusCRN; Text[40])
        {
            DataClassification = ToBeClassified;
        }
        field(70027; Status; Text[20])
        {
            DataClassification = ToBeClassified;
        }
        field(70028; ErrorMessage; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(70029; VendorNo; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(70030; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(70031; "Response Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = FundTransfer,BeneCode,Getstatus;
        }


    }

    keys
    {
        key(PK; "S No.", "Benecode", "Document No.")
        {
            Clustered = true;
        }
    }

    // fieldgroups
    // {
    //     // Add changes to field groups here
    //     fieldgroup("Bene Response"; "Bene Benecode", "Bene channelId", "Bene checksum", "Bene corpCode", "Bene requestUUID", "Bene serviceRequestId", "Bene status")
    //     {

    //     }
    //     fieldgroup("Get Status Response"; getstatuscorpCode, getstatusbatchNo, getstatusDescription, getstatuscrn, getstatusprocessingDate, getstatusresponseCode, getstatustransactionStatus, getstatusutrNo)
    //     {

    //     }
    //     fieldgroup("Fund Transfer Response"; FundtransferRequestUIID, FundtransferStatus, FundtransferErrorMessage, FundtransferVendorNo)
    //     {

    //     }

    // }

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
        Blob.CreateInStream(InStr);
        value.ReadAs(InStr);

        Blob.CreateOutStream(OutStr);
        CopyStream(OutStr, InStr);
    end;

    procedure HasResponseContent(): Boolean
    begin
        exit(Blob.HasValue);
    end;

    procedure GetResponseContent(var value: HttpContent)
    var
        InStr: InStream;
    begin
        Blob.CreateInStream(InStr);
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

        Blob.CreateInStream(InStr);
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



    var
        ResponseHeaders: HttpHeaders;
        RecAPIResponse: Record "API Repsonse Record";
        RequestContent: HttpContent;
        RequestContentSet: Boolean;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin
        // Error('You can not delete the record');
    end;

    trigger OnRename()
    begin

    end;

}