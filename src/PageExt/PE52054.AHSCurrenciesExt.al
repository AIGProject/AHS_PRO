pageextension 52054 "AHS Currencies Ext" extends "Currencies"
{
    layout
    {
        addafter(Description)
        {
            field("AHS Decimal Desc"; Rec."AHS Decimal Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Decimal Desc field.', Comment = '%';
            }
        }
    }
}