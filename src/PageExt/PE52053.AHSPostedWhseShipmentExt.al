pageextension 52053 "AHS Posted Whse Shipment Ext" extends "Posted Whse. Shipment"
{
    layout
    {
        addafter("NWVQC Skip QC")
        {
            field("AHS Source No."; Rec."AHS Source No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Source No. field.', Comment = '%';
            }
            field("AHS Customer Name"; Rec."AHS Customer Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Customer Name field.', Comment = '%';
                DrillDown = false;
            }
            field("AHS End Customer Name"; Rec."AHS End Customer Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS End Customer Name field.', Comment = '%';
                DrillDown = false;
            }
        }
    }


}