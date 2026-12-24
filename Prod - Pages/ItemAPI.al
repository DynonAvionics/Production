page 50101 "Items API"
{
    APIGroup = 'Prod';
    APIPublisher = 'DynonInternal';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    // DelayedInsert = true;
    EntityName = 'Item';
    EntitySetName = 'Items';
    PageType = API;
    SourceTable = Item;
    DataAccessIntent = ReadOnly;
    Editable = false;
 
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                }
                
                field(blocked; Rec.Blocked)
                {
                    Caption = 'Blocked';
                }
                field(salesblocked; Rec."Sales Blocked")
                {
                    Caption = 'Sales Blocked';
                }
                field(purchBlocked; Rec."Purchasing Blocked")
                {
                    Caption = 'Purch. Blocked';
                }
                field(qtyOnPurchOrder; Rec."Qty. on Purch. Order")
                {
                    Caption = 'Qty. on Purch. Order';
                }
                field(qtyOnSalesOrder; Rec."Qty. on Sales Order")
                {
                    Caption = 'Qty. on Sales Order';
                }
                field(qtyOnProdOrder; Rec."Qty. on Prod. Order")
                {
                    Caption = 'Qty. on Prod. Order';
                }
                field(qtyOnComponentLines; Rec."Qty. on Component Lines")
                {
                    Caption = 'Qty. on Component Lines';
                }
                field(inventory; Rec.Inventory)
                {
                    Caption = 'Inventory';
                }
                field(qtyonblanketsales; Rec."Qty. on Blanket Sales Order")
                {
                    Caption = 'Qty. on Blanket Sales Order';
                }
                field(vendor; Rec."Vendor No.")  
                {
                    Caption = 'Vendor No.';
                }
                field(vendorItemNo; Rec."Vendor Item No.")
                {
                    Caption = 'Vendor Item No.';
                }
                field(salesUnitOfMeasure; Rec."Sales Unit of Measure")  
                {
                    Caption = 'Sales Unit of Measure';
                }
                field(reorderPoint; Rec."Reorder Point")
                {
                    Caption = 'Reorder Point';
                }
                field(unitCost; Rec."Unit Cost")
                {
                    Caption = 'Unit Cost';
                }
                field(unitPrice; Rec."Unit Price")
                {
                    Caption = 'Unit Price';
                }
                field(maxInventory; Rec."Maximum Inventory")
                {
                    Caption = 'Max. Inventory';
                }
                field(safetyStock; Rec."Safety Stock Quantity")
                {
                    Caption = 'Safety Stock';
                }
                field(leadTime; Rec."Lead Time Calculation")
                {
                    Caption = 'Lead Time';
                }
                field(reorderQuantity; Rec."Reorder Quantity")
                {
                    Caption = 'Reorder Quantity';
                }
                field(purchUnitOfMeasure; Rec."Purch. Unit of Measure")
                {
                    Caption = 'Purch. Unit of Measure';
                }
                field(ProdForecastQuantity; Rec."Prod. Forecast Quantity (Base)")
                {
                    Caption = 'Prod. Forecast Quantity (Base)';
                }
                field(systemid; Rec."SystemID")
                {
                    Caption = 'System ID';
                }
                field(systemmodifiedat; Rec."SystemModifiedAt")
                {
                    Caption = 'System Modified At';
                }
                //new
                field(tariffNo; Rec."Tariff No.")
                {
                    Caption = 'Tariff No.';
                }
                //new
                field(netweight; Rec."Net Weight")
                {
                    Caption = 'Net Weight';
                }
                //new
                field(grossweight; Rec."Gross Weight")
                {
                    Caption = 'Gross Weight';
                }
            }
        }
    }
}
 
 