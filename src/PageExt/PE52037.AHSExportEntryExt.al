pageextension 52037 "AHS Export Entry Ext" extends "NWV AHS Export Entry Mgt"
{
    // PromotedActionCategories = 'New,Process,Report,View Document Require';

    layout
    {
        addlast(General)
        {
            field("AHS Number Plate"; Rec."AHS Number Plate")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Number Plate field.', Comment = '%';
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
        addbefore("NWV AHS Customer")
        {
            field("AHS Location Code"; Rec."AHS Location Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Location Code field.', Comment = '%';
            }
            field("AHS VAT Bus Posting Group"; Rec."AHS VAT Bus Posting Group")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS VAT Bus Posting Group field.', Comment = '%';

                trigger OnDrillDown()
                begin
                    Error('');
                end;
            }
            field("AHS VAT Bus Posting Group Desc"; Rec."AHS VAT Bus Posting Group Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS VAT Bus Posting Group Desc field.', Comment = '%';

                trigger OnDrillDown()
                begin
                    Error('');
                end;
            }
        }
        addafter("Container No./ Seal No.")
        {
            field("AHS Port of loading"; Rec."AHS Port of loading")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Port of loading field.', Comment = '%';
            }
            field("AHS Port of discharge"; Rec."AHS Port of discharge")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Port of discharge field.', Comment = '%';
            }
            field("AHS Place Of Delivery"; Rec."AHS Place Of Delivery")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Place Of Delivery field.', Comment = '%';
            }
            field("AHS Actual Container No"; Rec."AHS Actual Container No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Actual Container No field.', Comment = '%';
            }
            field("AHS Actual Seal No"; Rec."AHS Actual Seal No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Actual Container No field.', Comment = '%';
            }
            field("AHS PO No"; Rec."AHS PO No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS PO No field.', Comment = '%';
                DrillDown = false;
            }
            // field("AHS Volume Cont Export"; Rec."AHS Volume Cont Export")
            // {
            //     ApplicationArea = All;
            //     ToolTip = 'Specifies the value of the AHS Volume Cont Export field.', Comment = '%';
            //     Visible = false;
            // }
        }
        addafter("Volume Cont")
        {
            field("AHS Tare"; Rec."AHS Tare")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Tare field.', Comment = '%';
                Editable = false;
            }
        }
        addafter("NWV AHS IsSendOriginalCTUSCAN")
        {
            field("AHS Is Phyto"; Rec."AHS Is Phyto")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Is Phyto field.', Comment = '%';
            }
            field("AHS Other Document"; Rec."AHS Other Document")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Other Document field.', Comment = '%';
            }
        }
        addafter("Gross Weight")
        {
            field("AHS Gross Weight"; Rec."AHS Gross Weight")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Gross Weight field.', Comment = '%';
            }
            field("AHS Net Weight"; Rec."AHS Net Weight")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Net Weight field.', Comment = '%';
            }
        }
        addafter("Product Name")
        {
            field("AHS Description 2"; Rec."AHS Description 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Description 2 field.', Comment = '%';

                trigger OnDrillDown()
                begin
                    Error('');
                end;
            }
        }
        addafter("Loading date")
        {
            field("AHS Requested Delivery To Date"; Rec."AHS Requested Delivery To Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Requested Delivery To Date field.', Comment = '%';
                Editable = false;
            }
        }
        // moveafter("AHS Is Phyto"; "NWV AHS Is CO")
        // moveafter("NWV AHS Is CO"; "C/O")
        modify("Gross Weight")
        {
            Visible = false;
        }
    }

    actions
    {
        addlast(Reporting)
        {
            action("AHS Commercial Invoice")
            {
                ApplicationArea = All;
                Caption = 'AHS Commercial Invoice';
                Image = Report;
                ToolTip = 'Generate AHS Commercial Invoice for the selected sales orders.';
                Promoted = true;
                PromotedCategory = Report;
                PromotedOnly = true;

                trigger OnAction()
                var
                    rp: Report "AHS Commercial Invoice";
                begin
                    rp.SetParameters(Rec."SO Number");
                    rp.RunModal();
                end;
            }
            action("AHS Packing List")
            {
                Caption = 'AHS Packing List';
                ApplicationArea = All;
                Image = Report;
                ToolTip = 'Generate AHS Packing List for the selected sales orders.';
                Promoted = true;
                PromotedCategory = Report;
                PromotedOnly = true;

                trigger OnAction()
                var
                    rp: Report "AHS Packing List";
                begin
                    rp.SetParameters(Rec."SO Number");
                    rp.RunModal();
                end;
            }
            action("AHS Shipping Instruction")
            {
                Caption = 'AHS Shipping Instruction';
                ApplicationArea = All;
                Image = Report;
                ToolTip = 'Generate AHS Shipping Instruction for the selected sales orders.';
                Promoted = true;
                PromotedCategory = Report;
                PromotedOnly = true;

                trigger OnAction()
                var
                    rp: Report "AHS Shipping Instruction";
                begin
                    rp.SetParameters(Rec."SO Number");
                    rp.RunModal();
                end;
            }
        }
        addafter("NWV AHS GetData")
        {
            action("AHS Get Data")
            {
                ApplicationArea = All;
                Caption = 'AHS Get Data';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = GetOrder;

                trigger OnAction()
                var
                    lTotalRow: Integer;
                begin
                    lTotalRow := AHS_GetDatafromSalesOrder();
                    Message('Total row processed: %1', lTotalRow);
                end;
            }
        }
        modify("NWV AHS GetData")
        {
            Visible = false;
        }
    }

    procedure AHS_GetDatafromSalesOrder() ReturnTotal: Integer
    var
        lRec_SalesHeader: Record "Sales Header";
        lRec_SalesHdrUpdate: Record "Sales Header";
        lRec_SalesLine: Record "Sales Line";
        lRec_ExportEntry: Record "NWV AHS Export Entry Mgt";
        lRec_Item: Record Item;
        lRec_LastExportEntry: Record "NWV AHS Export Entry Mgt";
        lEntryNo: Integer;
    begin
        lRec_SalesHeader.Reset();
        lRec_SalesHeader.SetRange("Document Type", lRec_SalesHeader."Document Type"::Order);
        lRec_SalesHeader.SetFilter(Status, '%1|%2|%3', lRec_SalesHeader.Status::Released, lRec_SalesHeader.Status::"NWV AHS Invoiced", lRec_SalesHeader.Status::"NWV AHS Shipped");
        if lRec_SalesHeader.FindSet() then
            repeat
                if not lRec_SalesHeader."NWV AHS Is Created Export" or lRec_SalesHeader."NWV AHS Is Update Export" then begin
                    lRec_SalesLine.SetRange("Document Type", lRec_SalesHeader."Document Type");
                    lRec_SalesLine.SetRange("Document No.", lRec_SalesHeader."No.");
                    lRec_SalesLine.SetRange(Type, lRec_SalesLine.Type::Item);
                    if lRec_SalesLine.FindSet() then
                        repeat
                            lRec_Item.Get(lRec_SalesLine."No.");
                            Clear(lRec_ExportEntry);
                            lRec_ExportEntry.Reset();
                            lRec_ExportEntry.SetRange("SO Number", lRec_SalesLine."Document No.");
                            lRec_ExportEntry.SetRange("Line No.", lRec_SalesLine."Line No.");
                            if not lRec_ExportEntry.FindFirst() then begin

                                lRec_LastExportEntry.Reset();
                                if lRec_LastExportEntry.FindLast() then
                                    lEntryNo := lRec_LastExportEntry."Entry No.";

                                lRec_ExportEntry.Reset();
                                // lRec_ExportEntry.FindLast();
                                lRec_ExportEntry.Init();
                                lRec_ExportEntry."Entry No." := lEntryNo + 1;
                                lRec_ExportEntry."SO Number" := lRec_SalesHeader."No.";
                                lRec_ExportEntry."Line No." := lRec_SalesLine."Line No.";
                                lRec_ExportEntry."NWV AHS Sales Contract" := lRec_SalesHeader."NWV AHS Contract No.";
                                lRec_ExportEntry."NWV AHS Invoice No." := lRec_SalesHeader."NWV AHS Invoice No.";
                                lRec_ExportEntry."NWV AHS Customer" := lRec_SalesHeader."Sell-to Customer Name";
                                lRec_ExportEntry."NWV AHS Customer Ship to" := lRec_SalesHeader."Ship-to Name";
                                lRec_ExportEntry."NWV AHS Item No." := lRec_SalesLine."No.";
                                lRec_ExportEntry."Product Name" := lRec_SalesLine.Description;
                                lRec_ExportEntry."Packing Size" := lRec_SalesLine."NWV AHS Packing Size";
                                lRec_ExportEntry.Packing := lRec_SalesLine."NWV AHS Packing";
                                lRec_ExportEntry.Quantity := lRec_SalesLine.Quantity;
                                lRec_ExportEntry."Unit of Measure Code" := lRec_SalesLine."Unit of Measure Code";
                                lRec_ExportEntry."Unit Price" := lRec_SalesLine."Unit Price";
                                lRec_ExportEntry."Currency Code" := lRec_SalesLine."Currency Code";
                                lRec_ExportEntry.Amount := lRec_SalesLine.Amount;
                                lRec_ExportEntry."Shipment Method Code" := lRec_SalesHeader."Shipment Method Code";
                                lRec_ExportEntry."Payment Terms Code" := lRec_SalesHeader."Payment Terms Code";
                                lRec_ExportEntry."Sell-to Country/Region Code" := lRec_SalesHeader."Sell-to Country/Region Code";
                                lRec_ExportEntry."Booking No" := lRec_SalesHeader."NWV AHS Booking No";
                                lRec_ExportEntry."Line/Forwarder" := lRec_SalesHeader."Shipping Agent Code";
                                lRec_ExportEntry."Actual Export Quantity" := lRec_SalesLine."Qty. Shipped (Base)";
                                lRec_ExportEntry."Unit of Measure Code" := lRec_SalesLine."Unit of Measure Code";
                                // lRec_ExportEntry."Gross Weight" := lRec_SalesLine."Gross Weight";
                                lRec_ExportEntry."NWV AHS Is HEALTH" := lRec_SalesHeader."NWV AHS Is HEALTH";
                                lRec_ExportEntry."NWV AHS Is FUMI" := lRec_SalesHeader."NWV AHS Is FUMI";
                                lRec_ExportEntry."NWV AHS Is PHYTO" := lRec_SalesHeader."NWV AHS Is PHYTO";
                                lRec_ExportEntry."NWV AHS Is CO" := lRec_SalesHeader."NWV AHS Is CO";
                                lRec_ExportEntry."NWV AHS Is Insurance" := lRec_SalesHeader."NWV AHS Is Insurance";
                                lRec_ExportEntry."NWV AHS IsSendOriginalCTUSCAN" := lRec_SalesHeader."NWV AHS IsSendOriginalCTUSCAN";
                                lRec_ExportEntry."NWV AHS ETD Date" := lRec_SalesHeader."NWV AHS ETD Date";
                                lRec_ExportEntry."NWV AHS ETA Date" := lRec_SalesHeader."NWV AHS ETA Date";
                                lRec_ExportEntry."Container No./ Seal No." := lRec_SalesHeader."NWV AHS Container No" + '/' + lRec_SalesHeader."NWV AHS Seal No.";
                                //NRA 119
                                lRec_ExportEntry."Gen. Bus. Posting Group" := lRec_SalesLine."Gen. Bus. Posting Group";
                                lRec_ExportEntry."Gross Weight" := lRec_SalesLine.Quantity * lRec_SalesLine."Gross Weight";
                                lRec_ExportEntry."AHS Gross Weight" := lRec_SalesLine.Quantity * lRec_SalesLine."Gross Weight";
                                lRec_ExportEntry."AHS Net Weight" := lRec_SalesLine.Quantity * lRec_SalesLine."Net Weight";
                                //NRA 119
                                lRec_ExportEntry."Shipment Date" := lRec_SalesLine."Shipment Date";
                                lRec_ExportEntry.Insert(true);
                                ReturnTotal += 1;
                            end else begin
                                if lRec_ExportEntry.Status = lRec_ExportEntry.Status::"Not Booked" then begin
                                    lRec_ExportEntry."NWV AHS Sales Contract" := lRec_SalesHeader."NWV AHS Contract No.";
                                    lRec_ExportEntry."NWV AHS Invoice No." := lRec_SalesHeader."NWV AHS Invoice No.";
                                    lRec_ExportEntry."NWV AHS Customer" := lRec_SalesHeader."Sell-to Customer Name";
                                    lRec_ExportEntry."NWV AHS Customer Ship to" := lRec_SalesHeader."Ship-to Name";
                                    lRec_ExportEntry."NWV AHS Item No." := lRec_SalesLine."No.";
                                    lRec_ExportEntry."Product Name" := lRec_SalesLine.Description;
                                    lRec_ExportEntry."Packing Size" := lRec_SalesLine."NWV AHS Packing Size";
                                    lRec_ExportEntry.Packing := lRec_SalesLine."NWV AHS Packing";
                                    lRec_ExportEntry.Quantity := lRec_SalesLine.Quantity;
                                    lRec_ExportEntry."Unit of Measure Code" := lRec_SalesLine."Unit of Measure Code";
                                    lRec_ExportEntry."Unit Price" := lRec_SalesLine."Unit Price";
                                    lRec_ExportEntry."Currency Code" := lRec_SalesLine."Currency Code";
                                    lRec_ExportEntry.Amount := lRec_SalesLine.Amount;
                                    lRec_ExportEntry."Shipment Method Code" := lRec_SalesHeader."Shipment Method Code";
                                    lRec_ExportEntry."Payment Terms Code" := lRec_SalesHeader."Payment Terms Code";
                                    lRec_ExportEntry."Sell-to Country/Region Code" := lRec_SalesHeader."Sell-to Country/Region Code";
                                    lRec_ExportEntry."Booking No" := lRec_SalesHeader."NWV AHS Booking No";
                                    lRec_ExportEntry."Line/Forwarder" := lRec_SalesHeader."Shipping Agent Code";
                                    lRec_ExportEntry."Actual Export Quantity" := lRec_SalesLine."Qty. Shipped (Base)";
                                    lRec_ExportEntry."Unit of Measure Code" := lRec_SalesLine."Unit of Measure Code";
                                    // lRec_ExportEntry."Gross Weight" := lRec_SalesLine."Gross Weight";
                                    lRec_ExportEntry."NWV AHS Is HEALTH" := lRec_SalesHeader."NWV AHS Is HEALTH";
                                    lRec_ExportEntry."NWV AHS Is FUMI" := lRec_SalesHeader."NWV AHS Is FUMI";
                                    lRec_ExportEntry."NWV AHS Is PHYTO" := lRec_SalesHeader."NWV AHS Is PHYTO";
                                    lRec_ExportEntry."NWV AHS Is CO" := lRec_SalesHeader."NWV AHS Is CO";
                                    lRec_ExportEntry."NWV AHS Is Insurance" := lRec_SalesHeader."NWV AHS Is Insurance";
                                    lRec_ExportEntry."NWV AHS IsSendOriginalCTUSCAN" := lRec_SalesHeader."NWV AHS IsSendOriginalCTUSCAN";
                                    lRec_ExportEntry."NWV AHS ETD Date" := lRec_SalesHeader."NWV AHS ETD Date";
                                    lRec_ExportEntry."NWV AHS ETA Date" := lRec_SalesHeader."NWV AHS ETA Date";
                                    lRec_ExportEntry."Container No./ Seal No." := lRec_SalesHeader."NWV AHS Container No" + '/' + lRec_SalesHeader."NWV AHS Seal No.";
                                    //NRA 119
                                    lRec_ExportEntry."Gen. Bus. Posting Group" := lRec_SalesLine."Gen. Bus. Posting Group";
                                    lRec_ExportEntry."Gross Weight" := lRec_SalesLine.Quantity * lRec_SalesLine."Gross Weight";
                                    lRec_ExportEntry."AHS Gross Weight" := lRec_SalesLine.Quantity * lRec_SalesLine."Gross Weight";
                                    lRec_ExportEntry."AHS Net Weight" := lRec_SalesLine.Quantity * lRec_SalesLine."Net Weight";
                                    //NRA 119
                                    lRec_ExportEntry."Shipment Date" := lRec_SalesLine."Shipment Date";
                                    lRec_ExportEntry.Modify();
                                    ReturnTotal += 1;
                                end;
                            end;
                        until lRec_SalesLine.Next() = 0;

                    lRec_SalesHdrUpdate := lRec_SalesHeader;
                    lRec_SalesHdrUpdate."NWV AHS Is Created Export" := true;
                    lRec_SalesHdrUpdate."NWV AHS Is Update Export" := false;
                    lRec_SalesHdrUpdate.Modify();
                end;
            until lRec_SalesHeader.Next() = 0;
    end;
}