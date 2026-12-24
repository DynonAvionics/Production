pageextension 50105 SalesOrderPrePayToggleExt extends "Sales Order"
{
    trigger OnNewRecord(BelowPrepayment: Boolean)
    begin
        setprepaymentdefaults();
    end;

    local procedure SetPrepaymentDefaults()
    begin
        Rec.Validate("Compress Prepayment", false);
        Rec.Validate("Prepmt. Include Tax", true);
    end;
}