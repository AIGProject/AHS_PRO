pageextension 52084 "AHS General Ledger Setup Ext" extends "General Ledger Setup"
{
    layout
    {
        addlast(General)
        {
            field("AHS Format Report"; Rec."AHS Format Report")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Format Report field.', Comment = '%';
            }
            field("AHS Report Language"; Rec."AHS Report Language")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Report Language field.', Comment = '%';
            }
        }
    }

    //Global
    var
}