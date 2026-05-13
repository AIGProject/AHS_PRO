pageextension 52047 "AHS UOM Ext" extends "Units of Measure"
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