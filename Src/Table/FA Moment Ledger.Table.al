table 50024 "FA Movement Ledger"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(2; "FA No."; Code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(1; "Document No."; Code[20]) { }
        field(3; "Serial Number"; Code[20]) { }
        field(4; "Transaction Type"; Option)
        {
            OptionMembers = " ","Assign","Transfer";


        }
        field(5; "Transfer Date"; Date) { }
        field(6; "Assign Date"; Date) { }
        field(7; "From Location"; Code[20]) { }
        field(8; "From Department"; Code[20]) { }
        field(9; "From Employee"; Code[20]) { }
        field(10; "From Project"; Code[20]) { }
        field(11; "To Location"; Code[20]) { }
        field(12; "To Department"; Code[20]) { }
        field(13; "To Employee"; Code[20]) { }
        field(14; "To Project"; Code[20]) { }
        field(15; "Book Value"; Integer) { }
        field(16; "Created By"; Code[50]) { }
        field(17; "Created DataTime"; DateTime) { }
        field(18; "Modified By"; Code[50]) { }
        field(19; "Modified DataTime"; DateTime) { }
        field(20; "FA Post"; Boolean) { }
        field(21; "Unique Id"; Code[200]) { }

        field(22; "Stock Status"; Option)
        {
            OptionMembers = Issued,"In Stock",Scrap,Disposed,Lost,"Lot & Recovery";

        }
        field(23; "Item Status"; Option)
        {
            OptionMembers = " ",Good,Defective;
        }
        field(24; "FA Description"; Text[250]) { }
        field(25; "Remarks"; Text[250]) { }
    }

    keys
    {
        key(Key1; "Unique Id", "FA No.")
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
        fixedAsset: Record "Fixed Asset";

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