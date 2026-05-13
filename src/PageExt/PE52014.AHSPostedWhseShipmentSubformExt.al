pageextension 52014 "AHS Posted Whse Shpt. Sub Ext" extends "Posted Whse. Shipment Subform"
{
    layout
    {
        addlast(Control1)
        {
            field("AHS Sales Order"; Rec."AHS Sales Order")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Sales Order field.', Comment = '%';
            }
            field("AHS Driver"; Rec."AHS Driver")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Driver field.', Comment = '%';
            }
            field("AHS Driver Phone No"; Rec."AHS Driver Phone No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Driver Phone No field.', Comment = '%';
            }
            field("AHS Number Plate"; Rec."AHS Number Plate")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Number Plate field.', Comment = '%';
            }
            field("AHS Trailer License Plate"; Rec."AHS Trailer License Plate")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Trailer License Plate field.', Comment = '%';
            }
            field("AHS Bag Seal Number"; Rec."AHS Bag Seal Number")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Bag Seal Number field.', Comment = '%';
            }
            field("AHS Seal Flexibag"; Rec."AHS Seal Flexibag")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Seal Flexibag field.', Comment = '%';
            }
            field("AHS Packing Code"; Rec."AHS Packing Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Packing Code field.', Comment = '%';
            }
            field("AHS Packing Qty"; Rec."AHS Packing Qty")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Packing Qty field.', Comment = '%';
            }
            field("AHS Carrier"; Rec."AHS Carrier")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Carrier field.', Comment = '%';
                Caption = 'Đơn Vị Vận Chuyển';
            }
        }
    }

    var
}