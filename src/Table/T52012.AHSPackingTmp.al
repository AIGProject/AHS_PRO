table 52012 "AHS Packing Tmp"
{
    Caption = 'AHS Packing Tmp';
    TableType = Temporary;

    fields
    {
        field(5; "Entry No"; Integer) { Caption = 'Entry No'; }
        field(15; "Posting Date"; Date) { Caption = 'Posting Date'; }
        field(20; "Customer No"; Code[20]) { Caption = 'Customer No'; }
        field(25; "Customer Name"; Text[100]) { Caption = 'Customer Name'; }
        field(30; "Number Of Container"; Integer) { Caption = 'Number Of Container'; }
        field(50; "Item Custom"; Text[2000]) { Caption = 'Item Custom'; }
        field(65; "Quantity"; Decimal) { Caption = 'Quantity'; DecimalPlaces = 0 : 5; }
        field(90; "Item No"; Code[20]) { Caption = 'Item No'; }
        field(95; "Sell-to Address"; Text[150]) { Caption = 'Sell-to Address'; }
        field(110; "CBM"; Decimal) { Caption = 'CBM'; DecimalPlaces = 0 : 5; }
        field(115; "Gross Weight"; Decimal) { Caption = 'Gross Weight'; DecimalPlaces = 0 : 5; }
        field(120; "Net Weight"; Decimal) { Caption = 'Net Weight'; DecimalPlaces = 0 : 5; }
        field(125; "Description"; Text[100]) { Caption = 'Description'; }
        field(135; "Sell-to Phone"; Text[30]) { Caption = 'Sell-to Phone'; }
        field(140; "Booking No"; Text[30]) { Caption = 'Booking No'; }
        field(170; "Contract No"; Text[150]) { Caption = 'Contract No'; }
        field(175; "Contract Signing Date"; Date) { Caption = 'Contract Signing Date'; }
        field(250; "Price"; Decimal) { Caption = 'Price'; DecimalPlaces = 0 : 5; }
        field(260; "Line Amount"; Decimal) { Caption = 'Line Amount'; DecimalPlaces = 0 : 5; }
        field(320; "UOM"; Code[10]) { Caption = 'UOM'; }
    }

    keys
    {
        key(PK; "Entry No")
        {
            Clustered = true;
        }
    }
}
