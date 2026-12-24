codeunit 50100 "CSV Import"
{
    var
        ImportErrors: Integer;
        ImportedLines: Integer;
        ImportID: Guid;

    procedure ImportLines(var SalesHeader: Record "Sales Header")
    var
        InStr: InStream;
        FileName: Text;
        CsvLine: Text;
        FirstLine: Boolean;
        CSVRowNo: Integer;
        NextLineNo: Integer;
        ErrorRec: Record "CSV Import Error";
    begin
        Clear(ImportErrors);
        Clear(ImportedLines);

        ImportID := CreateGuid();

        Case SalesHeader."Document Type" of
            SalesHeader."Document Type"::"Blanket Order",
            SalesHeader."Document Type"::"Order",
            SalesHeader."Document Type"::"Invoice":
                ;
            else
                Error(
                    'Document type %1 is not supported.',
                    SalesHeader."Document Type");
        end;

        if SalesHeader."Sell-to Customer No." = '' then
            Error(
                'Please select a customer before importing lines.');

        if not UploadIntoStream(
            'Select CSV File',
            '',
            'CSV Files (*.csv)|*.csv',
            FileName,
            InStr)
        then
            exit;

        NextLineNo :=
            GetNextLineNo(
                SalesHeader."Document Type",
                SalesHeader."No.");

        FirstLine := true;
        CSVRowNo := 0;

        while not InStr.EOS do begin

            InStr.ReadText(CsvLine);

            if FirstLine then begin
                FirstLine := false;
                continue;
            end;

            CSVRowNo += 1;

            if ImportLine(
                SalesHeader,
                CsvLine,
                CSVRowNo,
                NextLineNo)
            then begin

                ImportedLines += 1;
            end;
        end;

        if ImportErrors > 0 then begin

            Message(
                '%1 CSV row(s) imported. %2 error(s) found.',
                ImportedLines,
                ImportErrors);

            ErrorRec.SetRange("Import ID", ImportID);

            Page.Run(
                Page::"CSV Import Errors",
                ErrorRec);

        end else
            Message(
                'Import completed successfully. %1 CSV row(s) imported.',
                ImportedLines);
    end;

    local procedure ImportLine(
        SalesHeader: Record "Sales Header";
        CsvLine: Text;
        CSVRowNo: Integer;
        var NextLineNo: Integer): Boolean
    var
        Qty: Decimal;
        ItemNo: Code[20];
        SalesLine: Record "Sales Line";
    begin

        if not ParseCSVLine(
            CsvLine,
            Qty,
            ItemNo,
            CSVRowNo,
            SalesHeader."No.")
        then
            exit(false);

        if not ValidateImportData(
            Qty,
            ItemNo,
            CSVRowNo,
            SalesHeader."No.")
        then
            exit(false);

        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetRange("No.", ItemNo);

        if SalesLine.FindFirst() then begin
            SalesLine.Validate(Quantity, SalesLine.Quantity + Qty);
            SalesLine.Modify(true);
        end else begin
            CreateSalesLine(
                SalesHeader,
                NextLineNo,
                ItemNo,
                Qty);
            NextLineNo += 10000;
        end;

        exit(true);
    end;

    local procedure ParseCSVLine(
           CsvLine: Text;
           var Qty: Decimal;
           var ItemNo: Code[20];
           CSVRowNo: Integer;
           DocumentNo: Code[20]): Boolean
    var
        Columns: List of [Text];
    begin

        Columns := CsvLine.Split(',');

        if Columns.Count < 2 then begin

            LogError(
                CSVRowNo,
                '',
                'Invalid CSV format.',
                DocumentNo);

            exit(false);
        end;
        if not Evaluate(Qty, Columns.Get(1)) then begin

            LogError(
                CSVRowNo,
                ItemNo,
                'Quantity is not numeric.',
                DocumentNo);

            exit(false);
        end;

        ItemNo :=
            CopyStr(
                Columns.Get(2),
                1,
                MaxStrLen(ItemNo));

        exit(true);
    end;

    local procedure ValidateImportData(
            Qty: Decimal;
            ItemNo: Code[20];
            CSVRowNo: Integer;
            DocumentNo: Code[20]): Boolean
    var
        Item: Record Item;
    begin

        if not Item.Get(ItemNo) then begin

            LogError(
                CSVRowNo,
                ItemNo,
                'Item not found.',
                DocumentNo);

            exit(false);
        end;

        if Item.Blocked then begin

            LogError(
                CSVRowNo,
                ItemNo,
                'Item is blocked.',
                DocumentNo);

            exit(false);
        end;
        if Item."Sales Blocked" then begin

            LogError(
                CSVRowNo,
                ItemNo,
                'Item is blocked for sales.',
                DocumentNo);

            exit(false);
        end;

        if Qty <= 0 then begin

            LogError(
                CSVRowNo,
                ItemNo,
                'Quantity must be greater than zero.',
                DocumentNo);

            exit(false);
        end;

        exit(true);
    end;

    local procedure CreateSalesLine(
        SalesHeader: Record "Sales Header";
        LineNo: Integer;
        ItemNo: Code[20];
        Qty: Decimal)
    var
        SalesLine: Record "Sales Line";
    begin

        SalesLine.Init();

        SalesLine."Document Type" :=
            SalesHeader."Document Type";

        SalesLine."Document No." :=
            SalesHeader."No.";

        SalesLine."Line No." :=
            LineNo;

        SalesLine.Validate(
            Type,
            SalesLine.Type::Item);

        SalesLine.Validate(
            "No.",
            ItemNo);

        SalesLine.Validate(
            Quantity,
            Qty);

        SalesLine.Insert(true);

    end;

    local procedure LogError(
        CSVRowNo: Integer;
        ItemNo: Code[20];
        ErrorMessage: Text[250];
        DocumentNo: Code[20])
    var
        ErrorRec: Record "CSV Import Error";
    begin

        ErrorRec.Init();

        ErrorRec."Import ID" := ImportID;
        ErrorRec."CSV Row No." := CSVRowNo;
        ErrorRec."Item No." := ItemNo;
        ErrorRec."Error Message" := ErrorMessage;
        ErrorRec."Document No." := DocumentNo;

        ErrorRec.Insert();

        ImportErrors += 1;
    end;

    local procedure GetNextLineNo(
        DocType: Enum "Sales Document Type";
        DocNo: Code[20]): Integer
    var
        SalesLine: Record "Sales Line";
    begin

        SalesLine.SetRange(
            "Document Type",
            DocType);

        SalesLine.SetRange(
            "Document No.",
            DocNo);

        if SalesLine.FindLast() then
            exit(SalesLine."Line No." + 10000);

        exit(10000);
    end;

    local procedure ClearPreviousErrors(
        ImportGuid: Guid)
    var
        ErrorRec: Record "CSV Import Error";
    begin

        ErrorRec.SetRange(
            "Import ID",
            ImportGuid);

        ErrorRec.DeleteAll();
    end;
}