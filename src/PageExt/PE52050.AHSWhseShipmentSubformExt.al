pageextension 52050 "AHS Whse Shipment Subform Ext" extends "Whse. Shipment Subform"
{
    layout
    {
        addlast(Control1)
        {
            field("AHS Packing Code"; Rec."AHS Packing Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Packing Code field.', Comment = '%';

                trigger OnValidate()
                var
                begin
                    if Rec."AHS Packing Code" <> '' then Rec."AHS Packing Qty" := gCU_AHSGP.CalcPackingQty(Rec."No.", Rec."AHS Packing Code", Rec."Qty. to Ship");
                end;
            }
            field("AHS Packing Qty"; Rec."AHS Packing Qty")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Packing Qty field.', Comment = '%';
            }
        }
        addbefore("NWV AHS Container No")
        {
            field("AHS Sales Order"; Rec."AHS Sales Order")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Sales Order field.', Comment = '%';
                Editable = false;
            }
            field("AHS Sales Order Line"; Rec."AHS Sales Order Line")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Sales Order Line field.', Comment = '%';
                Editable = false;
            }
            field("AHS Type Of Delivery"; Rec."AHS Type Of Delivery")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Type Of Delivery field.', Comment = '%';
            }
            field("AHS Carrier"; Rec."AHS Carrier")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Carrier field.', Comment = '%';
                Caption = 'Đơn Vị Vận Chuyển';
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
        }
        addafter("NWV AHS Seal No.")
        {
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
        }
        modify("Qty. to Ship")
        {
            trigger OnAfterValidate()
            var
            begin
                Clear(Rec."AHS Packing Code");
                Clear(Rec."Qty. to Ship");
            end;
        }
        modify("NWV AHS Container No")
        {
            Visible = true;
        }
        modify("NWV AHS Seal No.")
        {
            Visible = true;
        }
    }

    var
        gCU_AHSGP: Codeunit "AHS General Process";
}