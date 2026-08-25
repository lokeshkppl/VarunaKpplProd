// pageextension 50072 salesRecievablePageEXT extends "Sales & Receivables Setup"
// {
//     layout
//     {
//         // Add changes to page layout here
//         addafter("GST Dependency Type")
//         {
//             field("Cash IBT G/L"; Rec."Cash IBT G/L")
//             {
//                 ApplicationArea = all;
//             }
//         }
//     }

//     actions
//     {
//         // Add changes to page actions here
//     }

//     var
//         myInt: Integer;
// }