// table 70003 NDCvendorrecord
// {
//     DataClassification = ToBeClassified;
//     Caption = 'NDC Vendor Table';

//     fields
//     {
//         field(60001; "Vendor No."; Code[20])
//         {
//             Caption = 'Vendor No.';
//             TableRelation = Vendor;
//             // NotBlank = true;

//         }
//         field(60002; "NDC as on Date"; Date)
//         {
//             DataClassification = ToBeClassified;
//             Editable = true;
//             trigger OnValidate()
//             var
//                 TotalAmount: Decimal;
//             begin
//                 if ("NDC as on Date" <= 0D) then
//                     Error('Please select Date greater than the current Date');
//                 TotalAmount := CalculateVendorLedgerTotal(Rec."Vendor No.", Rec."NDC as on Date");
//                 Rec."NDC Amount" := TotalAmount; // Update the total amount field
//             end;

//         }
//         field(60003; "NDC Amount"; Decimal)
//         {
//             DataClassification = ToBeClassified;
//             Editable = true;
//         }
//         field(60004; "Vendor Balance as on NDC Date"; Decimal)
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(60005; "Blob"; Blob)
//         {
//             DataClassification = ToBeClassified;
//         }
//     }


//     keys
//     {
//         key("Vendor No."; "Vendor No.")
//         {
//             Clustered = true;
//         }
//     }

//     fieldgroups
//     {
//         // Add changes to field groups here
//     }

//     var
//         vend: Record Vendor;

//     trigger OnInsert()
//     begin
//         TestField("Vendor No.");

//     end;

//     trigger OnModify()
//     begin


//     end;

//     trigger OnDelete()
//     begin

//     end;

//     trigger OnRename()
//     begin

//     end;

//     procedure CalculateVendorLedgerTotal(VendorNo: Code[20]; AsOfDate: Date): Decimal
//     var
//         VendorLedgerEntry: Record "Vendor Ledger Entry";
//         TotalAmount: Decimal;
//     begin
//         TotalAmount := 0;

//         // Set filter for the vendor and the date
//         VendorLedgerEntry.SetRange("Vendor No.", VendorNo);
//         VendorLedgerEntry.SetFilter("Posting Date", '<=%1', AsOfDate);

//         // Iterate through the entries and sum the amount
//         if VendorLedgerEntry.FindSet() then
//             repeat
//                 TotalAmount += VendorLedgerEntry."Amount"; // Adjust the field name as needed
//             until VendorLedgerEntry.Next() = 0;

//         exit(TotalAmount);
//     end;

// }