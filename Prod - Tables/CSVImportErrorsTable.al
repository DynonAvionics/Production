table 50100 "CSV Import Error"
{
    Caption = 'CSV Import Error';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Import ID"; Guid)
        {
            Caption = 'Import ID';
        }

        field(2; "CSV Row No."; Integer)
        {
            Caption = 'CSV Row No.';
        }

        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
        }

        field(4; "Error Message"; Text[250])
        {
            Caption = 'Error Message';
        }

        field(5; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
    }

    keys
    {
        key(PK; "Import ID", "CSV Row No.")
        {
            Clustered = true;
        }
    }
}