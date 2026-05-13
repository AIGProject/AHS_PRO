pageextension 52052 "AHS Cust Ledger Entries Ext" extends "Customer Ledger Entries"
{
    layout
    {
        addafter("Currency Code")
        {
            field(ExchRate; gDec_Field_ExchRate)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Exchange Rate field.', Comment = '%';
                DecimalPlaces = 0;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        gDec_Field_ExchRate := gCU_AHSGP.Divider(1, Rec."Adjusted Currency Factor");
    end;

    var
        gDec_Field_ExchRate: Decimal;
        gCU_AHSGP: Codeunit "AHS General Process";
}