codeunit 60015 "Page Management Ext"
{
    trigger OnRun()
    begin

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Page Management", 'OnAfterGetPageID', '', true, true)]
    local procedure OnAfterGetPageID(var RecordRef: RecordRef; var PageID: Integer)
    var
        myInt: Integer;
    begin
        if PageID = 0 then
            PageID := GetConditionalcardPageId(RecordRef)
    end;

    local procedure GetConditionalcardPageId(RecordRef: RecordRef): Integer
    var
        myInt: Integer;
    begin
        case RecordRef.Number of
            DATABASE::"G/L Budget Entry":
                exit(Page::"G/L Budget Entries")
        end;
    end;
}