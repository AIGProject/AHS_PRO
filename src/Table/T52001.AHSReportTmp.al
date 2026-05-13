table 52001 "AHS Report Tmp"
{
    Caption = 'AHS Report Tmp';
    TableType = Temporary;

    fields
    {
        field(5; "Entry No"; Integer) { }
        field(10; "Text 01100"; Text[100]) { }
        field(15; "Text 02100"; Text[100]) { }
        field(20; "Text 03100"; Text[100]) { }
        field(25; "Text 04100"; Text[100]) { }
        field(30; "Text 05100"; Text[100]) { }
        field(35; "Date 01"; Date) { }
        field(40; "Date 02"; Date) { }
        field(45; "Decimal 01"; Decimal) { DecimalPlaces = 0 : 5; }
        field(50; "Decimal 02"; Decimal) { DecimalPlaces = 0 : 5; }
        field(55; "Decimal 03"; Decimal) { DecimalPlaces = 0 : 5; }
        field(60; "Decimal 04"; Decimal) { DecimalPlaces = 0 : 5; }
        field(65; "Decimal 05"; Decimal) { DecimalPlaces = 0 : 5; }
        field(70; "Integer 01"; Integer) { }
        field(75; "Text 01250"; Text[250]) { }
    }
    keys
    {
        key(PK; "Entry No")
        {
            Clustered = true;
        }
    }
}
