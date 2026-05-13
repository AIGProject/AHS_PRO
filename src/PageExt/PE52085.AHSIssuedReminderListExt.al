pageextension 52085 "AHS Issued Reminder List" extends "Issued Reminder List"
{
    layout
    {
        // Add changes to page layout here
        addafter("Canceled")
        {
            field("Document Date"; Rec."Document Date")
            {
                ApplicationArea = All;
                ToolTip = 'The date of the document for the customer.';
            }
            field("Posting Date"; Rec."Posting Date")
            {
                ApplicationArea = All;
                ToolTip = 'The date of the posting for the customer.';
            }
            field("AHS First Reminder Date"; Rec."AHS First submission date")
            {
                ApplicationArea = All;
                ToolTip = 'The date of the first reminder for the customer.';
            }
            field("AHS Second Reminder Date"; Rec."AHS Second submission date")
            {
                ApplicationArea = All;
                ToolTip = 'The date of the second reminder for the customer.';
            }
            field("AHS Interest Rate"; Rec."AHS Interest Rate")
            {
                ApplicationArea = All;
                ToolTip = 'The interest rate for the customer.';
            }
        }
    }

    actions
    {
        addafter(MarkAsSent)
        {
            action("Collection Letter")
            {
                ApplicationArea = All;
                Caption = 'Thư đề nghị thanh toán';
                Image = Report;
                ToolTip = 'Executes the Thư đề nghị thanh toán action.';
                trigger OnAction()
                var
                    RecLIssuedReminderHeader: Record "Issued Reminder Header";
                begin
                    RecLIssuedReminderHeader.Reset();
                    RecLIssuedReminderHeader.SetRange("No.", Rec."No.");
                    RecLIssuedReminderHeader.FindFirst();
                    Rec.SetLayoutCollectionLetter(RecLIssuedReminderHeader);
                end;
            }
        }
        addafter(MarkAsSent_Promoted)
        {
            actionref(BLACCCollectionLetter_Promoted; "Collection Letter")
            {
            }
        }
    }

    //Global
    var
}