pageextension 52094 "AHS Posted Trsf Shpt. Sub Ext" extends "Posted Transfer Shpt. Subform"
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