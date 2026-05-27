tableextension 52029 "AHS Posted WH Ship. Header Ext" extends "Posted Whse. Shipment Header"
{
    fields
    {
        field(52005; "AHS Decimal Desc"; Text[30])
        {
            Caption = 'AHS Decimal Desc';
            DataClassification = CustomerContent;
        }
        field(52040; "AHS Source No."; Code[20])
        {
            Caption = 'AHS Source No.';
            CalcFormula = lookup("Posted Whse. Shipment Line"."Source No." where("No." = field("No.")));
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