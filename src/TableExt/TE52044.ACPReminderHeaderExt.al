tableextension 52044 "AHS Reminder Header Ext" extends "Reminder Header"
{
    fields
    {
        field(52005; "AHS First submission date"; Date)
        {
            Caption = 'First Submission Date';
            DataClassification = ToBeClassified;
        }
        field(52010; "AHS Second submission date"; Date)
        {
            Caption = 'Second Submission Date';
            DataClassification = ToBeClassified;
        }
        field(52015; "AHS Third submission date"; Date)
        {
            Caption = 'Third Submission Date';
            DataClassification = ToBeClassified;
        }
        field(52020; "AHS Interest Rate"; Decimal)
        {
            Caption = 'Interest Rate %';
            DecimalPlaces = 2;
            DataClassification = ToBeClassified;
        }
    }
    trigger OnInsert()
    begin
        if "Posting Date" < Today then
            Error('Posting Date cannot be in the past.');

        if "Due Date" < Today then
            Error('Due Date cannot be in the past.');

        if "Document Date" < Today then
            Error('Document Date cannot be in the past.');
    end;
}