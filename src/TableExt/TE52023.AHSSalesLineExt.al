tableextension 52023 "AHS Sales Line Ext" extends "Sales Line"
{
    fields
    {
        field(52005; "AHS Delivery Vehicle Qty"; Decimal)
        {
            Caption = 'AHS Delivery Vehicle Qty';
            DecimalPlaces = 0 : 5;
        }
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
        field(52055; "AHS Sweetness Level"; Text[20])
        {
            Caption = 'AHS Sweetness';
        }
        field(52060; "AHS PH Level"; Text[20])
        {
            Caption = 'AHS PH Level';
        }
        field(52065; "AHS Number of Container"; Integer)
        {
            Caption = 'AHS Number of Container';
        }
        field(52070; "AHS Carrier"; Code[20])
        {
            Caption = 'AHS Carrier';
            TableRelation = "AHS Carrier";
        }
    }
}