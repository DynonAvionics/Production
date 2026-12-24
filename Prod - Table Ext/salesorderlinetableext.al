tableextension 50101 SalesOrderLineTable extends "Item"
//extend the sales order line table
{
    fieldgroups
    {
        addlast(Dropdown; "Search Description")
        {
        }
    }
}