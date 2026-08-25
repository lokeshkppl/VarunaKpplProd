Page 50268 "PurchRequisitionRelease list"
{
    PageType = List;
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    UsageCategory = Lists;
    SourceTable = "Purchase Requisition Line";
    SourceTableView = sorting("Document No.", "Line No.") order(ascending) where("Status" = const(Released));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = all;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = Basic;
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = Basic;

                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = Basic;
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    ApplicationArea = Basic;
                    trigger OnValidate()
                    var
                        Rec_GlBudEntry: Record "G/L Budget Entry";
                    begin

                    end;

                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ApplicationArea = all;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = Basic;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = Basic;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = Basic;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = Basic;

                }
                field("Direct Unit Cost"; Rec."Direct Unit Cost")
                {
                    ApplicationArea = Basic;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = Basic;
                }
                field(Reimbursable; Rec.Reimbursable)
                {
                    ApplicationArea = Basic;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = Basic;
                    Visible = true;
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = all;

                }
                field("Quote No."; Rec."Quote No.")
                {
                    ApplicationArea = Basic;
                    Editable = false;
                    Visible = true;


                }

                field("Vendor No. 2"; Rec."Vendor No. 2")
                {
                    ApplicationArea = Basic;
                }
                field("Quote No. 2"; Rec."Quote No. 2")
                {
                    ApplicationArea = Basic;
                    Editable = false;


                }
                field("Vendor No. 3"; Rec."Vendor No. 3")
                {
                    ApplicationArea = Basic;
                }
                field("Quote No. 3"; Rec."Quote No. 3")
                {
                    ApplicationArea = Basic;
                    Editable = false;


                }
                field("Order No."; Rec."Order No.")
                {
                    ApplicationArea = Basic;
                    Editable = false;


                }
            }
        }

    }

    var
        PurReqHeader: Record "Purchase Requisition Header";
        PurReqLine: Record "Purchase Requisition Line";
        DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order";
        PurHeader: Record "Purchase Header";
}

