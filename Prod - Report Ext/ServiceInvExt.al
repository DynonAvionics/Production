reportextension 50105 "Service Invoice Extension" extends "Service - Invoice"
{
    rendering
    {
        layout("CustomWordServOrder")
        {
            type = word;
            caption = 'Service Invoice Extension';
            layoutfile = 'ServiceInvoiceExtension.docx';
        }
    }
}