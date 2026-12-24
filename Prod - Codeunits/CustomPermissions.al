permissionset 50100 "Custom Permissions"
{
    Assignable = true;

    Permissions =
    //tables
    tabledata "CSV Import Error" = RIMD,

    
    //pages
    page "CSV Import Errors" = X,
    

    
    // Codeunits
    codeunit "CSV Import" = X;

}