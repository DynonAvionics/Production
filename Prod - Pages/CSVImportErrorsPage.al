page 50100 "CSV Import Errors"
{
    ApplicationArea = All;
    Caption = 'Import Errors';
    PageType = List;
    SourceTable = "CSV Import Error";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Errors)
            {
                field("CSV Row No."; Rec."CSV Row No.")
                {
                }

                field("Item No."; Rec."Item No.")
                {
                }

                field("Error Message"; Rec."Error Message")
                {
                }

                field("Document No."; Rec."Document No.")
                {
                }
            }
        }
    }
}