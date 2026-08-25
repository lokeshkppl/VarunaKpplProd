// pageextension 70004 BankAccountledgerLedEXT extends "Bank Account Ledger Entries"
// {
//     layout
//     {
//         addafter(Amount)
//         {
//             field("UTR No."; Rec."UTR No.") { ApplicationArea = all; }
//         }
//     }

//     actions
//     {
//         // Add changes to page actions here
//     }

//     var
//         myInt: Integer;
// }