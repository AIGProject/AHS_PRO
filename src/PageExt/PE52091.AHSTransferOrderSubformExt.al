pageextension 52091 "AHS Transfer Order Subform Ext" extends "Transfer Order Subform"
{
    layout
    {
        addafter("NWV Vietnamese Description")
        {
            field("AHS Sales Order"; Rec."AHS Sales Order")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Sales Order field.', Comment = '%';
            }
        }
    }

    //Global
    var
}