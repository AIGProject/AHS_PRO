pageextension 52090 "AHS Reminder" extends "Reminder"
{
    layout
    {
        addafter("Document Date")
        {
            field("AHS First Reminder Date"; Rec."AHS First submission date")
            {
                ApplicationArea = All;
                ToolTip = 'The date of the first reminder for the customer.';

                trigger OnValidate()
                begin
                    ValidateReminderDates();
                end;
            }
            field("AHS Second Reminder Date"; Rec."AHS Second submission date")
            {
                ApplicationArea = All;
                ToolTip = 'The date of the second reminder for the customer.';

                trigger OnValidate()
                begin
                    ValidateReminderDates();
                end;
            }
            field("AHS Interest Rate"; Rec."AHS Interest Rate")
            {
                ApplicationArea = All;
                ToolTip = 'The interest rate for the customer.';
                trigger OnValidate()
                begin
                    ValidateReminderDates();
                end;
            }
        }
    }

    local procedure ValidateReminderDates()
    begin
        // Nếu có ngày 2, phải có ngày 1 và ngày 2 >= ngày 1
        if Rec."AHS Second submission date" <> 0D then begin
            if Rec."AHS First submission date" = 0D then
                Error('First Reminder Date must be entered before Second Reminder Date.');
            if Rec."AHS Second submission date" < Rec."AHS First submission date" then
                Error('Second Reminder Date must be equal to or later than First Reminder Date.');
        end;

        if Rec."AHS Interest Rate" <> 0 then
            if (Rec."AHS First submission date" = 0D) and (Rec."AHS Second submission date" = 0D) then
                Error('First Reminder Date and Second Reminder Date must be entered before Interest Rate.');
    end;

    //Global
    var
}