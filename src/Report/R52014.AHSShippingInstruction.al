report 52014 "AHS Shipping Instruction"
{
    ApplicationArea = All;
    Caption = 'AHS Shipping Instruction - R52014';
    // UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/R52014_AHSShippingInstruction.rdl';
    DataAccessIntent = ReadOnly;

    dataset
    {
        dataitem(CompInfo; "Company Information")
        {
            DataItemTableView = sorting("Primary Key");

            column(CompanyName; Name) { }
            // column(CompanyAddress; gBool_Field_IsOldAddress ? UpperCase("AHS Old Address") : UpperCase(Address + ' ' + "Address 2")) { }
            column(CompanyPhone; "Phone No.") { }
            column(CompanyTeleFax; "Telex No.") { }
            column(VatRegNo; "VAT Registration No.") { }
            column(EMail; "E-Mail") { }
#pragma warning disable AL0432
            column(HomePage; "Home Page") { }
#pragma warning restore AL0432
            column(EnglishCompanyName; UpperCase("NWVQC English Company Name")) { }
            // column(EnglishAddress; gBool_Field_IsOldAddress ? UpperCase("AHS Old English Address") : UpperCase("NWVQC English Address")) { }
            column(EnglishAddress; UpperCase("NWVQC English Address")) { }

            column(CompanyPic; Picture) { }
            column(CompanyPicGroupHeader; "AHS Picutre Group Header") { }
            column(CompanyPicGroupFooter; "AHS Picutre Group Footer") { }
            column(CompanyPicHeader; "AHS Picutre Header") { }
            column(CompanyPicFooter; "AHS Picutre Footer") { }
            column(BankName; "Bank Name" + ' - ' + "Bank Branch No.") { }
            column(BankAccountNo; "Bank Account No.") { }
            column(SWIFTCode; "SWIFT Code") { }

            column(BankAddress; UpperCase(gText_Field_BankAddress)) { }
            column(TilteRpt; gText_Field_TitleRpt) { }

            dataitem(AHSPTmp; "AHS Packing Tmp")
            {
                DataItemTableView = sorting("Entry No");

                column(ShiptoName; UpperCase(gText_Field_ShiptoName)) { }
                column(ShiptoAddress; UpperCase(gText_Field_ShiptoAddress)) { }
                column(ShiptoPhone; gText_Field_ShiptoPhone) { }
                column(Notify; UpperCase(gText_Field_Notify)) { }
                column(PortOfLoading; UpperCase(gText_Field_PortOfLoading)) { }
                column(PortOfDischarge; UpperCase(gText_Field_PortOfDischarge)) { }
                column(Vessel; UpperCase(gText_Field_Vessel)) { }
                column(ContainerNo; UpperCase(gText_Field_ContSeal)) { }
                column(BLNo; UpperCase(gText_Field_BLNo)) { }
                column(ItemNo; "Item No") { }
                column(ItemCustom; "Item Custom") { }
                column(Quantity; StrSubstNo('%1X%2 / %3 %4', "Number Of Container", gDec_CBM, Quantity, UOM)) { }
                column(GrossWeight; "Gross Weight") { }
                column(NetWeight; "Net Weight") { }
                column(CBM; StrSubstNo('%1 CBM', CBM)) { }
                column(UOM; UOM) { }
                column(ShipOnBoard; gDate_Field_ShipOnBoard) { }
                column(NoOfMasterBL; gText_Field_Search_NoOfMasterBL) { }
                column(PLSShowBL; gText_Field_Search_PLSShowBL) { }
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
                group("Additional Information")
                {
                    field(gText_Field_Search_NoOfMasterBL; gText_Field_Search_NoOfMasterBL)
                    {
                        ApplicationArea = All;
                        Caption = 'No. of Master BL';
                    }
                    field(gText_Field_Search_PLSShowBL; gText_Field_Search_PLSShowBL)
                    {
                        ApplicationArea = All;
                        Caption = 'PLS Show On The BL';
                        MultiLine = true;
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            gText_Field_TitleRpt := 'SHIPPING INSTRUCTION';
            Crlf := cuTH.CRLFSeparator();
            // tsBookingNo := 'SGNFU4845900';
            gText_Field_Search_NoOfMasterBL := 'SURRENDER (MASTER BL)     (HOLD HÀNG)';
            gText_Field_Search_PLSShowBL := StrSubstNo('%1%2%3', 'FREIGHT COLLECT', Crlf, 'SHOW THE FREE TIME OF DEM & DET AT DESTINATION');
        end;
    }

    trigger OnPreReport()
    var
        lRec_EEM: Record "NWV AHS Export Entry Mgt";
        lRec_BA: Record "Bank Account";
        lRec_NWVEC: Record "NWV AHS End-Customer";
        lRec_SH: Record "Sales Header";
        lRec_SL: Record "Sales Line";
        lEnum_ExportEntryStatus: Enum "NWV AHS Export Entry Status";
        lText_ItemCustom: Text;
        lDec_GW: Decimal;
        lDec_NW: Decimal;
    begin
        lRec_EEM.SetRange("SO Number", gText_Search_SO);
        lRec_EEM.SetFilter(Quantity, '<> 0');
        lRec_EEM.SetFilter(Status, '<> %1', lEnum_ExportEntryStatus::Cancel);
        if lRec_EEM.FindFirst() then begin
            gDec_CBM := 30;
            gText_Field_BLNo := lRec_EEM."B/L No";
            gText_Field_PortOfLoading := lRec_EEM."AHS Port of loading";
            gText_Field_PortOfDischarge := lRec_EEM."AHS Port of discharge";
            gText_Field_Vessel := lRec_EEM."Transport Unit";
            gDate_Field_ShipOnBoard := lRec_EEM."NWV AHS ETD Date";

            // if (lRec_EEM."AHS Actual Container No" <> '') and (lRec_EEM."AHS Actual Seal No" <> '') then
            //     gText_Field_ContSeal := StrSubstNo('%1 / %2', lRec_EEM."AHS Actual Container No", lRec_EEM."AHS Actual Seal No")
            // else begin
            //     if lRec_EEM."AHS Actual Container No" <> '' then begin
            //         gText_Field_ContSeal := lRec_EEM."AHS Actual Container No";
            //     end else
            //         gText_Field_ContSeal := lRec_EEM."AHS Actual Seal No";
            // end;

            if lRec_SH.Get("Sales Document Type"::Order, lRec_EEM."SO Number") then begin
                if lRec_SH."AHS Notify" = '' then
                    gText_Field_Notify := 'SAMES AS CONSIGNEE'
                else
                    gText_Field_Notify := lRec_SH."AHS Notify";

                if lRec_SH."Company Bank Account Code" <> '' then begin
                    lRec_BA.SetRange("No.", lRec_SH."Company Bank Account Code");
                    if lRec_BA.FindFirst() then begin
                        gText_Field_BankAddress := lRec_BA.Address;
                    end;

                    if lRec_SH."NWV AHS End-Customer No." <> '' then begin
                        gText_Field_ShiptoName := lRec_SH."NWV AHS End-Customer Name";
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
                        gText_Field_ShiptoName := lRec_SH."Ship-to Name";
                        gText_Field_ShiptoPhone := lRec_SH."Ship-to Phone No.";

                        if (lRec_SH."Ship-to Address" <> '') and (lRec_SH."Ship-to Address 2" <> '') then begin
                            gText_Field_ShiptoAddress := StrSubstNo('%1, %2', lRec_SH."Ship-to Address", lRec_SH."Ship-to Address 2");
                        end else begin
                            if lRec_SH."Ship-to Address" <> '' then
                                gText_Field_ShiptoAddress := lRec_SH."Ship-to Address"
                            else
                                gText_Field_ShiptoAddress := lRec_SH."Ship-to Address 2";
                        end;
                    end;
                end;

                lRec_SL.Reset();
                lRec_SL.SetRange("Document No.", lRec_SH."No.");
                lRec_SL.SetRange(Type, "Sales Line Type"::Item);
                if lRec_SL.FindSet() then
                    repeat
                        if (lRec_SL."NWV AHS Container No" <> '') and (lRec_SL."NWV AHS Seal No." <> '') then
                            gText_Field_ContSeal := StrSubstNo('%1 / %2', lRec_SL."NWV AHS Container No", lRec_SL."NWV AHS Seal No.")
                        else begin
                            if lRec_SL."NWV AHS Container No" <> '' then begin
                                gText_Field_ContSeal := lRec_SL."NWV AHS Container No";
                            end else
                                gText_Field_ContSeal := lRec_SL."NWV AHS Seal No.";
                        end;

                        lText_ItemCustom := BuildItem(lRec_SL);
                        InitData(lRec_SL, lText_ItemCustom);
                    until lRec_SL.Next() < 1;
            end;
        end;
    end;

    local procedure InitData(ipRec_SL: Record "Sales Line"; ipText_ItemDesc: Text)
    var
    begin
        gInt_LineNo += 1;

        AHSPTmp.Init();
        AHSPTmp."Entry No" := gInt_LineNo;
        AHSPTmp."Item No" := ipRec_SL."No.";
        AHSPTmp."Quantity" := ipRec_SL."AHS Packing Qty";
        AHSPTmp."Gross Weight" := ipRec_SL.Quantity * ipRec_SL."Gross Weight";
        AHSPTmp."Net Weight" := ipRec_SL.Quantity * ipRec_SL."Net Weight";
        AHSPTmp."Item Custom" := ipText_ItemDesc;
        AHSPTmp.UOM := ipRec_SL."AHS Packing Code";
        AHSPTmp."Number Of Container" := ipRec_SL."AHS Number of Container";
        AHSPTmp.CBM := AHSPTmp."Number Of Container" * gDec_CBM;

        AHSPTmp.Insert();
    end;

    local procedure BuildItem(ipRec_SL: Record "Sales Line") opRt: Text
    var
        lRec_Item: Record Item;
        lRec_UOM: Record "Unit of Measure";
        lListText_StrDisp: List of [Text];
        lText_PackingQty: Text;
    begin
        lRec_Item.SetRange("No.", ipRec_SL."No.");
        if lRec_Item.FindFirst() then begin
            lListText_StrDisp.Add(lRec_Item."NWV MAITN Description 4");

            lText_PackingQty := StrSubstNo('%1', ipRec_SL."AHS Packing Qty");
            lRec_UOM.Reset();
            if lRec_UOM.Get(ipRec_SL."AHS Packing Code") then
                lText_PackingQty := StrSubstNo('%1 %2', lText_PackingQty, lRec_UOM."AHS English Description");
            lText_PackingQty := StrSubstNo('%1 - N.W: %2 kgs', lText_PackingQty, lRec_Item."Net Weight");
            lListText_StrDisp.Add(lText_PackingQty);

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

    var
        gText_Field_BankAddress: Text;
        gText_Field_BLNo: Text;
        gText_Field_ContSeal: Text;
        gText_Field_Notify: Text;
        gText_Field_PortOfDischarge: Text;
        gText_Field_PortOfLoading: Text;
        gText_Field_ShiptoAddress: Text;
        gText_Field_ShiptoName: Text;
        gText_Field_ShiptoPhone: Text;
        gText_Field_TitleRpt: Text;
        gText_Field_Vessel: Text;
        gText_Search_SO: Text;
        gText_Field_Search_NoOfMasterBL: Text;
        gText_Field_Search_PLSShowBL: Text;
        Crlf: Text[2];
        gInt_LineNo: Integer;
        gDec_CBM: Decimal;
        gDate_Field_ShipOnBoard: Date;
        cuTH: Codeunit "Type Helper";
}