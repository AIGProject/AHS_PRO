tableextension 52016 "AHS Sales Header Ext" extends "Sales Header"
{
    fields
    {
        field(52005; "AHS Number Plate"; Code[20]) { Caption = 'AHS Number Plate'; }
        field(52010; "AHS Notify"; Text[250]) { Caption = 'AHS Notify'; }
        field(52015; "AHS Proforma Invoice"; Text[50]) { Caption = 'AHS Proforma Invoice'; }
        field(52020; "AHS Prepayment %"; Decimal)
        {
            Caption = 'AHS Prepayment %';
            MinValue = 0;
            MaxValue = 100;
            DecimalPlaces = 0 : 2;

            trigger OnValidate()
            var
                lRec_SL: Record "Sales Line";
            begin
                if "AHS Prepayment %" <> 0 then begin
                    lRec_SL.SetRange("Document Type", "Sales Document Type"::Order);
                    lRec_SL.SetRange("Document No.", Rec."No.");
                    lRec_SL.CalcSums("Line Amount");
                    if lRec_SL.FindFirst() then
                        "AHS Prepayment Amount" := lRec_SL."Line Amount" * "AHS Prepayment %" / 100;
                end else
                    "AHS Prepayment Amount" := 0;
            end;
        }
        field(52025; "AHS Prepayment Amount"; Decimal)
        {
            Caption = 'AHS Prepayment Amount';

            trigger OnValidate()
            var
                lRec_SL: Record "Sales Line";
            begin
                if "AHS Prepayment Amount" <> 0 then begin
                    lRec_SL.SetRange("Document Type", "Sales Document Type"::Order);
                    lRec_SL.SetRange("Document No.", Rec."No.");
                    lRec_SL.CalcSums("Line Amount");
                    if lRec_SL.FindFirst() then
                        "AHS Prepayment %" := "AHS Prepayment Amount" * 100 / lRec_SL."Line Amount";
                end else
                    "AHS Prepayment %" := 0;
            end;
        }
        field(52030; "AHS Receipt Partner"; Code[20])
        {
            Caption = 'AHS Receipt Partner';
            TableRelation = "NWV AHS Port Of Loading";
        }
        field(52035; "AHS Receipt Contact Partner"; Text[150])
        {
            Caption = 'AHS Receipt Contact Partner';
        }
    }
}