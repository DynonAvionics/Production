page 50106 ProdBomLine
{
    APIGroup = 'Prod';
    APIPublisher = 'DynonInternal';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    //DelayedInsert = true;
    EntityName = 'ProdBomLine';
    EntitySetName = 'ProdBomLines';
    PageType = API;
    SourceTable = "Production BOM Line";
    DataAccessIntent = ReadOnly;
    Editable = false;
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(calculationFormula; Rec."Calculation Formula")
                {
                    Caption = 'Calculation Formula';
                }
                field(comment; Rec.Comment)
                {
                    Caption = 'Comment';
                }
                field(depth; Rec.Depth)
                {
                    Caption = 'Depth';
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(description2; Rec."Description 2")
                {
                    Caption = 'Description 2';
                }
                field(endingDate; Rec."Ending Date")
                {
                    Caption = 'Ending Date';
                }
                field(leadTimeOffset; Rec."Lead-Time Offset")
                {
                    Caption = 'Lead-Time Offset';
                }
                field(length; Rec.Length)
                {
                    Caption = 'Length';
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                }
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                }
                field(position; Rec.Position)
                {
                    Caption = 'Position';
                }
                field(position2; Rec."Position 2")
                {
                    Caption = 'Position 2';
                }
                field(position3; Rec."Position 3")
                {
                    Caption = 'Position 3';
                }
                field(productionBOMNo; Rec."Production BOM No.")
                {
                    Caption = 'Production BOM No.';
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                }
                field(quantityPer; Rec."Quantity per")
                {
                    Caption = 'Quantity per';
                }
                field(routingLinkCode; Rec."Routing Link Code")
                {
                    Caption = 'Routing Link Code';
                }
                field(scrap; Rec."Scrap %")
                {
                    Caption = 'Scrap %';
                }
                field(startingDate; Rec."Starting Date")
                {
                    Caption = 'Starting Date';
                }
                field(systemId; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
                field(systemModifiedAt; Rec.SystemModifiedAt)
                {
                    Caption = 'SystemModifiedAt';
                }
                field("type"; Rec."Type")
                {
                    Caption = 'Type';
                }
                field(unitOfMeasureCode; Rec."Unit of Measure Code")
                {
                    Caption = 'Unit of Measure Code';
                }
                field(variantCode; Rec."Variant Code")
                {
                    Caption = 'Variant Code';
                }
                field(versionCode; Rec."Version Code")
                {
                    Caption = 'Version Code';
                }
                field(weight; Rec.Weight)
                {
                    Caption = 'Weight';
                }
                field(width; Rec.Width)
                {
                    Caption = 'Width';
                }
            }
        }
    }
}
