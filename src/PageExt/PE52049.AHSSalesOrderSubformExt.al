pageextension 52049 "AHS Sales Order Subform Ext" extends "Sales Order Subform"
{
    layout
    {
        addbefore("NWV AHS Container No")
        {
            field("AHS Packing Code"; Rec."AHS Packing Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Packing Code field.', Comment = '%';

                trigger OnValidate()
                var
                begin
                    if Rec."AHS Packing Code" <> '' then Rec."AHS Packing Qty" := gCU_AHSGP.CalcPackingQty(Rec."No.", Rec."AHS Packing Code", Rec.Quantity);
                end;
            }
            field("AHS Packing Qty"; Rec."AHS Packing Qty")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Packing Qty field.', Comment = '%';
            }
            field("AHS Number of Container"; Rec."AHS Number of Container")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Number of Container field.', Comment = '%';
            }
            field("AHS Delivery Vehicle Qty"; Rec."AHS Delivery Vehicle Qty")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Delivery Vehicle Qty field.', Comment = '%';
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
        addafter("Shipment Date")
        {
            field("AHS Sweetness Level"; Rec."AHS Sweetness Level")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Sweetness field.', Comment = '%';
            }
            field("AHS PH Level"; Rec."AHS PH Level")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS PH Level field.', Comment = '%';
            }
        }
        moveafter("NWV AHS Container No"; "Requested Delivery Date")
        moveafter("NWV AHS Seal No."; "Requested Delivery Date")
        modify(Quantity)
        {
            trigger OnAfterValidate()
            begin
                Clear(Rec."AHS Packing Code");
                Clear(Rec."AHS Packing Qty");
            end;
        }
    }

    var
        gCU_AHSGP: Codeunit "AHS General Process";
}