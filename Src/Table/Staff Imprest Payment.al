table 50029 "Staff Imprest Payment"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "ID"; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Emp_ID"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(3; "BranchCode"; Text[10])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Emp_Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Request_Date"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Purpose"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Req_Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Approved_Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Advance_Need_Date"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Emp_Remarks"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "RM_ID"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "RM_Remarks"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "RMApprovedOn"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Approvedby"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "ApprovedOn"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Rejected"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(17; "ApprovalRemarks"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Req_EntryOn"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(19; "PaymentMode"; Text[10])
        {
            DataClassification = ToBeClassified;
        }
        field(20; "bankAccountCode"; Text[10])
        {
            DataClassification = ToBeClassified;
        }
        field(21; "ChequeNo"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(23; "ChequeDate"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(24; "CashChqAmt"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(25; "CardNo"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(26; "CardAmount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(27; "ReqType"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(28; "AccNo"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(29; "Limit"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(30; "Happay_Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(31; "Happay_UserId"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(32; "Happay_WalletId"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(33; "Error"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(34; "Error Message"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(35; "Created"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(36; "Voucehr No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; ID, Emp_Code)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}