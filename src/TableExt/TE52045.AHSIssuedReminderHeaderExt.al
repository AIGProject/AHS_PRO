tableextension 52045 "AHS Issued Reminder Header Ext" extends "Issued Reminder Header"
{
    fields
    {
        field(52005; "AHS First submission date"; Date)
        {
            Caption = 'AHS First Submission Date';
            DataClassification = ToBeClassified;
        }
        field(52010; "AHS Second submission date"; Date)
        {
            Caption = 'AHS Second Submission Date';
            DataClassification = ToBeClassified;
        }
        field(52015; "AHS Third submission date"; Date)
        {
            Caption = 'AHS Third Submission Date';
            DataClassification = ToBeClassified;
        }
        field(52020; "AHS Interest Rate"; Decimal)
        {
            Caption = 'AHS Interest Rate %';
            DecimalPlaces = 2;
            DataClassification = ToBeClassified;
        }
    }

    procedure SetLayoutCollectionLetter(var RecLIssuedReminderHeader: Record "Issued Reminder Header")
    var
        ReportLayoutSelection: Record "Report Layout Selection";
    begin
        // Lần 1
        if (RecLIssuedReminderHeader."AHS First submission date" = 0D)
        and (RecLIssuedReminderHeader."AHS Second submission date" = 0D) then begin
            ReportLayoutSelection.SetTempLayoutSelectedName('CollectionLetter1');
            Commit();
            Report.Run(Report::"AHS Collection Letter", true, true, RecLIssuedReminderHeader);
            // ReportLayoutSelection.SetTempLayoutSelectedName('');
        end;

        // Lần 2 Để thực hiện thư nhắc nợ lần 2, AR điền thông tin ngày gửi thư nhắc nợ lần 1
        if (RecLIssuedReminderHeader."AHS First submission date" <> 0D) and (RecLIssuedReminderHeader."AHS Second submission date" = 0D) then begin
            ReportLayoutSelection.SetTempLayoutSelectedName('CollectionLetter2');
            Commit();
            Report.Run(Report::"AHS Collection Letter", true, true, RecLIssuedReminderHeader);
            // ReportLayoutSelection.SetTempLayoutSelectedName('');
        end;

        // Lần 3 Để thực hiện thư nhắc nợ lần 3, AR điền thông tin ngày gửi thư nhắc nợ lần 1, 2
        if (RecLIssuedReminderHeader."AHS First submission date" <> 0D) and (RecLIssuedReminderHeader."AHS Second submission date" <> 0D) then begin
            ReportLayoutSelection.SetTempLayoutSelectedName('CollectionLetter3');
            Report.Run(Report::"AHS Collection Letter", true, true, RecLIssuedReminderHeader);
            // ReportLayoutSelection.SetTempLayoutSelectedName('');
        end;
    end;
}