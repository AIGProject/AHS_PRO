table 52013 "AHS Sales Invoiced Line Tmp"
{
    Caption = 'AHS Sales Invoiced Line Tmp';
    TableType = Temporary;

    fields
    {
        field(5; "Entry No"; Integer) { Caption = 'Entry No'; }
        field(10; "Document No"; Code[50]) { Caption = 'Document No'; }
        field(15; "Posting Date"; Date) { Caption = 'Posting Date'; }
        field(20; "Customer No"; Code[20]) { Caption = 'Customer No'; }
        field(25; "Customer Name"; Text[100]) { Caption = 'Customer Name'; }
        field(30; "Item No"; Code[20]) { Caption = 'Item No'; }
        field(35; "Item Desc"; Text[100]) { Caption = 'Item Desc'; }
        field(40; "UOM"; Text[50]) { Caption = 'UOM'; }
        field(45; "Quantity"; Decimal) { Caption = 'Quantity'; DecimalPlaces = 0 : 5; }
        field(50; "Price"; Decimal) { Caption = 'Price'; DecimalPlaces = 0 : 5; }
        field(55; "Line Amt"; Decimal) { Caption = 'Line Amt'; DecimalPlaces = 0 : 5; }
        field(60; "Line Amt (LCY)"; Decimal) { Caption = 'Line Amt (LCY)'; DecimalPlaces = 0 : 5; }
        field(65; "VAT Percent"; Decimal) { Caption = 'VAT Percent'; DecimalPlaces = 0 : 5; }
        field(70; "VAT Amt"; Decimal) { Caption = 'VAT Amt'; DecimalPlaces = 0 : 5; }
        field(75; "Line Amt Including VAT"; Decimal) { Caption = 'Line Amt Including VAT'; DecimalPlaces = 0 : 5; }
        field(80; "Exch Rate"; Decimal) { Caption = 'Exch Rate'; DecimalPlaces = 0 : 5; }
        field(85; "Salesperson Code"; Code[20]) { Caption = 'Salesperson Code'; }
        field(90; "Salesperson Name"; Text[50]) { Caption = 'Salesperson Name'; }
        field(95; "Note"; Text[200]) { Caption = 'Note'; }
        field(100; "Contract No"; Code[150]) { Caption = 'Contract No'; }
        field(105; "Convert Value"; Decimal) { Caption = 'Convert Value'; DecimalPlaces = 0 : 5; }
        field(110; "Quantity Packing"; Decimal) { Caption = 'Quantity Packing'; DecimalPlaces = 0 : 5; }
        field(115; "Cost Amt"; Decimal) { Caption = 'Cost Amt'; DecimalPlaces = 0 : 5; }
        field(120; "Cost Amt (LCY)"; Decimal) { Caption = 'Cost Amt (LCY)'; DecimalPlaces = 0 : 5; }
        field(125; "Currency Code"; Code[10]) { Caption = 'Currency Code'; }
        field(130; "GM"; Decimal) { Caption = 'GM'; DecimalPlaces = 0 : 5; }
        field(135; "Item Desc 2"; Text[150]) { Caption = 'Item Desc 2'; }
        field(140; "Customer PO No"; Text[100]) { Caption = 'Customer PO No'; }
        field(145; "EI Invoice No"; Code[50]) { Caption = 'EI Invoice No'; }
        field(150; "Declaration Date"; Date) { Caption = 'Declaration Date'; }
        field(155; "Custom Declaration Form"; Text[100]) { Caption = 'Custom Declaration Form'; }
    }

    keys
    {
        key(PK; "Entry No")
        {
            Clustered = true;
        }
    }
}
