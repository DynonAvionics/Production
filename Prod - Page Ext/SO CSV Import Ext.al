pageextension 50104 SalesOrderExt extends "Sales Order"
{
    actions
    {
        addlast(Processing)
        {
            action(ImportCsvLines)
            {
                ApplicationArea = All;
                Caption = 'Import CSV Lines';
                ToolTip = 'Import CSV quantities, adding repeated part numbers to the first matching item line, including existing lines.';
                Image = Import;

                trigger OnAction()
                var
                    ImportMgt: Codeunit "CSV Import";
                begin
                    ImportMgt.ImportLines(Rec);
                end;
            }
        }
    }
}
// add a flowfield for the BSO number