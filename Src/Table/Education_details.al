table 50060 educationdetailsemployee
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Employye ID"; Code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Education Code"; Code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(3; "Institution Name"; Text[250]) { }
        field(4; "Level of Study"; Text[100]) { }
        field(5; "Education Category"; Text[150]) { }
        field(6; "Gpa Percentage"; Text[20]) { }
        field(7; "Course Type"; Text[150]) { }
        field(8; "University"; Text[250]) { }
        field(9; "Completed By To"; Date) { }
        field(10; "Completed by From"; Date) { }
        field(11; "High Edu Qualification"; Text[150]) { }
        field(12; "Field of Study"; Text[100]) { }
        field(13; "Sr. No."; Integer) { }

    }

    keys
    {
        key(Key1; "Employye ID", "Sr. No.")
        {
            Clustered = true;
        }
        key(Key2; "Education Code")
        {
            // Clustered = true;
        }

    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

    trigger OnInsert()
    var
        EducationDetails: Record 50060;
    begin
        EducationDetails.SetRange("Employye ID", Rec."Employye ID");
        if EducationDetails.FindLast() then
            "Sr. No." := EducationDetails."Sr. No." + 1
        else
            "Sr. No." := 1;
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