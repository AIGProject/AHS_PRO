tableextension 52025 "AHS Payment Terms Ext" extends "Payment Terms"
{
    fields
    {
        field(52005; "AHS English Description"; Text[50])
        {
            Caption = 'AHS English Description';
            DataClassification = CustomerContent;
        }
    }
}