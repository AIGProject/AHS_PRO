pageextension 52040 "AHS Port Of Loading List Ext" extends "NWV AHS Port Of Loading List"
{
    layout
    {
        addafter(Description)
        {
            field("AHS Description"; Rec."AHS Description")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Description field.', Comment = '%';
            }
        }
    }
}