tableextension 70002 TableExtVendor extends Vendor
{
    fields
    {
        // Add changes to table fields here
        field(70001; "VPA No."; Code[50])
        {
            DataClassification = ToBeClassified;
            Editable = true;
        }
      
    }

    keys
    {
        // Add changes to keys here
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
}