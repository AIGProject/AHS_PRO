codeunit 52002 "AHS Code Unit Subscribers"
{
    trigger OnRun()
    begin

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Warehouse Mgt.", 'OnBeforeCreateShptLineFromSalesLine', '', true, true)]
    local procedure OnBeforeCreateShptLineFromSalesLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; WarehouseShipmentHeader: Record "Warehouse Shipment Header"; SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header")
    begin
        WarehouseShipmentLine."AHS Type Of Delivery" := SalesLine."AHS Type Of Delivery";
        WarehouseShipmentLine."AHS Packing Code" := SalesLine."AHS Packing Code";
        WarehouseShipmentLine."AHS Packing Qty" := SalesLine."AHS Packing Qty";
        WarehouseShipmentLine."AHS Carrier" := SalesLine."AHS Carrier";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", 'OnCreatePostedShptLineOnBeforePostedWhseShptLineInsert', '', true, true)]
    local procedure OnCreatePostedShptLineOnBeforePostedWhseShptLineInsert(var PostedWhseShptLine: Record "Posted Whse. Shipment Line"; WhseShptLine: Record "Warehouse Shipment Line")
    begin
        PostedWhseShptLine."AHS Type Of Delivery" := WhseShptLine."AHS Type Of Delivery";
        PostedWhseShptLine."AHS Packing Code" := WhseShptLine."AHS Packing Code";
        PostedWhseShptLine."AHS Packing Qty" := WhseShptLine."AHS Packing Qty";
        PostedWhseShptLine."AHS Driver" := WhseShptLine."AHS Driver";
        PostedWhseShptLine."AHS Driver Phone No" := WhseShptLine."AHS Driver Phone No";
        PostedWhseShptLine."AHS Number Plate" := WhseShptLine."AHS Number Plate";
        PostedWhseShptLine."AHS Trailer License Plate" := WhseShptLine."AHS Trailer License Plate";
        PostedWhseShptLine."AHS Bag Seal Number" := WhseShptLine."AHS Bag Seal Number";
        PostedWhseShptLine."AHS Seal Flexibag" := WhseShptLine."AHS Seal Flexibag";
        PostedWhseShptLine."AHS Sales Order" := WhseShptLine."AHS Sales Order";
        PostedWhseShptLine."AHS Carrier" := WhseShptLine."AHS Carrier";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeSalesShptLineInsert', '', true, true)]
    local procedure OnBeforeSalesShptLineInsert(var SalesShptLine: Record "Sales Shipment Line"; SalesShptHeader: Record "Sales Shipment Header"; SalesLine: Record "Sales Line"; CommitIsSuppressed: Boolean; PostedWhseShipmentLine: Record "Posted Whse. Shipment Line"; SalesHeader: Record "Sales Header"; WhseShip: Boolean; WhseReceive: Boolean; ItemLedgShptEntryNo: Integer; xSalesLine: record "Sales Line"; var TempSalesLineGlobal: record "Sales Line" temporary; var IsHandled: Boolean)
    begin
        SalesShptLine."AHS Type Of Delivery" := PostedWhseShipmentLine."AHS Type Of Delivery";
        SalesShptLine."AHS Packing Code" := PostedWhseShipmentLine."AHS Packing Code";
        SalesShptLine."AHS Packing Qty" := PostedWhseShipmentLine."AHS Packing Qty";
        SalesShptLine."AHS Driver" := PostedWhseShipmentLine."AHS Driver";
        SalesShptLine."AHS Driver Phone No" := PostedWhseShipmentLine."AHS Driver Phone No";
        SalesShptLine."AHS Number Plate" := PostedWhseShipmentLine."AHS Number Plate";
        SalesShptLine."AHS Trailer License Plate" := PostedWhseShipmentLine."AHS Trailer License Plate";
        SalesShptLine."AHS Bag Seal Number" := PostedWhseShipmentLine."AHS Bag Seal Number";
        SalesShptLine."AHS Seal Flexibag" := PostedWhseShipmentLine."AHS Seal Flexibag";
        SalesShptLine."AHS Carrier" := PostedWhseShipmentLine."AHS Carrier";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purchases Warehouse Mgt.", 'OnPurchLine2ReceiptLineOnAfterUpdateReceiptLine', '', true, true)]
    local procedure OnPurchLine2ReceiptLineOnAfterUpdateReceiptLine(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; var WhseReceiptHeader: Record "Warehouse Receipt Header"; PurchaseLine: Record "Purchase Line")
    begin
        WarehouseReceiptLine."AHS Number Plate" := PurchaseLine."AHS Number Plate";
        WarehouseReceiptLine."AHS Starch %" := PurchaseLine."AHS Starch %";
        WarehouseReceiptLine."AHS Starch" := PurchaseLine."AHS Starch";
        WarehouseReceiptLine."AHS Impurities %" := PurchaseLine."AHS Impurities %";
        WarehouseReceiptLine."AHS Humidity" := PurchaseLine."AHS Humidity";
        WarehouseReceiptLine."AHS Notes For Humdity" := PurchaseLine."AHS Notes For Humdity";
        WarehouseReceiptLine."AHS Impurities Ticket No" := PurchaseLine."AHS Impurities Ticket No";
        WarehouseReceiptLine."AHS Total Weighing Time" := PurchaseLine."AHS Total Weighing Time";
        WarehouseReceiptLine."AHS Vehicle Weighing Time" := PurchaseLine."AHS Vehicle Weighing Time";
        WarehouseReceiptLine."AHS Checkout Time" := PurchaseLine."AHS Checkout Time";
        WarehouseReceiptLine."AHS Total Weighing" := PurchaseLine."AHS Total Weighing";
        WarehouseReceiptLine."AHS Vehicle Weighing" := PurchaseLine."AHS Vehicle Weighing";
        WarehouseReceiptLine."AHS Weighing Ticket No" := PurchaseLine."AHS Weighing Ticket No";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", 'OnBeforePostedWhseRcptLineInsert', '', true, true)]
    local procedure OnBeforePostedWhseRcptLineInsert(var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; WarehouseReceiptLine: Record "Warehouse Receipt Line")
    begin
        PostedWhseReceiptLine."AHS Driver" := WarehouseReceiptLine."AHS Driver";
        PostedWhseReceiptLine."AHS Number Plate" := WarehouseReceiptLine."AHS Number Plate";
        PostedWhseReceiptLine."AHS Starch %" := WarehouseReceiptLine."AHS Starch %";
        PostedWhseReceiptLine."AHS Starch" := WarehouseReceiptLine."AHS Starch";
        PostedWhseReceiptLine."AHS Impurities %" := WarehouseReceiptLine."AHS Impurities %";
        PostedWhseReceiptLine."AHS Humidity" := WarehouseReceiptLine."AHS Humidity";
        PostedWhseReceiptLine."AHS Notes For Humdity" := WarehouseReceiptLine."AHS Notes For Humdity";
        PostedWhseReceiptLine."AHS Sales Order" := WarehouseReceiptLine."AHS Sales Order";
        PostedWhseReceiptLine."AHS Impurities Ticket No" := WarehouseReceiptLine."AHS Impurities Ticket No";
        PostedWhseReceiptLine."AHS Total Weighing Time" := WarehouseReceiptLine."AHS Total Weighing Time";
        PostedWhseReceiptLine."AHS Vehicle Weighing Time" := WarehouseReceiptLine."AHS Vehicle Weighing Time";
        PostedWhseReceiptLine."AHS Checkout Time" := WarehouseReceiptLine."AHS Checkout Time";
        PostedWhseReceiptLine."AHS Total Weighing" := WarehouseReceiptLine."AHS Total Weighing";
        PostedWhseReceiptLine."AHS Vehicle Weighing" := WarehouseReceiptLine."AHS Vehicle Weighing";
        PostedWhseReceiptLine."AHS Weighing Ticket No" := WarehouseReceiptLine."AHS Weighing Ticket No";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePurchRcptLineInsert', '', true, true)]
    local procedure OnBeforePurchRcptLineInsert(var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchRcptHeader: Record "Purch. Rcpt. Header"; var PurchLine: Record "Purchase Line"; CommitIsSupressed: Boolean; PostedWhseRcptLine: Record "Posted Whse. Receipt Line"; var IsHandled: Boolean; ItemLedgShptEntryNo: Integer)
    begin
        PurchRcptLine."AHS Driver" := PostedWhseRcptLine."AHS Driver";
        PurchRcptLine."AHS Number Plate" := PostedWhseRcptLine."AHS Number Plate";
        PurchRcptLine."AHS Starch %" := PostedWhseRcptLine."AHS Starch %";
        PurchRcptLine."AHS Starch" := PostedWhseRcptLine."AHS Starch";
        PurchRcptLine."AHS Impurities %" := PostedWhseRcptLine."AHS Impurities %";
        PurchRcptLine."AHS Humidity" := PostedWhseRcptLine."AHS Humidity";
        PurchRcptLine."AHS Notes For Humdity" := PostedWhseRcptLine."AHS Notes For Humdity";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Transfer Warehouse Mgt.", 'OnBeforeCreateShptLineFromTransLine', '', true, true)]
    local procedure OnBeforeCreateShptLineFromTransLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; WarehouseShipmentHeader: Record "Warehouse Shipment Header"; TransferLine: Record "Transfer Line"; TransferHeader: Record "Transfer Header")
    begin
        WarehouseShipmentLine."AHS Sales Order" := TransferLine."AHS Sales Order";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Shipment", 'OnBeforeCreatePostedShptLineFromWhseShptLine', '', true, true)]
    local procedure OnBeforeCreatePostedShptLineFromWhseShptLine(var TransShptLine: Record "Transfer Shipment Line"; var WhseShptLine: Record "Warehouse Shipment Line"; var PostedWhseShptHeader: Record "Posted Whse. Shipment Header"; var PostedWhseShptLine: Record "Posted Whse. Shipment Line"; var TempWhseSplitSpecification: Record "Tracking Specification" temporary; var IsHandled: Boolean; var WhseJnlRegisterLine: Codeunit "Whse. Jnl.-Register Line"; var WhsePostShpt: Codeunit "Whse.-Post Shipment")
    begin
        TransShptLine."AHS Sales Order" := WhseShptLine."AHS Sales Order";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Transfer Warehouse Mgt.", 'OnBeforeUpdateRcptLineFromTransLine', '', true, true)]
    local procedure OnBeforeUpdateRcptLineFromTransLine(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; TransferLine: Record "Transfer Line")
    begin
        WarehouseReceiptLine."AHS Sales Order" := TransferLine."AHS Sales Order";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", 'OnBeforeInsertTransRcptLine', '', true, true)]
    local procedure OnBeforeInsertTransRcptLine(var TransRcptLine: Record "Transfer Receipt Line"; TransLine: Record "Transfer Line"; CommitIsSuppressed: Boolean; PreviewMode: Boolean; var IsHandled: Boolean; TransferReceiptHeader: Record "Transfer Receipt Header")
    begin
        TransRcptLine."AHS Sales Order" := TransLine."AHS Sales Order";
    end;
}