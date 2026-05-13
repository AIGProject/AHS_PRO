pageextension 52050 "AHS Whse Shipment Subform Ext" extends "Whse. Shipment Subform"
{
    layout
    {
        addbefore("NWV AHS Container No")
        {
            field("AHS Carrier"; Rec."AHS Carrier")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Carrier field.', Comment = '%';
                Caption = 'Đơn Vị Vận Chuyển';
            }
        }
        addlast(Control1)
        {
            field("AHS Type Of Delivery"; Rec."AHS Type Of Delivery")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Type Of Delivery field.', Comment = '%';
            }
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
    }

    var
        gCU_AHSGP: Codeunit "AHS General Process";
}