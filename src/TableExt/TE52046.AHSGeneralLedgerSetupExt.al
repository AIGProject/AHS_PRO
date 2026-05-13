tableextension 52046 "AHS General Ledger Setup Ext" extends "General Ledger Setup"
{
    fields
    {
        field(52005; "AHS Format Report"; Text[50])
        {
            Caption = 'AHS Format Report';
        }
        field(52010; "AHS Report Language"; Text[50])
        {
            Caption = 'AHS Report Language';
        }
    }
}