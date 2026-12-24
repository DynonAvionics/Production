reportextension 50106 "test pick list ext" extends "Prod. Order - Picking List"
{
    dataset
    {
        add(Item)
        {
            column(ShelfNo; "Shelf No.")
            {
            }
        }
    }
}
