tableextension 52019 "AHS Purchase Header Ext" extends "Purchase Header"
{
    fields
    {
        field(52005; "AHS Document Require"; Text[500])
        {
            Caption = 'AHS Document Require';
        }
        field(52010; "AHS Is Import"; boolean)
        {
            Caption = 'AHS Is Import';
        }
    }
}