table 52003 "AHS Import Header Tmp"
{
    Caption = 'AHS Import Header Tmp';
    TableType = Temporary;

    fields
    {
        field(5; "Entry No"; Integer) { Caption = 'Entry No'; }
        field(10; "Text 1100"; Text[100]) { Caption = 'Text 1100'; }
        field(15; "Integer 1"; Integer) { Caption = 'Integer 1'; }
        field(20; "Decimal 1"; Decimal) { Caption = 'Decimal 1'; DecimalPlaces = 0 : 5; }
        field(25; "Decimal 2"; Decimal) { Caption = 'Decimal 2'; DecimalPlaces = 0 : 5; }
        field(30; "Decimal 3"; Decimal) { Caption = 'Decimal 3'; DecimalPlaces = 0 : 5; }
        field(35; "Decimal 4"; Decimal) { Caption = 'Decimal 4'; DecimalPlaces = 0 : 5; }
        field(40; "Decimal 5"; Decimal) { Caption = 'Decimal 5'; DecimalPlaces = 0 : 5; }
        field(45; "Text 2100"; Text[100]) { Caption = 'Text 2100'; }
        field(50; "Text 3100"; Text[100]) { Caption = 'Text 3100'; }
        field(55; "Text 42000"; Text[2000]) { Caption = 'Text 42000'; }
        field(60; "Text 52000"; Text[2000]) { Caption = 'Text 52000'; }
        field(65; "Text 62000"; Text[2000]) { Caption = 'Text 62000'; }
        field(70; "Text 72000"; Text[2000]) { Caption = 'Text 72000'; }
        field(75; "Text 82000"; Text[2000]) { Caption = 'Text 82000'; }
        field(80; "Text 92000"; Text[2000]) { Caption = 'Text 92000'; }
        field(85; "Text 102000"; Text[2000]) { Caption = 'Text 102000'; }
        field(90; "Date 1"; Date) { Caption = 'Date 1'; }
        field(95; "Date 2"; Date) { Caption = 'Date 2'; }
        field(100; "Date 3"; Date) { Caption = 'Date 3'; }
        field(105; "Text 4100"; Text[100]) { Caption = 'Text 4100'; }
        field(120; "Text 112000"; Text[2000]) { Caption = 'Text 112000'; }
    }

    keys
    {
        key(PK; "Entry No")
        {
            Clustered = true;
        }
    }
}
