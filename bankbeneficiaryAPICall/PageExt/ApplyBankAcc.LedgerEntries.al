// pageextension 70005 ApplyBankAccLedgerEntriesEXT extends "Apply Bank Acc. Ledger Entries"
// {
//     layout
//     {
//         // Add changes to page layout here
//         addafter("External Document No.")
//         {
//             field("StgCheque NO."; Rec."StgCheque NO.") { ApplicationArea = all; }
//             field("Cheque No.";Rec."Cheque No.") { ApplicationArea = all; }
//         }
//     }

//     actions
//     {
//         // Add changes to page actions here
//     }

//     var
//         myInt: Integer;
// }