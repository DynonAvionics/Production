pageextension 50106 "Posted Service Invoice Ext"
    extends "Posted Service Invoice"
{
    actions
    {
        addafter(AttachAsPDF)
        {
            action(Email)
            {
                ApplicationArea = All;
                Caption = 'Email';
                Image = Email;
                ToolTip = 'Send an email with the posted service invoice.';
                trigger OnAction()
                begin
                    Rec.EmailRecords(true);
                end;
            }
        }
        addafter(AttachAsPDF_Promoted)
        {
            actionref(Email_Promoted;Email)
            {
            }
        }
    }
}