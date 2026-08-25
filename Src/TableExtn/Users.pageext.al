pageextension 50191 "User Card Pageext" extends "User Card"
{
    layout
    {
        // Add changes to page layout here
    }

    actions
    {
        // Add changes to page actions here
    }
    trigger OnAfterGetRecord()
    var
        rec_Emp: Record Employee;
    begin
        rec_Emp.Reset();
        rec_Emp.SetRange("User Name", Rec."Full Name");
        if rec_Emp.FindFirst() then begin
            if rec_Emp.Status = rec_Emp.Status::Active then
                Rec.State := rec_Emp.Status;
        end;
    end;

    var
        myInt: Integer;
}