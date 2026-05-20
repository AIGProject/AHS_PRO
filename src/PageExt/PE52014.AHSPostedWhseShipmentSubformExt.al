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
            field("AHS Sales Order Line"; Rec."AHS Sales Order Line")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Sales Order Line field.', Comment = '%';
            }
            field("AHS Type Of Delivery"; Rec."AHS Type Of Delivery")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Type Of Delivery field.', Comment = '%';
            }
            field("AHS Driver"; Rec."AHS Driver")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Driver field.', Comment = '%';
                Caption = 'Tên Tài Xế';
            }
            field("AHS Driver Phone No"; Rec."AHS Driver Phone No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Driver Phone No field.', Comment = '%';
                Caption = 'Số ĐT Tài Xế';
            }
            field("AHS Number Plate"; Rec."AHS Number Plate")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Number Plate field.', Comment = '%';
                Caption = 'Biển Số Xe';
            }
            field("NWV AHS Container No"; Rec."NWV AHS Container No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the NWV AHS Container No field.', Comment = '%';
            }
            field("NWV AHS Seal No."; Rec."NWV AHS Seal No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the NWV AHS Seal No. field.', Comment = '%';
            }
            field("AHS Trailer License Plate"; Rec."AHS Trailer License Plate")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Trailer License Plate field.', Comment = '%';
                Caption = 'Số Mooc';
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
        }
    }

    var
}