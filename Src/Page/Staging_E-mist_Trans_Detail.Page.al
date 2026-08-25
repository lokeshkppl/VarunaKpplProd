page 50029 "Staging_E-mist_Trans_Detail"
{
    //APIGroup = 'apiGroup';
    //APIPublisher = 'publisherName';
    //APIVersion = 'v1.0';
    ApplicationArea = All;
    Caption = 'Staging_E-mist_Trans_Detail';
    DelayedInsert = true;
    //EntityName = 'Emist';
    // EntitySetName = 'Emist';
    PageType = List;
    SourceTable = "Staging_E-mist_Trans_Detail";
    UsageCategory = Lists;
    ODataKeyFields = SystemId;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(entryNo; Rec.EntryNo)
                {
                    Caption = 'EntryNo';
                }
                field(availment; Rec.Availment)
                {
                    Caption = 'Availment';
                }
                field(businessType; Rec.BusinessType)
                {
                    Caption = 'BusinessType';
                }
                field(cgstAmount; Rec.CGSTAmount)
                {
                    Caption = 'CGSTAmount';
                }
                field(cgstPercentage; Rec.CGSTPercentage)
                {
                    Caption = 'CGSTPercentage';
                }
                field(documentNo; Rec.DocumentNo)
                {
                    Caption = 'DocumentNo';
                }
                field(documentType; Rec.DocumentType)
                {
                    Caption = 'DocumentType';
                }
                field(emistDocID; Rec.EmistDocID)
                {
                    Caption = 'EmistDocID';
                }

                field(glAccountNo; Rec.GLAccountNo)
                {
                    Caption = 'GLAccountNo';
                }
                field(gstBaseAmount; Rec.GSTBaseAmount)
                {
                    Caption = 'GSTBaseAmount';
                }
                field(hsnNo; Rec.HSNNo)
                {
                    Caption = 'HSNNo';
                }
                field(igstAmount; Rec.IGSTAmount)
                {
                    Caption = 'IGSTAmount';
                }
                field(igstPercentage; Rec.IGSTPercentage)
                {
                    Caption = 'IGSTPercentage';
                }
                field(itemName; Rec.ItemName)
                {
                    Caption = 'ItemName';
                }
                field(itemNo; Rec.ItemNo)
                {
                    Caption = 'ItemNo';
                }
                field(oldGLAccount; Rec.OldGLAccount)
                {
                    Caption = 'OldGLAccount';
                }
                field(postingDate; Rec.PostingDate)
                {
                    Caption = 'PostingDate';
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                }
                field(reverseCharge; Rec.ReverseCharge)
                {
                    Caption = 'ReverseCharge';
                }
                field(sacNo; Rec.SACNo)
                {
                    Caption = 'SACNo';
                }
                field(sgstAmount; Rec.SGSTAmount)
                {
                    Caption = 'SGSTAmount';
                }
                field(sgstPercentage; Rec.SGSTPercentage)
                {
                    Caption = 'SGSTPercentage';
                }
                field(systemId; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }

                field(tpAmount; Rec.TPAmount)
                {
                    Caption = 'TPAmount';
                }
                field(unitCost; Rec.UnitCost)
                {
                    Caption = 'UnitCost';
                }
            }
        }
    }
   }
