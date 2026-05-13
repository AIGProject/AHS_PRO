report 52015 "AHS SO Invoiced Details"
{
    ApplicationArea = All;
    Caption = 'AHS Sales Order Invoiced Detail - R52015';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/R52015_AHSSalesOrderInvoicedDetail.rdl';
    DataAccessIntent = ReadOnly;

    dataset
    {
        //Main
        dataitem(CompInfo; "Company Information")
        {
            DataItemTableView = sorting("Primary Key");

            column(CompanyName; Name) { }
            column(CompanyAddress; Address + ' ' + "Address 2") { }
            column(CompanyPhone; "Phone No.") { }
            column(CompanyTeleFax; "Telex No.") { }
            column(VatRegNo; "VAT Registration No.") { }
            column(CompanyPic; Picture) { }

            dataitem(SILTmp; "AHS Sales Invoiced Line Tmp")
            {
                DataItemTableView = sorting("Entry No");

                column(PostingDate_SILTmp; "Posting Date") { }
                column(CustomerNo_SILTmp; "Customer No") { }
                column(CustomerName_SILTmp; "Customer Name") { }
                column(ItemNo_SILTmp; "Item No") { }
                column(ItemDesc_SILTmp; "Item Desc") { }
                column(ItemDesc2_SILTmp; "Item Desc 2") { }
                column(UOM_SILTmp; UOM) { }
                column(Quantity_SILTmp; Quantity) { }
                column(Price_SILTmp; Price) { }
                column(LineAmt_SILTmp; "Line Amt") { }
                column(LineAmtLCY_SILTmp; "Line Amt (LCY)") { }
                column(LineAmtIncludingVAT_SILTmp; "Line Amt Including VAT") { }
                column(SalespersonCode_SILTmp; "Salesperson Code") { }
                column(SalespersonName_SILTmp; "Salesperson Name") { }
                column(Note_SILTmp; Note) { }
                column(ContractNo_SILTmp; "Contract No") { }
                column(DocumentNo_SILTmp; "Document No") { }
                column(VATAmt_SILTmp; "VAT Amt") { }
                column(VATPercent_SILTmp; "VAT Percent") { }
                column(ExchRate_SILTmp; "Exch Rate") { }
                // column(CustomerPONo_SILTmp; "Customer PO No") { }
                column(EIInvoiceNo_SILTmp; "EI Invoice No") { }
                column(CustomDeclarationForm_SILTmp; "Custom Declaration Form") { }
                column(DeclarationDate_SILTmp; "Declaration Date") { }
                // column(CostAmt_SILTmp; -"Cost Amt") { }

                column(DF_Parm; dsFrom) { }
                column(DT_Parm; dsTo) { }
                column(TilteRpt; tfTitleRpt) { }
                column(TitleComp; tfTitleComp) { }
            }
        }
    }

    requestpage
    {
        // SaveValues = true;
        layout
        {
            area(Content)
            {
                group("Filter")
                {
                    field(dsFrom; dsFrom)
                    {
                        ApplicationArea = All;
                        Caption = 'Posting Date From';

                        trigger OnValidate();
                        begin
                            dsTo := CalcDate('<CM>', dsFrom);
                        end;
                    }
                    field(dsTo; dsTo)
                    {
                        ApplicationArea = All;
                        Caption = 'Posting Date To';
                    }
                    // field(tsGenBusPostingGroup; tsGenBusPostingGroup)
                    // {
                    //     ApplicationArea = All;
                    //     TableRelation = "Gen. Business Posting Group".Code where(Code = filter('X001|X002'));
                    //     Caption = 'Gen Bus. Posting Group';
                    // }
                    field(tsCustNo; tsCustNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Customer No.';
                        TableRelation = Customer."No.";

                        // trigger OnLookup(var Text: Text): Boolean
                        // var
                        //     recLookup: Record Customer;
                        //     pageLookup: Page "Customer List";
                        // begin
                        //     // if tsGenBusPostingGroup = '' then begin
                        //     //     tsGenBusPostingGroup := 'X001|X002';
                        //     // end else begin
                        //     //     if (tsGenBusPostingGroup <> 'X001') and (tsGenBusPostingGroup <> 'X002') then begin
                        //     //         tsGenBusPostingGroup := '---';
                        //     //     end;
                        //     // end;

                        //     // recLookup.SetFilter("Gen. Bus. Posting Group", tsGenBusPostingGroup);
                        //     // pageLookup.SetTableView(recLookup);
                        //     // pageLookup.LookupMode(true);
                        //     // if pageLookup.RunModal() = Action::LookupOK then begin
                        //     //     Text := pageLookup.GetSelectionFilter();
                        //     //     exit(true);
                        //     // end;
                        // end;
                    }
                }
            }
        }

        trigger OnOpenPage()
        var
            tUser: Text;
        begin
            tfTitleComp := 'Asia Coconut Processing';
            tfTitleRpt := 'Sổ Chi Tiết Bán Hàng';
            dsTo := Today();
            dsFrom := CalcDate('<-CM>', dsTo);
            // dsFrom := DMY2Date(8, 1, 2025);
            // dsTo := DMY2Date(8, 1, 2025);
            // tUser := UserId;
            // if (tUser = 'ERP_SUPPORT') or (tUser = 'CUONG AFI') or (tUser.Contains('ACCOUNTANT')) then bfView := true else bfView := false;
        end;
    }

    trigger OnPreReport()
    var
        recSIH: Record "Sales Invoice Header";
        recSIL: Record "Sales Invoice Line";
        recSPP: Record "Salesperson/Purchaser";
        tSPName: Text;
        tContractNo: Text;
        recEEM: Record "NWV AHS Export Entry Mgt";
        recSCMH: Record "Sales Cr.Memo Header";
        recSCML: Record "Sales Cr.Memo Line";
        recSH: Record "Sales Header";
        lRec_PM: Record "Payment Method";
        bValid: Boolean;
        tItem: Text;
        // lText_CustPO: Text;
        lText_CustomDeclarationForm: Text;
        lDate_DeclarationDate: Date;
        lBool_Valid: Boolean;
    // lQue_AHSVE2: Query "AHS Value Entry 2";
    // lDec_CostAmt: Decimal;
    begin
        if (dsFrom <> 0D) and (dsTo <> 0D) then begin
            recSIH.SetRange("Posting Date", dsFrom, dsTo);
            // recSIH.SetRange("Gen. Bus. Posting Group", tsGenBusPostingGroup);
            if tsCustNo <> '' then recSIH.SetRange("Sell-to Customer No.", tsCustNo);
            if recSIH.FindSet() then
                repeat
                    lBool_Valid := true;

                    lRec_PM.Reset();
                    lRec_PM.SetRange(Code, recSIH."Payment Method Code");
                    lRec_PM.SetFilter("Bal. Account No.", '<> %1', '');
                    if lRec_PM.FindFirst() then lBool_Valid := false;

                    if lBool_Valid then begin
                        tSPName := '';

                        recSIL.Reset();
                        recSIL.SetRange("Document No.", recSIH."No.");
                        recSIL.SetFilter(Type, '%1 | %2 | %3', "Sales Line Type"::Item, "Sales Line Type"::"Charge (Item)", "Sales Line Type"::"G/L Account");
                        recSIL.SetFilter("Gen. Bus. Posting Group", '<> %1 & <> %2 & <> %3 & <> %4', 'Z-XUATMAU', 'Z-XUAT SDNB', 'EXTYPE641', 'EXTYPE642');
                        if recSIL.FindSet() then
                            repeat
                                tSPName := '';

                                recSH.Reset();
                                recSH.SetRange("No.", recSIL."Order No.");
                                if recSH.FindFirst() then begin
                                    // lText_CustPO := recSH."NWV AHS PO No.";

                                    recSPP.Reset();
                                    recSPP.SetRange(Code, recSH."Salesperson Code");
                                    if recSPP.FindFirst() then tSPName := recSPP.Name;
                                end;

                                tContractNo := '';
                                bValid := false;
                                if recSIL.Type = "Sales Line Type"::"G/L Account" then begin
                                    tItem := recSIL."No.";
                                    if tItem.StartsWith('511') or tItem.StartsWith('521') then bValid := true;
                                end else
                                    bValid := true;

                                if bValid then begin
                                    recEEM.Reset();
                                    recEEM.SetRange("SO Number", recSIH."Order No.");
                                    recEEM.SetRange("NWV AHS Item No.", recSIL."No.");
                                    recEEM.SetRange("Line No.", recSIL."Order Line No.");
                                    recEEM.SetFilter(Status, '<> %1', recEEM.Status::Cancel);
                                    if recEEM.FindFirst() then begin
                                        tContractNo := recEEM."NWV AHS Invoice No.";
                                        lText_CustomDeclarationForm := recEEM."Customs Declaration Form";
                                        lDate_DeclarationDate := DT2Date(recEEM."Declaration Date");
                                    end;

                                    // lDec_CostAmt := 0;
                                    // Clear(lQue_AHSVE2);
                                    // lQue_AHSVE2.SetRange(Document_No_Filter, recSIL."Document No.");
                                    // lQue_AHSVE2.SetRange(Document_Line_No_Filter, recSIL."Line No.");
                                    // lQue_AHSVE2.SetRange(Item_No_Filter, recSIL."No.");
                                    // lQue_AHSVE2.Open();
                                    // while lQue_AHSVE2.Read() do begin
                                    //     lDec_CostAmt += lQue_AHSVE2.CostAmtActSum;
                                    // end;
                                    // lQue_AHSVE2.Close();
                                    // InitDataSI(recSIH, recSIL, tSPName, tContractNo, lDec_CostAmt);
                                    // InitDataSI(recSIH, recSIL, tSPName, tContractNo, lText_CustomDeclarationForm, lDate_DeclarationDate, lText_CustPO);
                                    InitDataSI(recSIH, recSIL, tSPName, tContractNo, lText_CustomDeclarationForm, lDate_DeclarationDate);
                                end;
                            until recSIL.Next() < 1;
                    end;
                until recSIH.Next() < 1;

            recSCMH.SetRange("Posting Date", dsFrom, dsTo);
            // recSCMH.SetRange("Gen. Bus. Posting Group", tsGenBusPostingGroup);
            if tsCustNo <> '' then recSCMH.SetRange("Sell-to Customer No.", tsCustNo);
            if recSCMH.FindSet() then
                repeat
                    tSPName := '';

                    recSPP.Reset();
                    recSPP.SetRange(Code, recSCMH."Salesperson Code");
                    if recSPP.FindFirst() then tSPName := recSPP.Name;

                    // tContractNo := '';

                    recSCML.Reset();
                    recSCML.SetRange("Document No.", recSCMH."No.");
                    recSCML.SetFilter(Type, '%1 | %2 | %3', "Sales Line Type"::Item, "Sales Line Type"::"Charge (Item)", "Sales Line Type"::"G/L Account");
                    recSCML.SetFilter("Gen. Bus. Posting Group", '<> %1 & <> %2 & <> %3 & <> %4', 'Z-XUATMAU', 'Z-XUAT SDNB', 'EXTYPE641', 'EXTYPE642');
                    if recSCML.FindSet() then
                        repeat
                            tContractNo := '';
                            bValid := false;
                            if recSCML.Type = "Sales Line Type"::"G/L Account" then begin
                                tItem := recSCML."No.";
                                if tItem.StartsWith('511') or tItem.StartsWith('521') then bValid := true;
                            end else
                                bValid := true;

                            // lDec_CostAmt := 0;
                            // Clear(lQue_AHSVE2);
                            // lQue_AHSVE2.SetRange(Document_No_Filter, recSCML."Document No.");
                            // lQue_AHSVE2.SetRange(Document_Line_No_Filter, recSCML."Line No.");
                            // lQue_AHSVE2.SetRange(Item_No_Filter, recSCML."No.");
                            // lQue_AHSVE2.Open();
                            // while lQue_AHSVE2.Read() do begin
                            //     lDec_CostAmt += lQue_AHSVE2.CostAmtActSum;
                            // end;
                            // lQue_AHSVE2.Close();

                            // if bValid then InitDataSCM(recSCMH, recSCML, tSPName, tContractNo, lDec_CostAmt);
                            if bValid then InitDataSCM(recSCMH, recSCML, tSPName, tContractNo);
                        until recSCML.Next() < 1;
                until recSCMH.Next() < 1;
        end else begin
            CurrReport.Break();
        end;
    end;

    //AHS Func
    // local procedure InitDataSI(ivrecSIH: Record "Sales Invoice Header"; ivrecSIL: Record "Sales Invoice Line"; ivtSPName: Text; ivtContractNo: Text; ipText_CustomDeclarationForm: Text; ipDate_DeclarationDate: Date; ipText_CustPO: Text)
    local procedure InitDataSI(ivrecSIH: Record "Sales Invoice Header"; ivrecSIL: Record "Sales Invoice Line"; ivtSPName: Text; ivtContractNo: Text; ipText_CustomDeclarationForm: Text; ipDate_DeclarationDate: Date)
    var
    begin
        iEntryNo += 1;

        SILTmp.Init();
        SILTmp."Entry No" := iEntryNo;
        SILTmp."Document No" := ivrecSIH."No.";
        SILTmp."Posting Date" := ivrecSIH."Posting Date";
        SILTmp."Customer No" := ivrecSIH."Sell-to Customer No.";
        SILTmp."Customer Name" := ivrecSIH."Sell-to Customer Name";
        SILTmp."Item No" := ivrecSIL."No.";
        SILTmp."Item Desc" := ivrecSIL.Description;
        SILTmp."Item Desc 2" := ivrecSIL."NWV Vietnamese Description";
        SILTmp.UOM := ivrecSIL."Unit of Measure Code";
        SILTmp.Quantity := ivrecSIL.Quantity;
        SILTmp.Price := ivrecSIL."Unit Price";
        SILTmp."Exch Rate" := gCU_AHSGP.Divider(1, ivrecSIH."Currency Factor");

        SILTmp."Line Amt" := ivrecSIL."Line Amount";
        // if SILTmp."Exch Rate" = 0 then begin
        //     SILTmp."Exch Rate" := 1;
        //     SILTmp."Line Amt (LCY)" := SILTmp."Line Amt" * gInt_Sign;
        // end else begin
        //     SILTmp."Line Amt (LCY)" := Round(SILTmp."Line Amt" * SILTmp."Exch Rate" * gInt_Sign);
        // end;
        if SILTmp."Exch Rate" = 0 then SILTmp."Exch Rate" := 1;
        SILTmp."Line Amt (LCY)" := Round(SILTmp."Line Amt" * SILTmp."Exch Rate");
        SILTmp."VAT Percent" := ivrecSIL."VAT %";
        SILTmp."VAT Amt" := Round(ivrecSIL."VAT Base Amount" * SILTmp."VAT Percent" / 100);
        SILTmp."Line Amt Including VAT" := SILTmp."Line Amt (LCY)" + SILTmp."VAT Amt";
        SILTmp."Salesperson Code" := ivrecSIH."Salesperson Code";
        SILTmp."Salesperson Name" := ivtSPName;
        SILTmp."Contract No" := ivtContractNo;
        // SILTmp."Customer PO No" := ipText_CustPO;
        SILTmp."EI Invoice No" := ivrecSIL."NWV EI Invoice No.";
        SILTmp."Custom Declaration Form" := ipText_CustomDeclarationForm;
        SILTmp."Declaration Date" := ipDate_DeclarationDate;
        // SILTmp."Cost Amt" := ipDec_CostAmt;

        SILTmp.Insert();
    end;

    // local procedure InitDataSCM(ivrecSCMH: Record "Sales Cr.Memo Header"; ivrecSCML: Record "Sales Cr.Memo Line"; ivtSPName: Text; ivtContractNo: Text; ipDec_CostAmt: Decimal)
    local procedure InitDataSCM(ivrecSCMH: Record "Sales Cr.Memo Header"; ivrecSCML: Record "Sales Cr.Memo Line"; ivtSPName: Text; ivtContractNo: Text)
    var
    begin
        gInt_Sign := -1;
        iEntryNo += 1;

        SILTmp.Init();
        SILTmp."Entry No" := iEntryNo;
        SILTmp."Document No" := ivrecSCMH."No.";
        SILTmp."Posting Date" := ivrecSCMH."Posting Date";
        SILTmp."Customer No" := ivrecSCMH."Sell-to Customer No.";
        SILTmp."Customer Name" := ivrecSCMH."Sell-to Customer Name";
        SILTmp."Item No" := ivrecSCML."No.";
        SILTmp."Item Desc" := ivrecSCML.Description;
        SILTmp."Item Desc 2" := ivrecSCML."NWV Vietnamese Description";
        SILTmp.UOM := ivrecSCML."Unit of Measure Code";
        SILTmp.Quantity := ivrecSCML.Quantity * gInt_Sign;
        SILTmp.Price := ivrecSCML."Unit Price";
        SILTmp."Exch Rate" := gCU_AHSGP.Divider(1, ivrecSCMH."Currency Factor");

        SILTmp."Line Amt" := ivrecSCML."Line Amount" * gInt_Sign;
        // if SILTmp."Exch Rate" = 0 then begin
        //     SILTmp."Exch Rate" := 1;
        //     SILTmp."Line Amt (LCY)" := SILTmp."Line Amt" * gInt_Sign;
        // end else begin
        //     SILTmp."Line Amt (LCY)" := Round(SILTmp."Line Amt" * SILTmp."Exch Rate" * gInt_Sign);
        // end;
        if SILTmp."Exch Rate" = 0 then SILTmp."Exch Rate" := 1;
        SILTmp."Line Amt (LCY)" := Round(SILTmp."Line Amt" * SILTmp."Exch Rate");
        SILTmp."VAT Percent" := ivrecSCML."VAT %";
        SILTmp."VAT Amt" := Round(ivrecSCML."VAT Base Amount" * SILTmp."VAT Percent" * gInt_Sign / 100);
        SILTmp."Line Amt Including VAT" := SILTmp."Line Amt (LCY)" + SILTmp."VAT Amt";
        SILTmp."Salesperson Code" := ivrecSCMH."Salesperson Code";
        SILTmp."Salesperson Name" := ivtSPName;
        SILTmp."Contract No" := ivtContractNo;
        SILTmp."EI Invoice No" := ivrecSCML."NWV EI Invoice No.";
        // SILTmp."Cost Amt" := ipDec_CostAmt;

        SILTmp.Insert();
    end;

    //GLobal
    var
        tfTitleRpt: Text;
        tfTitleComp: Text;
        dsFrom: Date;
        dsTo: Date;
        tsCustNo: Text;
        // tsGenBusPostingGroup: Text;
        iEntryNo: Integer;
        gCU_AHSGP: Codeunit "AHS General Process";
        gInt_Sign: Integer;
}
