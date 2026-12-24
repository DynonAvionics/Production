reportextension 50103 SalesOrderStatusbyCustomer extends "Outstanding Sales Order Status"
{
    dataset
    {
        add("Sales Line")
        {
            column(SalesOrderDueDate; SalesHeaderext."Due Date")
            {
            }
            column(SalesOrderDueDateCaption; SalesHeaderext.FieldCaption("Due Date"))
            {
            }
        }
        modify("Sales Line")
        {
            trigger OnAfterAfterGetRecord()
            begin
                if not salesheaderext.get("Document Type", "Document No.") then
                    clear(salesheaderext);
            end;
        }
    }
    var
        salesheaderext: Record "Sales Header";
}
