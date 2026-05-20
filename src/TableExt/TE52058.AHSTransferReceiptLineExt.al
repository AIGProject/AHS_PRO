tableextension 52058 "AHS Transfer Receipt Line Ext" extends "Transfer Receipt Line"
{
    fields
    {
        field(52005; "AHS Sales Order"; Code[20])
        {
            Caption = 'AHS Sales Order';
            DataClassification = CustomerContent;
        }
        field(52010; "AHS Sales Order Line"; Integer)
        {
            Caption = 'AHS Sales Order Line';
            DataClassification = CustomerContent;
        }
    }
}