reportextension 50102 "InvSalesStatsExt" extends "Inventory - Sales Statistics"
{
    dataset
    {
        add("Item")
        {
            Column(SalesDescription; SalesDescription)
            { }
        }
        modify("Item")
        {
            trigger OnAfterAfterGetRecord()
            begin
                SalesDescription := GetSalesDescription();
            end;
        }
    }
    requestpage
    {
        layout
        {
            addlast(Content)
            {
                group(TranslationOptions)
                {
                    field(LanguageCode; LanguageCode)
                    {
                        ApplicationArea = All;
                        Caption = 'Language Code';
                        ToolTip = 'Select a language to print item translations. Leave blank to print the standard item description.';
                        TableRelation = Language.Code;
                    }
                }
            }
        }
    }

    var
        ItemTranslation: Record "Item Translation";
        SalesDescription: Text[100];
        LanguageCode: Code[10];

    local procedure GetSalesDescription(): Text[250]
    begin
        // No language selected
        if LanguageCode = '' then
            exit(Item.Description);

        ItemTranslation.Reset();
        ItemTranslation.SetRange("Item No.", Item."No.");
        ItemTranslation.SetRange("Language Code", LanguageCode);

        if ItemTranslation.FindFirst() then
            if ItemTranslation.Description <> '' then
                exit(ItemTranslation.Description);
        //Translation not found
        exit(Item.Description);
    end;
}