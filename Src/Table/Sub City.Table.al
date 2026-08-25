table 50113 "Sub City"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "SubCityID"; Code[50])
        {
            DataClassification = ToBeClassified;
            //Length incre.. Due to Range with This field of Text 35
        }
        field(2; "City ID"; Code[10]) { }
        field(3; "City Name"; Text[100]) { }
        field(4; "State Code"; Code[100])
        {
            //TableRelation = State.StateId;
        }
        field(5; Branch; Integer) { }
        field(6; "Post Code"; Code[20]) { }
        field(7; CreatedBy; Code[50]) { }
        field(8; "Date And Time"; DateTime) { }
        field(9; Region; Integer) { }
        field(10; "Cluster ID"; Integer) { }
        field(11; "Fleet City ID"; Code[10]) { }
        field(12; "Updated By"; Code[50]) { }
        field(13; "Updated On"; DateTime) { }
        field(14; CreatedOn; DateTime) { }
        field(15; "Updated"; Boolean) { }
        field(17; "Sub Cluster Id"; Integer) { }
        field(18; "IsActive"; Boolean) { }
    }

    keys
    {
        key(Key1; SubCityID)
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