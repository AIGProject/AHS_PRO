pageextension 52095 "AHS Posted Trsf Rcpt. Sub Ext" extends "Posted Transfer Rcpt. Subform"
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