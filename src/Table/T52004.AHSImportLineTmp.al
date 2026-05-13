table 52004 "AHS Import Line Tmp"
{
    Caption = 'AHS Import Line Tmp';
    TableType = Temporary;

    fields
    {
        field(5; "Entry No"; Integer) { Caption = 'Entry No'; }
        field(10; "Text 01100"; Text[100]) { Caption = 'Text 01100'; }
        field(15; "Integer 1"; Integer) { Caption = 'Integer 1'; }
        field(20; "Decimal 1"; Decimal) { Caption = 'Decimal 1'; DecimalPlaces = 0 : 5; }
        field(25; "Decimal 2"; Decimal) { Caption = 'Decimal 2'; DecimalPlaces = 0 : 5; }
        field(30; "Decimal 3"; Decimal) { Caption = 'Decimal 3'; DecimalPlaces = 0 : 5; }
        field(35; "Decimal 4"; Decimal) { Caption = 'Decimal 4'; DecimalPlaces = 0 : 5; }
        field(40; "Decimal 5"; Decimal) { Caption = 'Decimal 5'; DecimalPlaces = 0 : 5; }
        field(45; "Text 02100"; Text[100]) { Caption = 'Text 02100'; }
        field(50; "Text 03100"; Text[100]) { Caption = 'Text 03100'; }
        field(55; "Text 012000"; Text[2000]) { Caption = 'Text 012000'; }
        field(60; "Text 022000"; Text[2000]) { Caption = 'Text 022000'; }
        field(65; "Text 032000"; Text[2000]) { Caption = 'Text 032000'; }
        field(70; "Text 042000"; Text[2000]) { Caption = 'Text 042000'; }
        field(75; "Text 052000"; Text[2000]) { Caption = 'Text 052000'; }
        field(80; "Text 04100"; Text[100]) { Caption = 'Text 04100'; }
        field(85; "Date 1"; Date) { Caption = 'Date 1'; }
        field(90; "Text 05100"; Text[100]) { Caption = 'Text 05100'; }
        field(95; "Text 06100"; Text[100]) { Caption = 'Text 06100'; }
    }

    keys
    {
        key(PK; "Entry No")
        {
            Clustered = true;
        }
    }
}
