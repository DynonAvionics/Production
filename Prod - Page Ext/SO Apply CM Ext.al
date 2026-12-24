pageextension 50103 SalesOrderPrepmtApplyExt extends "Sales Order"
{
    actions
    {
        addlast("Prepa&yment")
        {
            action(ApplyPrepaymentCreditMemo)
            {
                ApplicationArea = Prepayments;
                Caption = 'Apply Prepayment Credit Memo';
                Image = ApplyEntries;
                ToolTip = 'Open the Apply Customer Entries page for the posted prepayment credit memo related to this sales order.';

                trigger OnAction()
                begin
                    ApplyPrepaymentCreditMemoAction(Rec);
                end;
            }
        }
    }
    local procedure ApplyPrepaymentCreditMemoAction(SalesHeader: Record "Sales Header")
    var
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        CustLedgerEntry: Record "Cust. Ledger Entry";
        CustEntryApplyPostedEntries: Codeunit "CustEntry-Apply Posted Entries";
    begin
        SalesCrMemoHeader.SetRange(
            "Prepayment Order No.",
            SalesHeader."No.");

        if not SalesCrMemoHeader.FindLast() then
            Error(
                'No posted prepayment credit memo found for Sales Order %1.',
                SalesHeader."No.");

        CustLedgerEntry.SetRange(
            "Document Type",
            CustLedgerEntry."Document Type"::"Credit Memo");
        CustLedgerEntry.SetRange(
            "Document No.",
            SalesCrMemoHeader."No.");
        CustLedgerEntry.SetRange(Open, true);

        if not CustLedgerEntry.FindFirst() then
            Error(
                'No open customer ledger entry found for credit memo %1.',
                SalesCrMemoHeader."No.");

        CustEntryApplyPostedEntries.ApplyCustEntryFormEntry(CustLedgerEntry);
    end;
}
