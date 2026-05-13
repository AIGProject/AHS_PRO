tableextension 52020 "AHS Export Entry Mgt Ext" extends "NWV AHS Export Entry Mgt"
{
    fields
    {
        field(52005; "AHS Number Plate"; Code[20])
        {
            Caption = 'AHS Number Plate';
        }
        field(52010; "AHS Bag Seal Number"; Text[30])
        {
            Caption = 'AHS Bag Seal Number';
        }
        field(52015; "AHS Seal Flexibag"; Text[30])
        {
            Caption = 'AHS Seal Flexibag';
        }
        field(52020; "AHS Port of discharge"; Text[250])
        {
            Caption = 'AHS Port of discharge';
            DataClassification = CustomerContent;
        }
        field(52025; "AHS Actual Container No"; Text[100])
        {
            Caption = 'AHS Actual Container No';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Shipment Line"."NWV AHS Container No" where("Order No." = field("SO Number")
                                                                                    , "No." = field("NWV AHS Item No.")
                                                                                    , "Order Line No." = field("Line No.")
                                                                                    , Quantity = filter(<> 0)));
        }
        field(52030; "AHS Actual Seal No"; Text[250])
        {
            Caption = 'AHS Actual Seal No';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Shipment Line"."NWV AHS Seal No." where("Order No." = field("SO Number")
                                                                                , "No." = field("NWV AHS Item No.")
                                                                                , "Order Line No." = field("Line No.")
                                                                                , Quantity = filter(<> 0)));
        }
        field(52035; "AHS Port of loading"; Code[20])
        {
            Caption = 'AHS Port of loading';
            DataClassification = CustomerContent;
            TableRelation = "NWV AHS Port Of Loading";
        }
        // field(52035; "AHS Notes"; Text[250])
        // {
        //     Caption = 'AHS Notes';
        //     FieldClass = FlowField;
        //     CalcFormula = lookup("Sales Header"."NWV AHS Notes" where("No." = field("SO Number")));
        // }
        field(52040; "AHS PO No"; Text[100])
        {
            Caption = 'AHS PO No';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Header"."NWV AHS PO No." where("No." = field("SO Number")));
        }
        field(52045; "AHS Is Phyto"; Boolean)
        {
            Caption = 'AHS Is Phyto';
            DataClassification = CustomerContent;
        }
        field(52050; "AHS Other Document"; Text[500])
        {
            Caption = 'AHS Other Document';
            DataClassification = CustomerContent;
        }
        // field(52055; "AHS Volume Cont Export"; Code[20])
        // {
        //     Caption = 'AHS Volume Cont Export';
        //     DataClassification = CustomerContent;
        //     TableRelation = "AHS Container";
        // }
        // field(52060; "AHS Item Packing"; Text[150])
        // {
        //     Caption = 'AHS Item Packing';
        //     FieldClass = FlowField;
        //     CalcFormula = lookup("Item"."NWV AHS Packing" where("No." = field("NWV AHS Item No.")));
        // }
        // field(52065; "AHS Type Bill"; Text[150])
        // {
        //     Caption = 'AHS Type Bill';
        //     FieldClass = FlowField;
        //     CalcFormula = lookup("NWV AHS Doc Requirement Buffer"."Document Name" where("Document No." = field("SO Number"), "AHS Type Bill" = const(true)));
        // }
        field(52070; "AHS VAT Bus Posting Group"; Code[20])
        {
            Caption = 'AHS VAT Bus Posting Group';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Header"."VAT Bus. Posting Group" where("No." = field("SO Number")));
        }
        field(52075; "AHS VAT Bus Posting Group Desc"; Text[100])
        {
            Caption = 'AHS VAT Bus Posting Group Desc';
            FieldClass = FlowField;
            CalcFormula = lookup("VAT Business Posting Group".Description where("Code" = field("AHS VAT Bus Posting Group")));
        }
        field(52080; "AHS Gross Weight"; Decimal)
        {
            Caption = 'AHS Gross Weight';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(52083; "AHS Net Weight"; Decimal)
        {
            Caption = 'AHS Net Weight';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(52085; "AHS Place Of Delivery"; Text[250])
        {
            Caption = 'AHS Place Of Delivery';
            DataClassification = CustomerContent;
        }
        field(52090; "AHS Description 2"; Text[50])
        {
            Caption = 'AHS Description 2';
            FieldClass = FlowField;
            CalcFormula = lookup(Item."Description 2" where("No." = field("NWV AHS Item No.")));
        }
        field(52095; "AHS Location Code"; Code[20])
        {
            Caption = 'AHS Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(52100; "AHS Requested Delivery To Date"; Date)
        {
            Caption = 'AHS Requested Delivery To Date';
            DataClassification = CustomerContent;
        }
        field(52105; "AHS Tare"; Decimal)
        {
            Caption = 'AHS Tare';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        // field(52110; "AHS Health Code"; Code[50])
        // {
        //     Caption = 'AHS Health Code';
        //     DataClassification = CustomerContent;
        //     TableRelation = "AHS Health";
        // }
        // field(52115; "AHS Port of loading"; Code[20])
        // {
        //     Caption = 'AHS Port of loading';
        //     DataClassification = CustomerContent;
        //     TableRelation = "NWV AHS Port Of Loading";
        // }

        // modify("C/O")
        // {
        //     TableRelation = "AHS CO Form";
        // }
    }
}