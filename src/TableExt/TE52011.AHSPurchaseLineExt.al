tableextension 52011 "AHS Purchase Line Ext" extends "Purchase Line"
{
    fields
    {
        field(51005; "AHS Delivery Vehicle Qty"; Decimal)
        {
            Caption = 'AHS Delivery Vehicle Qty';
            DecimalPlaces = 0 : 5;
        }
        field(51010; "AHS Type Of Delivery"; Enum "AHS Delivery Type")
        {
            Caption = 'AHS Type Of Delivery';
        }
        field(52010; "AHS Number Plate"; Code[20])
        {
            Caption = 'AHS Number Plate';
        }
        field(52015; "AHS Starch"; Text[100])
        {
            Caption = 'AHS Starch';
        }
        field(52018; "AHS Starch %"; Decimal)
        {
            Caption = 'AHS Starch %';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            MaxValue = 100;
        }
        field(52020; "AHS Impurities %"; Decimal)
        {
            Caption = 'AHS Impurities %';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            MaxValue = 100;
        }
        field(52025; "AHS Humidity"; Text[50])
        {
            Caption = 'AHS Humidity';
        }
        field(52030; "AHS Notes For Humdity"; Text[250])
        {
            Caption = 'AHS Notes For Humdity';
        }
        field(52040; "AHS Notes"; Text[500])
        {
            Caption = 'AHS Notes';
        }
        field(52045; "AHS Packing Specification"; Text[150])
        {
            Caption = 'AHS Packing Specification';
        }
        field(52050; "AHS Country/Region Origin Code"; Code[10])
        {
            Caption = 'AHS Country/Region Origin Code';
            TableRelation = "Country/Region".Code;
        }
        field(52055; "AHS Impurities Ticket No"; Text[20])
        {
            Caption = 'AHS Impurities Ticket No';
        }
        field(52060; "AHS Total Weighing Time"; DateTime)
        {
            Caption = 'AHS Total Weighing Time';
        }
        field(52065; "AHS Vehicle Weighing Time"; DateTime)
        {
            Caption = 'AHS Vehicle Weighing Time';
        }
        field(52070; "AHS Checkout Time"; DateTime)
        {
            Caption = 'AHS Checkout Time';
        }
        field(52075; "AHS Total Weighing"; Decimal)
        {
            Caption = 'AHS Total Weighing';
            DecimalPlaces = 0 : 5;
        }
        field(52080; "AHS Vehicle Weighing"; Decimal)
        {
            Caption = 'AHS Vehicle Weighing';
            DecimalPlaces = 0 : 5;
        }
        field(52085; "AHS Weighing Ticket No"; Code[20])
        {
            Caption = 'AHS Weighing Ticket No';
        }
        field(52095; "AHS Raw Material Area"; Code[20])
        {
            Caption = 'AHS Raw Material Area';
            TableRelation = "AHS Raw Material Area";
        }
    }
}