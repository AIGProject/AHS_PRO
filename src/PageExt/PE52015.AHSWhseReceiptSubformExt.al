pageextension 52015 "AHS Whse Receipt Subform Ext" extends "Whse. Receipt Subform"
{
    layout
    {
        addlast(Control1)
        {
            field("AHS Driver"; Rec."AHS Driver")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Driver field.', Comment = '%';
            }
            field("AHS Number Plate"; Rec."AHS Number Plate")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Number Plate field.', Comment = '%';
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
        }
    }

    var
}