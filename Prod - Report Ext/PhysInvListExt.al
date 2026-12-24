reportextension 50100 "Add shelf col" extends "Phys. Inventory List"
{
    dataset
    {
        modify("Item Journal Line")
        {
            trigger OnAfterAfterGetRecord()
            begin
                ItemRec.Get("Item No.");
            end;
        }
        // 1. Target the main dataitem
        add("Item Journal Line")
        {
            column(ItemShelfNo; ItemRec."Shelf No.")
            { }
            column(ShelfLbl; ShelfLbl)
            { }
        }
    }
    var
        ItemRec: Record Item;
        ShelfLbl: Label 'Shelf';
}