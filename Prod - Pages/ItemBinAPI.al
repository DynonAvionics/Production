page 50102 "Item Bins API"
{
    APIGroup = 'Prod';
    APIPublisher = 'DynonInternal';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    // DelayedInsert = true;
    EntityName = 'ItemBin';
    EntitySetName = 'ItemBins';
    PageType = API;
    SourceTable = "Bin Content";
    DataAccessIntent = ReadOnly;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {

                field(ItemNo; Rec."Item No.")
                {
                    Caption = 'Item No.';
                }
                field(LocationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                }
                field(Quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                }
                field(BinCode; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                }
                field(UnitofMeasureCode; Rec."Unit of Measure Code")
                {
                    Caption = 'Unit of Measure Code';
                }
                field(systemid; Rec."SystemID")
                {
                    Caption = 'System ID';
                }
                field(systemmodifiedat; Rec."SystemModifiedAt")
                {
                    Caption = 'System Modified At';
                }
            }
        }
    }
}
