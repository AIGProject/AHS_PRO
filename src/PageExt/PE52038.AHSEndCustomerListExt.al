pageextension 52038 "AHS End Customer List Ext" extends "NWV AHS End-Customer List"
{
    layout
    {
        addlast(General)
        {
            field("AHS Contact Name"; Rec."AHS Contact Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Contact Name field.', Comment = '%';
            }
            field("AHS Phone No"; Rec."AHS Phone No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Phone No field.', Comment = '%';
            }
        }
    }
}