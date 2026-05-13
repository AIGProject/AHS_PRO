pageextension 52051 "AHS Lot No Info Card Ext" extends "Lot No. Information Card"
{
    layout
    {
        addlast(General)
        {
            field("AHS Sweetness Level"; Rec."AHS Sweetness Level")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Sweetness field.', Comment = '%';
            }
            field("AHS PH Level"; Rec."AHS PH Level")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS PH Level field.', Comment = '%';
            }
        }
    }

    var
}