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
        field(52040; "AHS Source No."; Code[20])
        {
            Caption = 'AHS Source No.';
            CalcFormula = lookup("Warehouse Shipment Line"."Source No." where("No." = field("No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(52045; "AHS Customer No."; Code[20])
        {
            Caption = 'AHS Customer No.';
            CalcFormula = lookup("Sales Header"."Sell-to Customer No." where("No." = field("AHS Source No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(52050; "AHS Customer Name"; Text[100])
        {
            Caption = 'AHS Customer Name';
            CalcFormula = lookup("Sales Header"."Sell-to Customer Name" where("No." = field("AHS Source No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(52055; "AHS End Customer No."; Code[20])
        {
            Caption = 'AHS End Customer No.';
            CalcFormula = lookup("Sales Header"."NWV AHS End-Customer No." where("No." = field("AHS Source No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(52060; "AHS End Customer Name"; Text[100])
        {
            Caption = 'AHS End Customer Name';
            CalcFormula = lookup("Sales Header"."NWV AHS End-Customer Name" where("No." = field("AHS Source No.")));
            Editable = false;
            FieldClass = FlowField;
        }
    }
}