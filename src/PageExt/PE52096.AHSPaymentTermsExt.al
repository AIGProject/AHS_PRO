pageextension 52096 "AHS Payment Terms Ext" extends "Payment Terms"
{
    layout
    {
        addafter(Description)
        {
            field("AHS English Description"; Rec."AHS English Description")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS English Description field.', Comment = '%';
            }
        }
    }
}