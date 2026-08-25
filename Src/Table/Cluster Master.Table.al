table 50221 "Cluster Master"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Cluster ID"; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Cluster Name"; Text[200]) { }
        field(3; "Adjecent CluserID"; Integer) { }
        field(4; Is_Active; Boolean) { }
        field(5; "EntryBy"; Code[50]) { }
        field(6; "EntryDate"; DateTime) { }
        field(7; "Updated By"; Code[50]) { }
        field(8; "Updated On"; DateTime) { }
        field(9; SubCID; Code[10]) { }
        field(10; ClusterID; Integer) { }
        field(11; SubClusterName; Text[200]) { }
        field(12; IsActive; Boolean) { }
    }

    keys
    {
        key(Key1; "Cluster ID")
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