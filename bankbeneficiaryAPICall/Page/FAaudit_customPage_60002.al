// page 70006 "FA Audit"
// {
//     Caption = 'FA Audit';

//     PageType = Card;
//     ApplicationArea = All;
//     UsageCategory = Administration;
//     SourceTable = FA_Audit_custom_record;


//     layout
//     {
//         area(Content)
//         {
//             group(General)
//             {
//                 field("FA No."; Rec."FA No.")
//                 {
//                     ApplicationArea = basic, suite;
//                     TableRelation = "Fixed Asset";

//                     trigger OnLookup(var Text: Text): Boolean
//                     var
//                         FARec: Record "Fixed Asset";
//                     begin
//                         if Page.RunModal(Page::"Fixed Asset List", FARec) = Action::LookupOK then begin
//                             Rec."FA No." := FARec."No.";
//                             Text := FARec."No.";
//                             exit(true);
//                         end;
//                         exit(false);
//                     end;

//                     trigger OnValidate()
//                     var
//                         FixedAsset: Record "Fixed Asset";
//                     begin
//                         if FixedAsset.Get(Rec."FA No.") then
//                             Rec."FA Location" := FixedAsset."Location Code"
//                         else
//                             Rec."FA Location" := '';
//                     end;

//                 }
//                 field("Audit Date"; Rec."Audit Date")
//                 {
//                     ApplicationArea = basic, suite;
//                     Editable = true;
//                 }
//                 field("FA Location"; Rec."FA Location")
//                 {
//                     ApplicationArea = basic, suite;
//                     Editable = false;
//                 }
//                 field("Responsible Employee"; Rec."FA Location")
//                 {
//                     ApplicationArea = basic, suite;
//                     Editable = true;
//                 }
//                 field("FA Audited"; Rec."FA Audited")
//                 {
//                     ApplicationArea = basic, suite;
//                     Editable = true;
//                 }
//                 field("FA Status"; Rec."FA Status")
//                 {
//                     ApplicationArea = basic, suite;
//                     Editable = true;
//                 }
//                 field("FA Remarks"; Rec."FA Remarks")
//                 {
//                     ApplicationArea = basic, suite;
//                     Editable = true;
//                 }
//                 field("FA Audited By"; Rec."FA Audited By")
//                 {
//                     ApplicationArea = basic, suite;
//                     Editable = true;
//                 }
//                 field("FA Audited Date"; Rec."FA Audited Date")
//                 {
//                     ApplicationArea = basic, suite;
//                     Editable = true;
//                 }
//             }

//         }

//     }
//     trigger OnOpenPage()
//     var
//         iseditable: Boolean;
//     begin
//         iseditable := true;
//         CurrPage.Editable(iseditable);
//         Rec."Audit Date" := 0D;
//         Rec."FA Audited Date" := 0D;
//         if Rec."FA Audited By" = '' then
//             Rec."FA Audited By" := UserId;

//     end;
//     //  actions
//     //     {
//     //         area(Processing)
//     //         {
//     //             action(ActionName)
//     //             {

//     //                 trigger OnAction()
//     //                 begin

//     //                 end;
//     //             }
//     //         }
//     //     }


//     var
//         myInt: Integer;
// }