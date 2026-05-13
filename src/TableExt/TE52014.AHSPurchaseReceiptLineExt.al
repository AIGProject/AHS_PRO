tableextension 52014 "AHS Purchase Receipt Line Ext" extends "Purch. Rcpt. Line"
{
    fields
    {
        field(52005; "AHS Driver"; Text[50])
        {
            Caption = 'AHS Driver';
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
    }
}