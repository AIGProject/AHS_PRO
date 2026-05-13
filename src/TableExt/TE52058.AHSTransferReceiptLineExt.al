tableextension 52058 "AHS Transfer Receipt Line Ext" extends "Transfer Receipt Line"
{
    fields
    {
        field(52005; "AHS Sales Order"; Code[20])
        {
            Caption = 'AHS Sales Order';
            DataClassification = CustomerContent;
            TableRelation = "Sales Line"."Document No." where("No." = field("Item No."), "Outstanding Quantity" = filter(<> 0));
        }
    }
}