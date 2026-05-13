codeunit 52005 "AHS Table Event Subscribers"
{
    trigger OnRun()
    begin

    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterValidateNoPurchaseLine', '', true, true)]
    local procedure OnAfterValidateNoPurchaseLine(var PurchaseLine: Record "Purchase Line"; var xPurchaseLine: Record "Purchase Line"; var TempPurchaseLine: Record "Purchase Line" temporary; PurchaseHeader: Record "Purchase Header")
    var
        lRec_Item: Record Item;
    begin
        lRec_Item.Reset();
        if lRec_Item.Get(PurchaseLine."No.") then begin
            PurchaseLine."AHS Country/Region Origin Code" := lRec_Item."Country/Region of Origin Code";
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnValidateNoOnAfterUpdateUnitPrice', '', true, true)]
    local procedure OnValidateNoOnAfterUpdateUnitPrice(var SalesLine: Record "Sales Line"; xSalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary)
    var
        lRec_Item: Record Item;
    begin
        lRec_Item.Reset();
        if lRec_Item.Get(SalesLine."No.") then begin
            SalesLine."NWV AHS Packing" := lRec_Item."NWV AHS Packing";
        end;
    end;

    var
}