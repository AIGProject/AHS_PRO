tableextension 52052 "AHS Posted Whse Ship. Line Ext" extends "Posted Whse. Shipment Line"
{
    fields
    {
        field(52010; "AHS Type Of Delivery"; Enum "AHS Delivery Type")
        {
            Caption = 'AHS Type Of Delivery';
        }
        field(52015; "AHS Packing Code"; Code[10])
        {
            Caption = 'AHS Packing Code';
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("No."), "Qty. per Unit of Measure" = filter('<> 1'));
        }
        field(52020; "AHS Packing Qty"; Decimal)
        {
            Caption = 'AHS Packing Qty';
            DecimalPlaces = 0 : 5;
        }
        field(52025; "AHS Driver"; Text[50])
        {
            Caption = 'AHS Driver';
        }
        field(52030; "AHS Driver Phone No"; Text[50])
        {
            Caption = 'AHS Driver Phone No';
        }
        field(52035; "AHS Number Plate"; Code[20])
        {
            Caption = 'AHS Number Plate';
        }
        field(52040; "AHS Trailer License Plate"; Code[20])
        {
            Caption = 'AHS Trailer License Plate';
        }
        field(52045; "AHS Bag Seal Number"; Text[30])
        {
            Caption = 'AHS Bag Seal Number';
        }
        field(52050; "AHS Seal Flexibag"; Text[30])
        {
            Caption = 'AHS Seal Flexibag';
        }
        field(52055; "AHS Sales Order"; Code[20])
        {
            Caption = 'AHS Sales Order';
            DataClassification = CustomerContent;
        }
        field(52070; "AHS Carrier"; Code[20])
        {
            Caption = 'AHS Carrier';
            TableRelation = "AHS Carrier";
        }
        field(52090; "AHS Sales Order Line"; Integer)
        {
            Caption = 'AHS Sales Order Line';
            DataClassification = CustomerContent;
        }
    }
}