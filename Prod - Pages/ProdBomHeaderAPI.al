page 50105 ProdBomHeader
{
    APIGroup = 'Prod';
    APIPublisher = 'DynonInternal';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    //DelayedInsert = true;
    EntityName = 'ProdBomHeader';
    EntitySetName = 'ProdBomHeaders';
    PageType = API;
    SourceTable = "Production BOM Header";
    DataAccessIntent = ReadOnly;
    Editable = false;
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(comment; Rec.Comment)
                {
                    Caption = 'Comment';
                }
                field(creationDate; Rec."Creation Date")
                {
                    Caption = 'Creation Date';
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(description2; Rec."Description 2")
                {
                    Caption = 'Description 2';
                }
                field(lastDateModified; Rec."Last Date Modified")
                {
                    Caption = 'Last Date Modified';
                }
                field(lowLevelCode; Rec."Low-Level Code")
                {
                    Caption = 'Low-Level Code';
                }
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                }
                field(noSeries; Rec."No. Series")
                {
                    Caption = 'No. Series';
                }
                field(searchName; Rec."Search Name")
                {
                    Caption = 'Search Name';
                }
                field(status; Rec.Status)
                {
                    Caption = 'Status';
                }
                field(systemModifiedAt; Rec.SystemModifiedAt)
                {
                    Caption = 'SystemModifiedAt';
                }
                field(unitOfMeasureCode; Rec."Unit of Measure Code")
                {
                    Caption = 'Unit of Measure Code';
                }
                field(versionNos; Rec."Version Nos.")
                {
                    Caption = 'Version Nos.';
                }
                field(systemId; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
            }
        }
    }
}
