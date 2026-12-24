tableextension 50102 "Service Invoice Header Ext"
    extends "Service Invoice Header"
{
    procedure EmailRecords(ShowDialog: Boolean)
    var
        ServiceInvHeader: Record "Service Invoice Header";
        DocumentSendingProfile: Record "Document Sending Profile";
        ServiceInvHeaderLbl: Label 'Service Invoice';
        
    begin
        // called from a Card page, lock to the single current document:
        ServiceInvHeader.Copy(Rec);
        ServiceInvHeader.SetRecFilter();
        DocumentSendingProfile.TrySendToEMail(
            Enum:: "Report Selection Usage"::"SM.Invoice".AsInteger(),
            ServiceInvHeader,
            ServiceInvHeader.FieldNo("No."),
            ServiceInvHeaderLbl,
            ServiceInvHeader.FieldNo("Bill-to Customer No."),
            ShowDialog);
    end;
}

// If copying this for the service order list page add the following after serviceheader.copy(rec)
// if serviceheader.getfilter("No") = '' then