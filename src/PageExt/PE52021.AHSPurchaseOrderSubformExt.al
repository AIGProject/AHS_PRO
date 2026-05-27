pageextension 52021 "AHS Purchase Order Subform Ext" extends "Purchase Order Subform"
{
    layout
    {
        addafter("Line Amount")
        {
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
            field("AHS Raw Material Area"; Rec."AHS Raw Material Area")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Raw Material Area field.', Comment = '%';
                Caption = 'Vùng Nguyên Liệu';
            }
            field("AHS Number Plate"; Rec."AHS Number Plate")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Number Plate field.', Comment = '%';
            }
            field("AHS Packing Specification"; Rec."AHS Packing Specification")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Packing Specification field.', Comment = '%';
            }
            field("AHS Country/Region Origin Code"; Rec."AHS Country/Region Origin Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Country/Region Origin Code field.', Comment = '%';
            }
            field("AHS Notes"; Rec."AHS Notes")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Notes field.', Comment = '%';
            }
            field("AHS Starch %"; Rec."AHS Starch %")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Starch % field.', Comment = '%';
                Caption = 'Hàm Lượng Tinh Bột';
            }
            field("AHS Impurities %"; Rec."AHS Impurities %")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Impurities % field.', Comment = '%';
                Caption = '% Tạp Chất';
            }
            field("AHS Humidity"; Rec."AHS Humidity")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Humidity field.', Comment = '%';
                Caption = 'Độ Ẩm';
            }
            field("AHS Notes For Humdity"; Rec."AHS Notes For Humdity")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Notes For Humdity field.', Comment = '%';
                Caption = 'Ghi Chú Độ Ẩm';
            }
            field("AHS Impurities Ticket No"; Rec."AHS Impurities Ticket No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Impurities Ticket No field.', Comment = '%';
                Caption = 'Số Phiếu Tạp Chất';
            }
            field("AHS Weighing Ticket No"; Rec."AHS Weighing Ticket No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Weighing Ticket No field.', Comment = '%';
                Caption = 'Số Phiếu Cân';
            }
            field("AHS Total Weighing Time"; Rec."AHS Total Weighing Time")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Total Weighing Time field.', Comment = '%';
                Caption = 'Thời Gian Cân Tổng';
            }
            field("AHS Vehicle Weighing Time"; Rec."AHS Vehicle Weighing Time")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Vehicle Weighing Time field.', Comment = '%';
                Caption = 'Thời Gian Cân Xe';
            }
            field("AHS Checkout Time"; Rec."AHS Checkout Time")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Checkout Time field.', Comment = '%';
            }
            field("AHS Total Weighing"; Rec."AHS Total Weighing")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Total Weighing field.', Comment = '%';
                Caption = 'Tổng Khối Lượng';
            }
            field("AHS Vehicle Weighing"; Rec."AHS Vehicle Weighing")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Vehicle Weighing field.', Comment = '%';
                Caption = 'Khối Lượng Xe';
            }
        }

        modify("No.")
        {
            trigger OnBeforeValidate()
            begin
                GetMoreInfo();
            end;
        }
    }

    local procedure GetMoreInfo()
    var
        lRec_Item: Record Item;
    begin
        if Rec.Type = "Purchase Line Type"::Item then begin
            lRec_Item.SetRange("No.", Rec."No.");
            if lRec_Item.FindFirst() then begin
                Rec."AHS Country/Region Origin Code" := lRec_Item."Country/Region of Origin Code";
            end;
        end;
    end;
}