pageextension 52034 "AHS Employee Card Ext" extends "Employee Card"
{
    layout
    {
        addlast(General)
        {
            field("AHS Report Info"; Rec."AHS Report Info")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Report Info field.', Comment = '%';
            }
        }
    }
}