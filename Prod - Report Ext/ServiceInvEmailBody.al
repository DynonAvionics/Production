reportextension 50104 "Service Invoice Email Body" extends "Service - Invoice"
{
    dataset
    {
        add("Service Invoice Header")
        {
            column(PaymentServiceAFS_Url;
            'https://checkout-v5.paystand.com/?publishableKey=61y6fpzeg0i8j8a0prreo4hr' +
            '&viewCheckout=portal-medium' +
            '&extCustomerId=' + "Bill-to Customer No." +
            '&module=rec_openinvoices' +
            '&urlSource=scheduledReminder')
            {
            }
            column(PaymentServiceDynon_Url;
            'https://checkout-v5.paystand.com/?publishableKey=wrfxk2r9a2yql6r6ypsqnbla' +
            '&viewCheckout=portal-medium' +
            '&extCustomerId=' + "Bill-to Customer No." +
            '&module=rec_openinvoices' +
            '&urlSource=scheduledReminder')
            {
            }
            column(PaymentServiceDynon_UrlText; PaystandLink_Text)
            {
            }
            column(PaymentServiceAFS_UrlText; PaystandLinkAFS_UrlText)
            {
            }
            column(Bill_to_Cust_Name; "Bill-to Name")
            {
            }
        }
    }

    var
        PaystandLink_Text: Label 'Click here to Pay';
        PaystandLinkAFS_UrlText: Label 'Click here to Pay';

}

