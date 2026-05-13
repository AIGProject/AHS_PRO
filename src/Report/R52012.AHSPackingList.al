report 52072 "AHS Packing List"
{
    ApplicationArea = All;
    Caption = 'AHS Packing List - R52012';
    DefaultLayout = RDLC;
    RDLCLayout = 'src/layout/R52012_AHSPackingList.rdl';
    DataAccessIntent = ReadOnly;

    dataset
    {
        dataitem(CompInfo; "Company Information")
        {
            DataItemTableView = sorting("Primary Key");

            column(CompanyName; UpperCase(Name)) { }
            // column(CompanyAddress; gBool_Field_IsOldAddress ? UpperCase("AHS Old Address") : UpperCase(Address + ' ' + "Address 2")) { }
            column(CompanyAddress; UpperCase(Address + ' ' + "Address 2")) { }
            column(CompanyPhone; "Phone No.") { }
            column(CompanyTeleFax; "Telex No.") { }
            column(VatRegNo; "VAT Registration No.") { }
            column(EMail; "E-Mail") { }
#pragma warning disable AL0432
            column(HomePage; "Home Page") { }
#pragma warning restore AL0432
            column(EnglishCompanyName; UpperCase("NWVQC English Company Name")) { }
            // column(EnglishAddress; gBool_Field_IsOldAddress ? UpperCase("AHS Old English Address") : UpperCase("NWV AHS English Address")) { }
            column(EnglishAddress; UpperCase("NWVQC English Address")) { }

            column(CompanyPic; Picture) { }
            column(CompanyPicGroupHeader; "AHS Picutre Group Header") { }
            column(CompanyPicGroupFooter; "AHS Picutre Group Footer") { }
            column(CompanyPicHeader; "AHS Picutre Header") { }
            column(CompanyPicFooter; "AHS Picutre Footer") { }

            column(BankName; UpperCase(gText_Field_BankName)) { }
            column(BankAccountNo; UpperCase(gText_Field_BankAccountNo)) { }
            column(SWIFTCode; UpperCase(gText_Field_SwiftCode)) { }
            column(BankAddress; UpperCase(gText_Field_BankAddress)) { }
            column(TilteRpt; gText_Field_TitleRpt) { }

            dataitem(AHSPTmp; "AHS Packing Tmp")
            {
                DataItemTableView = sorting("Entry No");

                // column(DocumentNo; UpperCase("Document No")) { }
                column(CustomerName; UpperCase("Customer Name")) { }
                column(SelltoAddress; UpperCase("Sell-to Address")) { }
                column(SelltoPhone; "Sell-to Phone") { }
                column(ContractNo; UpperCase("Contract No")) { }
                column(ContractSigningDate; "Contract Signing Date") { }
                column(ItemNo; "Item No") { }
                column(ItemCustom; "Item Custom") { }
                column(Quantity; Quantity) { }
                column(GrossWeight; "Gross Weight") { }
                column(NetWeight; "Net Weight") { }
                column(UOM; UOM) { }

                column(PackingNo; UpperCase(gText_Field_PackingNo)) { }
                column(PackingDate; gDate_Field_PackingDate) { }
                column(PONo; UpperCase(gText_Field_PONo)) { }
                column(PODate; gDate_Field_PODate) { }
                column(DocumentNo; UpperCase(gText_Field_InvNo)) { }
                column(InvoiceDate; gDate_Field_InvDate) { }
                column(PaymTermDesc; gText_Field_PaymTermDesc) { }
                column(ETDDate; gDate_Field_ETDDate) { }
                column(ETADate; gDate_Field_ETADate) { }
                column(BLNo; UpperCase(gText_Field_BLNo)) { }
                column(PortOfLoading; UpperCase(gText_Field_PortOfLoading)) { }
                column(PortOfDischarge; UpperCase(gText_Field_PortOfDischarge)) { }
                column(Vessel; UpperCase(gText_Field_Vessel)) { }
                column(CurrencyCode; gText_Field_CurrencyCode) { }
                column(LastLine; gBool_Field_LastLine) { }
                column(CurrencyDesc; gText_Field_CurDesc) { }
                column(CurrencyDecDesc; gText_Field_CurDescDec) { }
                column(FOBDesc; gText_Field_FOBDesc) { }
                column(ShiptoName; UpperCase(gText_Field_ShiptoName)) { }
                column(ShiptoAddress; UpperCase(gText_Field_ShiptoAddress)) { }
                column(ShiptoPhone; gText_Field_ShiptoPhone) { }
                column(Notify; UpperCase(gText_Field_Notify)) { }

                trigger OnAfterGetRecord()
                var
                begin
                    if AHSPTmp."Entry No" = gInt_LineNo then begin
                        gBool_Field_LastLine := true;
                    end else begin
                        gBool_Field_LastLine := false;
                    end;
                end;
            }
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Filter)
                {
                    field(gText_Search_SO; gText_Search_SO)
                    {
                        ApplicationArea = All;
                        Caption = 'Sales Order No';
                        NotBlank = true;
                        ShowMandatory = true;
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            gText_Field_TitleRpt := 'PACKING LIST';
            Crlf := cuTH.CRLFSeparator();
        end;
    }

    trigger OnPreReport()
    var
        lEnum_ExportEntryStatus: Enum "NWV AHS Export Entry Status";
        lRec_SSH: Record "Sales Shipment Header";
        lRec_SSL: Record "Sales Shipment Line";
        lRec_PT: Record "Payment Terms";
        lRec_BA: Record "Bank Account";
        lRec_SL: Record "Sales Line";
        lRec_EEP: Record "Entry/Exit Point";
        lRec_Currency: Record Currency;
        lRec_NWVEC: Record "NWV AHS End-Customer";
        lRec_EEM: Record "NWV AHS Export Entry Mgt";
        lText_ItemCustom: Text;
        lText_ExitPointDesc: Text;
        lDec_GW: Decimal;
        lDec_NW: Decimal;
    begin
        gRec_EEM.SetRange("SO Number", gText_Search_SO);
        gRec_EEM.SetFilter(Quantity, '<> 0');
        gRec_EEM.SetFilter(Status, '<> %1', lEnum_ExportEntryStatus::Cancel);
        if gRec_EEM.FindFirst() then begin
            gText_Field_InvNo := gRec_EEM."NWV AHS Invoice No.";
            gDate_Field_ETDDate := gRec_EEM."NWV AHS ETD Date";
            gDate_Field_ETADate := gRec_EEM."NWV AHS ETA Date";
            gText_Field_BLNo := gRec_EEM."B/L No";
            gText_Field_PortOfLoading := gRec_EEM."AHS Port of loading";
            gText_Field_PortOfDischarge := gRec_EEM."AHS Port of discharge";
            gText_Field_Vessel := gRec_EEM."Transport Unit";

            if gRec_SH.Get("Sales Document Type"::Order, gRec_EEM."SO Number") then begin
                gText_Field_PONo := gRec_SH."NWV AHS PO No.";
                gText_Field_CurrencyCode := gRec_SH."Currency Code";
                gText_Field_PackingNo := gRec_SH."NWV AHS Packing List";
                gDate_Field_InvDate := gRec_SH."Document Date";
                gDate_Field_PODate := gRec_SH."Order Date";

                if gRec_SH."AHS Notify" = '' then
                    gText_Field_Notify := 'SAMES AS CONSIGNEE'
                else
                    gText_Field_Notify := gRec_SH."AHS Notify";

                if gRec_SH."Currency Code" <> '' then begin
                    if lRec_Currency.Get(gRec_SH."Currency Code") then begin
                        gText_Field_CurDesc := lRec_Currency.Description;
                        gText_Field_CurDescDec := lRec_Currency."AHS Decimal Desc";
                    end;
                end else begin
                    gText_Field_CurDesc := 'VND';
                    gText_Field_CurDescDec := '';
                end;

                if gRec_SH."Company Bank Account Code" <> '' then begin
                    lRec_BA.SetRange("No.", gRec_SH."Company Bank Account Code");
                    if lRec_BA.FindFirst() then begin
                        gText_Field_BankName := lRec_BA.Name;
                        if lRec_BA."Bank Branch No." <> '' then gText_Field_BankName += ' - ' + lRec_BA."Bank Branch No.";
                        gText_Field_BankAddress := lRec_BA.Address;
                        gText_Field_SwiftCode := lRec_BA."SWIFT Code";
                        gText_Field_BankAccountNo := lRec_BA."Bank Account No.";
                    end;
                end;

                if gRec_SH."Shipment Method Code" <> '' then begin
                    gText_Field_FOBDesc := gRec_SH."Shipment Method Code";

                    lText_ExitPointDesc := '';
                    if gRec_SH."Exit Point" <> '' then begin
                        if lRec_EEP.Get(gRec_SH."Exit Point") then lText_ExitPointDesc := lRec_EEP.Description;
                    end;

                    case gRec_SH."Shipment Method Code" of
                        'FOB':
                            begin
                                if gText_Field_FOBDesc <> '' then
                                    gText_Field_FOBDesc += StrSubstNo(', %1', lText_ExitPointDesc)
                                else
                                    gText_Field_FOBDesc := lText_ExitPointDesc;
                            end;
                        'CIF', 'CFR':
                            begin
                                if gText_Field_FOBDesc <> '' then
                                    gText_Field_FOBDesc += StrSubstNo(', %1, %2', gText_Field_PortOfDischarge, lText_ExitPointDesc)
                                else
                                    gText_Field_FOBDesc := lText_ExitPointDesc;
                            end;
                    end;
                end;

                if gRec_SH."NWV AHS End-Customer No." <> '' then begin
                    gText_Field_ShiptoName := gRec_SH."NWV AHS End-Customer Name";
                    gText_Field_ShiptoPhone := lRec_NWVEC."AHS Phone No";

                    if (lRec_NWVEC."Ship-to Address" <> '') and (lRec_NWVEC."Ship-to Address 2" <> '') then begin
                        gText_Field_ShiptoAddress := StrSubstNo('%1, %2', lRec_NWVEC."Ship-to Address", lRec_NWVEC."Ship-to Address 2");
                    end else begin
                        if lRec_NWVEC."Ship-to Address" <> '' then
                            gText_Field_ShiptoAddress := lRec_NWVEC."Ship-to Address"
                        else
                            gText_Field_ShiptoAddress := lRec_NWVEC."Ship-to Address 2";
                    end;
                end else begin
                    gText_Field_ShiptoName := gRec_SH."Ship-to Name";
                    gText_Field_ShiptoPhone := gRec_SH."Ship-to Phone No.";

                    if (gRec_SH."Ship-to Address" <> '') and (gRec_SH."Ship-to Address 2" <> '') then begin
                        gText_Field_ShiptoAddress := StrSubstNo('%1, %2', gRec_SH."Ship-to Address", gRec_SH."Ship-to Address 2");
                    end else begin
                        if gRec_SH."Ship-to Address" <> '' then
                            gText_Field_ShiptoAddress := gRec_SH."Ship-to Address"
                        else
                            gText_Field_ShiptoAddress := gRec_SH."Ship-to Address 2";
                    end;
                end;
            end;

            if lRec_PT.Get(gRec_SH."Payment Terms Code") then gText_Field_PaymTermDesc := lRec_PT."AHS English Description";

            lRec_SSH.SetRange("Order No.", gRec_EEM."SO Number");
            if lRec_SSH.FindSet() then
                repeat
                    lRec_SSL.SetRange("Document No.", lRec_SSH."No.");
                    lRec_SSL.SetFilter(Quantity, '<> 0');
                    if lRec_SSL.FindSet() then
                        repeat
                            lRec_SL.Reset();
                            lRec_SL.SetRange("Document No.", lRec_SSL."Order No.");
                            lRec_SL.SetRange(Type, "Sales Line Type"::Item);
                            lRec_SL.SetRange("Line No.", lRec_SSL."Order Line No.");
                            if lRec_SL.FindFirst() then lText_ItemCustom := BuildItem(lRec_SL);

                            lDec_GW := 0;
                            lDec_NW := 0;
                            lRec_EEM.SetRange("SO Number", gText_Search_SO);
                            lRec_EEM.SetRange("Line No.", lRec_SSL."Order Line No.");
                            lRec_EEM.SetFilter(Status, '<> %1', lEnum_ExportEntryStatus::Cancel);
                            if lRec_EEM.FindFirst() then begin
                                lDec_GW := lRec_EEM."AHS Gross Weight";
                                lDec_NW := lRec_EEM."AHS Net Weight";
                            end;

                            AHSPTmp.Reset();
                            AHSPTmp.SetRange("Item No", lRec_SL."No.");
                            if AHSPTmp.FindFirst() then begin
                                ModifyData(lRec_SSL, lText_ItemCustom, lDec_GW, lDec_NW);
                            end else begin
                                InitData(lRec_SSL, lText_ItemCustom, lDec_GW, lDec_NW);
                            end;
                        until lRec_SSL.Next() < 1;
                until lRec_SSH.Next() < 1;
        end;
    end;

    local procedure InitData(ipRec_SSL: Record "Sales Shipment Line"; ipText_ItemDesc: Text; ipDec_GW: Decimal; ipDec_NW: Decimal)
    var
    // lListDec_GrossNet: List of [Decimal];
    begin
        gInt_LineNo += 1;

        AHSPTmp."Entry No" := gInt_LineNo;
        AHSPTmp."Customer Name" := gRec_SH."Sell-to Customer Name";
        AHSPTmp."Sell-to Address" := StrSubstNo('%1 %2', gRec_SH."Sell-to Address", gRec_SH."Sell-to Address 2");
        AHSPTmp."Sell-to Phone" := gRec_SH."Sell-to Phone No.";
        AHSPTmp."Contract No" := gRec_SH."NWV AHS Contract No.";
        AHSPTmp."Contract Signing Date" := gRec_SH."NWV AHS Contract Signing Date";
        AHSPTmp."Item No" := ipRec_SSL."No.";
        AHSPTmp."Item Custom" := ipText_ItemDesc;
        AHSPTmp."Quantity" := ipRec_SSL."AHS Packing Qty";
        AHSPTmp.UOM := ipRec_SSL."Unit of Measure Code";

        // lListDec_GrossNet := cuAHSGP.CalcGrossNetWeight(AHSPTmp."Item No", AHSPTmp.UOM, AHSPTmp.Quantity, gRec_Item."Gross Weight", gRec_Item."Net Weight");

        // if lListDec_GrossNet.Count <> 0 then begin
        //     AHSPTmp."Gross Weight" := lListDec_GrossNet.Get(1);
        //     AHSPTmp."Net Weight" := lListDec_GrossNet.Get(2);
        // end;

        AHSPTmp."Gross Weight" := ipDec_GW;
        AHSPTmp."Net Weight" := ipDec_NW;

        AHSPTmp.Insert();
    end;

    local procedure ModifyData(ipRec_SSL: Record "Sales Shipment Line"; ipText_ItemDesc: Text; ipDec_GW: Decimal; ipDec_NW: Decimal)
    var
    // lListDec_GrossNet: List of [Decimal];
    begin
        AHSPTmp."Item Custom" := ipText_ItemDesc;
        AHSPTmp."Quantity" += ipRec_SSL."AHS Packing Qty";

        // lListDec_GrossNet := cuAHSGP.CalcGrossNetWeight(AHSPTmp."Item No", AHSPTmp.UOM, AHSPTmp.Quantity, gRec_Item."Gross Weight", gRec_Item."Net Weight");

        // if lListDec_GrossNet.Count <> 0 then begin
        //     AHSPTmp."Gross Weight" := lListDec_GrossNet.Get(1);
        //     AHSPTmp."Net Weight" := lListDec_GrossNet.Get(2);
        // end;

        AHSPTmp."Gross Weight" += ipDec_GW;
        AHSPTmp."Net Weight" += ipDec_NW;

        AHSPTmp.Modify();
    end;

    local procedure BuildItem(ipRec_SL: Record "Sales Line") opRt: Text
    var
        lRec_CR: Record "Country/Region";
        lText_Packing: Text;
        lText_Origin: Text;
        lListText_StrDisp: List of [Text];
    begin
        gRec_Item.SetRange("No.", ipRec_SL."No.");
        if gRec_Item.FindFirst() then begin
            if ipRec_SL."NWV AHS Packing Size" <> '' then lText_Packing := ipRec_SL."NWV AHS Packing Size";
            if lRec_CR.Get(gRec_Item."Country/Region of Origin Code") then lText_Origin := lRec_CR.Name;

            lListText_StrDisp.Add(gRec_Item."NWV MAITN Description 4");
            lListText_StrDisp.Add(lText_Packing);
            if gRec_Item."Net Weight" <> 0 then lListText_StrDisp.Add(StrSubstNo('Net Weight: %1 kgs each bag.', gRec_Item."Net Weight"));
            if gRec_Item."Gross Weight" <> 0 then lListText_StrDisp.Add(StrSubstNo('Gross Weight: %1 kgs each bag.', gRec_Item."Gross Weight"));
            lListText_StrDisp.Add(StrSubstNo('Country of origin: %1', lText_Origin));

            opRt := BuildStringDisplay(lListText_StrDisp);
        end;

        exit(opRt);
    end;

    local procedure BuildStringDisplay(ivlst: List of [Text]) ovt: Text
    var
        iCnt: Integer;
        tDisp: Text;
    begin
        for iCnt := 1 to ivlst.Count do begin
            tDisp := ivlst.Get(iCnt);
            if tDisp <> '' then begin
                if ovt = '' then
                    ovt := tDisp
                else begin
                    // if tDisp.Contains('Lot') then ovt += tDisp else ovt += Crlf + tDisp;
                    ovt += Crlf + tDisp;
                end;
            end;
        end;
    end;

    procedure SetParameters(ivtParm: Text)
    begin
        gText_Search_SO := ivtParm;
    end;

    //Global
    var
        gText_Field_BankAccountNo: Text;
        gText_Field_BankAddress: Text;
        gText_Field_BankName: Text;
        gText_Field_BLNo: Text;
        gText_Field_CurDesc: Text;
        gText_Field_CurDescDec: Text;
        gText_Field_CurrencyCode: Text;
        gText_Field_FOBDesc: Text;
        gText_Field_Notify: Text;
        gText_Field_PackingNo: Text;
        gText_Field_PaymTermDesc: Text;
        gText_Field_PONo: Text;
        gText_Field_PortOfDischarge: Text;
        gText_Field_PortOfLoading: Text;
        gText_Field_ShiptoAddress: Text;
        gText_Field_ShiptoName: Text;
        gText_Field_ShiptoPhone: Text;
        gText_Field_SwiftCode: Text;
        gText_Field_TitleRpt: Text;
        gText_Field_InvNo: Text;
        gText_Field_Vessel: Text;
        gText_Search_SO: Text;
        Crlf: Text[2];
        gInt_LineNo: Integer;
        gDate_Field_InvDate: Date;
        gDate_Field_PODate: Date;
        gDate_Field_ETADate: Date;
        gDate_Field_ETDDate: Date;
        gDate_Field_PackingDate: Date;
        gBool_Field_LastLine: Boolean;
        cuAHSGP: Codeunit "AHS General Process";
        cuTH: Codeunit "Type Helper";
        gRec_EEM: Record "NWV AHS Export Entry Mgt";
        gRec_SH: Record "Sales Header";
        gRec_Item: Record Item;
}
