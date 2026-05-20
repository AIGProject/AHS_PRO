tableextension 52056 "AHS Transfer Line Ext" extends "Transfer Line"
{
    fields
    {
        field(52005; "AHS Sales Order"; Code[20])
        {
            Caption = 'AHS Sales Order';
            DataClassification = CustomerContent;
            // TableRelation = "Sales Line"."Document No." where("No." = field("Item No."), "Outstanding Quantity" = filter(<> 0));
        }
        field(52010; "AHS Sales Order Line"; Integer)
        {
            Caption = 'AHS Sales Order Line';
            DataClassification = CustomerContent;
            TableRelation = "Sales Line"."Line No." where("Document No." = field("AHS Sales Order"), "No." = field("Item No."), "Outstanding Quantity" = filter(<> 0));
        }
    }
}