tableextension 50100 PurchaseHeaderExt extends "Purchase Header"
{
    fields
    {
        field(50100; "PO Outstanding Amount"; Decimal)
        {
            Caption = 'PO Outstanding Amount';
            FieldClass = FlowField;

            CalcFormula = Sum(
                "Purchase Line"."Outstanding Amount"
                WHERE(
                    "Document Type" = FIELD("Document Type"),
                    "Document No." = FIELD("No.")
                ));
        }
    }
}
pageextension 50100 PurchaseOrderExt extends "Purchase Order"
{
    layout
    {
        addlast(General)
        {
            field("PO Outstanding Amount"; Rec."PO Outstanding Amount")
            {
                ApplicationArea = All;
            }
        }
    }
}
pageextension 50101 PurchaseOrderListExt extends "Purchase Order List"
{
    layout
    {
        addlast(Control1)
        {
            field("PO Outstanding Amount"; Rec."PO Outstanding Amount")
            {
                ApplicationArea = All;
            }
        }
    }
    
}