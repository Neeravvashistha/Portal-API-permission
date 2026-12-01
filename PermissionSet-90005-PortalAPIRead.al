permissionset 90005 "Portal API Read"
{
    Assignable = true;
    Caption = 'Portal API Read';
    Permissions =
        page "API Purchase Order Header RO" = X,
        page "API Purchase Order Lines RO" = X,
        page "Sub Order Comp. Vend API RO" = X,
        page "Sub Order Comp. List API RO" = X;
}
