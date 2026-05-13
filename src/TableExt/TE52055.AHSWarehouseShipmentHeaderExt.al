tableextension 52055 "AHS WH Shipment Header Ext" extends "Warehouse Shipment Header"
{
    fields
    {
        field(52005; "AHS Driver"; Text[50])
        {
            Caption = 'AHS Driver';
        }
        field(52010; "AHS Driver Phone No"; Text[50])
        {
            Caption = 'AHS Driver Phone No';
        }
        field(52015; "AHS Number Plate"; Code[20])
        {
            Caption = 'AHS Number Plate';
        }
        field(52020; "AHS Trailer License Plate"; Code[20])
        {
            Caption = 'AHS Trailer License Plate';
        }
        field(52025; "AHS Bag Seal Number"; Text[30])
        {
            Caption = 'AHS Bag Seal Number';
        }
        field(52030; "AHS Seal Flexibag"; Text[30])
        {
            Caption = 'AHS Seal Flexibag';
        }
        field(52035; "AHS Skip Transport Information"; Boolean)
        {
            Caption = 'AHS Skip Transport Information';
        }
    }
}