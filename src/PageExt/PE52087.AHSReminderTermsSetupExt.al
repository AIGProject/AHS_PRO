pageextension 52087 "AHS Reminder Terms Setup" extends "Reminder Terms Setup"
{
    layout
    {
        addafter(Description)
        {
            field("AHS Posting Group"; Rec."AHS Posting Group")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Posting Group field.', Comment = '%';
            }
        }
    }

    //Global
    var
}