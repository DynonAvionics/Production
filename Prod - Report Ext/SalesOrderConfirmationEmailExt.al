reportextension 50101 "DYN paymenty link" extends "Standard Sales - Order Conf."
{
    dataset
    {
        add(Header)
        {
            column(PaymentServiceAFS_Url;
            'https://checkout-v5.paystand.com/?publishableKey=61y6fpzeg0i8j8a0prreo4hr' +
            '&viewCheckout=portal-medium' +
            '&extCustomerId=' + "Sell-to Customer No." +
            '&module=rec_openinvoices' +
            '&urlSource=scheduledReminder')
            {
            }
            
            column(PaymentServiceDynon_Url;
            'https://checkout-v5.paystand.com/?publishableKey=wrfxk2r9a2yql6r6ypsqnbla' +
            '&viewCheckout=portal-medium' +
            '&extCustomerId=' + "Sell-to Customer No." +
            '&module=rec_openinvoices' +
            '&urlSource=scheduledReminder')
            {
            }
            
            column(PaymentServiceAFS_UrlText; PaystandLinkAFS_UrlText)
            {
            }
            column(PaymentServiceDynon_UrlText; PaystandLinkDynon_UrlText)
            {
            }
        }
    }

    var        
        PaystandLinkAFS_UrlText: Label 'Click here to Pay';
        PaystandLinkDynon_UrlText: Label 'Click here to Pay';
}
// old version
// column(PaymentServiceSO_Url;
            // 'https://checkout-v5.paystand.com/?' +
            // 'publishableKey=wrfxk2r9a2yql6r6ypsqnbla&' +
            // 'viewCheckout=portal-medium&' +
            // 'module=msd_salesOrder&extSalesOrderId=' + "No.")
            // {
            // }
//column(PaymentServiceCU_Url;
//column(PaymentServiceCU_UrlText; PaystandLink_Text)
//column(PaymentServiceSO_UrlText; PaystandLinkSO_UrlText)
//PaystandLink_Text: Label 'Click here to Pay';
//PaystandLinkSO_UrlText: Label 'Click here to Pay Sales Order';