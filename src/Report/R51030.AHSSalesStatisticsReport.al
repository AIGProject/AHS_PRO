report 51030 "AHS Sales Statistics Report"
{
    ApplicationArea = All;
    Caption = 'AHS Sales Statistics Report - R51030';
    UsageCategory = ReportsAndAnalysis;
    DataAccessIntent = ReadOnly;
    DefaultLayout = RDLC;
    RDLCLayout = 'src/Layout/R51030_AHSSalesStatisticsReport.rdl';

    dataset
    {
        dataitem(RecTemp; "AHS Sales Statistics Temp")
        {
            DataItemTableView = sorting("Document No.", "Line No.", "Posting Date");

            column(Amount; Amount) { }
            column(AmountLCY; "Amount (LCY)") { }
            column(BUCode; "BU Code") { }
            column(BUName; "BU Name") { }
            column(BranchCode; "Branch Code") { }
            column(BranchName; "Branch Name") { }
            column(ChargeAmount; "Charge Amount") { }
            column(CostAmount; "Cost Amount") { }
            column(CostAmountAdjust; "Cost Amount Adjust.") { }
            column(CostCenter; "Cost Center") { }
            column(CostCenterName; "Cost Center Name") { }
            column(CreditNote; "Credit Note") { }
            column(CustomerAccount; "Customer Account") { }
            column(CustomerGroup; "Customer Group") { }
            column(CustomerGroupName; "Customer Group Name") { }
            column(CustomerName; "Customer Name") { }
            column(Description; Description) { }
            column(DocumentNo; "Document No.") { }
            column(DocumentType; "Document Type") { }
            column(ExchangeRate; "Exchange Rate") { }
            column(InvoiceAccount; "Invoice Account") { }
            column(InvoiceDate; "Invoice Date") { }
            column(InvoiceName; "Invoice Name") { }
            column(InvoiceNo; "Invoice No.") { }
            column(lRec_ILENo; "Item Ledger Entry No.") { }
            column(ItemNumber; "Item Number") { }
            column(ItemSalesTaxGroup; "Item Sales Tax Group") { }
            column(LineNo; "Line No.") { }
            column(OrigInvoiceDate; "Orig Invoice Date") { }
            column(OrigInvoiceNo; "Orig Invoice No.") { }
            column(OrigeInvoiceNo; "Orig eInvoice No.") { }
            column(PackingSlip; "Packing Slip") { }
            column(PhysicalDate; "Physical Date") { }
            column(PostingDate; "Posting Date") { }
            column(Quantity; Quantity) { }
            column(SalesDistrict; "Sales District") { }
            column(SalesOrder; "Sales Order") { }
            column(SalesTaker; "Sales Taker") { }
            column(SalesTakerName; "Sales Taker Name") { }
            column(SalesTaxAmount; "Sales Tax Amount") { }
            column(SearchName; "Search Name") { }
            column(Unit; Unit) { }
            column(UnitPrice; "Unit Price") { }
            column(VAT; "VAT %") { }
            column(VATProdPostingGroup; "VAT Prod. Posting Group") { }
            column(VendorNo; "Vendor No.") { }
            column(Warehouse; Warehouse) { }
            column(eInvoiceSeries; "eInvoice Series") { }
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
                    field(FromPostingDate; FromPostingDate)
                    {
                        ApplicationArea = All;
                        Caption = 'From Posting Date';

                        trigger OnValidate()
                        begin
                            ToPostingDate := CalcDate('<CM>', FromPostingDate);
                        end;
                    }
                    field(ToPostingDate; ToPostingDate)
                    {
                        ApplicationArea = All;
                        Caption = 'To Posting Date';
                    }
                    field(DocumentNo; DocumentNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Document No';

                        // trigger OnLookup(var Text: Text): Boolean
                        // var
                        //     lPage_PSI: Page "Posted Sales Invoices";
                        // begin
                        //     lPage_PSI.LookupMode(true);
                        //     if lPage_PSI.RunModal() = Action::LookupOK then begin
                        //         Text := lPage_PSI.GetValueFromFilter('|');
                        //         exit(true);
                        //     end else
                        //         exit(false);
                        // end;
                    }
                    field(InvoiceAccount; InvoiceAccount)
                    {
                        ApplicationArea = All;
                        Caption = 'Invoice Account';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            lPage_CL: Page "Customer List";
                        begin
                            lPage_CL.LookupMode(true);
                            if lPage_CL.RunModal() = Action::LookupOK then begin
                                Text := lPage_CL.GetValueFromFilter('|');
                                exit(true);
                            end else
                                exit(false);
                        end;
                    }
                    field(eInvoiceNo; eInvoiceNo)
                    {
                        ApplicationArea = All;
                        Caption = 'eInvoice No';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            lPage_EInvoice: Page "NWV EI Transaction Entry";
                        begin
                            lPage_EInvoice.LookupMode(true);
                            if lPage_EInvoice.RunModal() = Action::LookupOK then begin
                                Text += lPage_EInvoice.GetValueFromFilter('|');
                                exit(true);
                            end else
                                exit(false);
                        end;
                    }
                    field(OrigeInvoiceNo; OrigeInvoiceNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Orig eInvoice No';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            lPage_EInvoice: Page "NWV EI Transaction Entry";
                        begin
                            lPage_EInvoice.LookupMode(true);
                            if lPage_EInvoice.RunModal() = Action::LookupOK then begin
                                Text += lPage_EInvoice.GetValueFromFilter('|');
                                exit(true);
                            end else
                                exit(false);
                        end;
                    }
                    field(SalesOrder; SalesOrder)
                    {
                        ApplicationArea = All;
                        Caption = 'Sales Order';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            lPage_SOL: Page "Sales Order List";
                        begin
                            Clear(Text);
                            Clear(SalesOrder);
                            lPage_SOL.LookupMode(true);
                            if lPage_SOL.RunModal() = Action::LookupOK then begin
                                Text := lPage_SOL.GetValueFromFilter('|');
                                exit(true);
                            end else
                                exit(false);
                        end;
                    }
                    field(CustomerNo; CustomerNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Customer No';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            lPage_CL: Page "Customer List";
                        begin
                            lPage_CL.LookupMode(true);
                            if lPage_CL.RunModal() = Action::LookupOK then begin
                                Text := lPage_CL.GetValueFromFilter('|');
                                exit(true);
                            end else
                                exit(false);
                        end;
                    }
                    field(ItemNo; ItemNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Item No';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            lPage_IL: Page "Item List";
                        begin
                            Clear(Text);
                            Clear(ItemNo);
                            lPage_IL.LookupMode(true);
                            if lPage_IL.RunModal() = Action::LookupOK then begin
                                Text := lPage_IL.GetValueFromFilter('|');
                                exit(true);
                            end else
                                exit(false);
                        end;
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            ToPostingDate := Today;
            FromPostingDate := CalcDate('-CM', ToPostingDate);
        end;
    }

    // trigger OnInitReport()
    // var
    //     lCU_AHSGP: Codeunit "AHS General Process";
    //     lText_ID: Text;
    //     lText_USerID: Text;
    //     lDict: Dictionary of [Boolean, List of [Integer]];
    //     lBool_HavePerm: Boolean;
    // begin
    //     lText_USerID := UserId;
    //     if lText_USerID <> 'AHS_IT' then begin
    //         lText_ID := lCU_AHSGP.GetObjectID(CurrReport.ObjectId(false));
    //         lDict := lCU_AHSGP.GetPermission('Report', lText_ID, lText_USerID);
    //         lDict.Keys().Get(1, lBool_HavePerm);
    //         if not lBool_HavePerm then begin
    //             Message('You don''t have permission');
    //             CurrReport.Quit();
    //         end;
    //     end;
    // end;

    trigger OnPreReport()
    var
    begin
        if ValidateFilter() then begin
            GetSalesInvoice();
            GetSalesCreditMemo();
            // GetGL();
        end else
            CurrReport.Break();
    end;

    local procedure ValidateFilter(): Boolean
    begin
        if (FromPostingDate <> 0D) and (ToPostingDate <> 0D) then exit(true);
        if (DocumentNo <> '') then exit(true);
        if (InvoiceAccount <> '') then exit(true);
        if (eInvoiceNo <> '') then exit(true);
        if (OrigeInvoiceNo <> '') then exit(true);
        if (SalesOrder <> '') then exit(true);
        if (CustomerNo <> '') then exit(true);
        if (ItemNo <> '') then exit(true);
        exit(false);
    end;

    local procedure GetSalesInvoice()
    var
    begin
        gRec_SIH.Reset();
        if (FromPostingDate <> 0D) and (ToPostingDate <> 0D) then gRec_SIH.SetRange("Posting Date", FromPostingDate, ToPostingDate);
        if DocumentNo <> '' then gRec_SIH.SetFilter("No.", DocumentNo);
        if InvoiceAccount <> '' then gRec_SIH.SetFilter("Bill-to Customer No.", InvoiceAccount);
        if eInvoiceNo <> '' then gRec_SIH.SetFilter("NWV EI Invoice No.", eInvoiceNo);
        if OrigeInvoiceNo <> '' then gRec_SIH.SetFilter("NWV Original E-Invoice", OrigeInvoiceNo);
        if CustomerNo <> '' then gRec_SIH.SetFilter("Sell-to Customer No.", CustomerNo);
        if gRec_SIH.FindSet() then
            repeat
                gRec_SIL.Reset();
                gRec_SIL.SetRange("Document No.", gRec_SIH."No.");
                gRec_SIL.SetFilter(Type, '%1 | %2 | %3', "Sales Line Type"::Item, "Sales Line Type"::"Charge (Item)", "Sales Line Type"::"G/L Account");
                gRec_SIL.SetFilter("Gen. Bus. Posting Group", '<> %1 & <> %2 & <> %3 & <> %4', 'Z-XUATMAU', 'Z-XUAT SDNB', 'EXTYPE641', 'EXTYPE642');
                if SalesOrder <> '' then gRec_SIL.SetFilter("Order No.", SalesOrder);
                if ItemNo <> '' then gRec_SIL.SetFilter("No.", ItemNo);
                if gRec_SIL.FindSet() then
                    repeat
                        InitData(0, gRec_SIL."Order No.");
                    until gRec_SIL.Next() < 1;
            until gRec_SIH.Next() < 1;
    end;

    local procedure GetSalesCreditMemo()
    var
        lBool_Validate: Boolean;
        lText_SO: Text;
    begin
        gRec_SCMH.Reset();
        if (FromPostingDate <> 0D) and (ToPostingDate <> 0D) then gRec_SCMH.SetRange("Posting Date", FromPostingDate, ToPostingDate);
        if DocumentNo <> '' then gRec_SCMH.SetFilter("No.", DocumentNo);
        if InvoiceAccount <> '' then gRec_SCMH.SetFilter("Bill-to Customer No.", InvoiceAccount);
        if eInvoiceNo <> '' then gRec_SCMH.SetFilter("NWV EI Invoice No.", eInvoiceNo);
        if OrigeInvoiceNo <> '' then gRec_SCMH.SetFilter("NWV Original E-Invoice", OrigeInvoiceNo);
        if CustomerNo <> '' then gRec_SCMH.SetFilter("Sell-to Customer No.", CustomerNo);
        if gRec_SCMH.FindSet() then
            repeat
                lBool_Validate := true;
                lText_SO := GetDocSO(gRec_SCMH."NWV Posted Sales InvNo.");
                if SalesOrder <> '' then begin
                    if not lText_SO.Contains(SalesOrder) then lBool_Validate := false;
                end;

                if lBool_Validate then begin
                    gRec_SCML.Reset();
                    gRec_SCML.SetRange("Document No.", gRec_SCMH."No.");
                    gRec_SCML.SetFilter(Type, '%1 | %2 | %3', "Sales Line Type"::Item, "Sales Line Type"::"Charge (Item)", "Sales Line Type"::"G/L Account");
                    gRec_SCML.SetFilter("Gen. Bus. Posting Group", '<> %1 & <> %2 & <> %3 & <> %4', 'Z-XUATMAU', 'Z-XUAT SDNB', 'EXTYPE641', 'EXTYPE642');
                    if ItemNo <> '' then gRec_SCML.SetFilter("No.", ItemNo);
                    if gRec_SCML.FindSet() then
                        repeat
                            InitData(1, lText_SO);
                        until gRec_SCML.Next() < 1;
                end;
            until gRec_SCMH.Next() < 1;
    end;

    local procedure GetGL()
    var
    begin
        gRec_GLE.Reset();
        if (FromPostingDate <> 0D) and (ToPostingDate <> 0D) then gRec_GLE.SetRange("Posting Date", FromPostingDate, ToPostingDate);
        if DocumentNo <> '' then gRec_GLE.SetFilter("External Document No.", DocumentNo);
        if eInvoiceNo <> '' then gRec_GLE.SetFilter("NWV EI Invoice No.", eInvoiceNo);
        gRec_GLE.SetFilter("G/L Account No.", '632*');
        if gRec_GLE.FindSet() then
            repeat
                InitData(2, '');
            until gRec_GLE.Next() < 1;
    end;

    local procedure InitData(ipInt_Type: Integer; ipText_SO: Text)
    var
        lText_Item: Text;
        lRec_C: Record Customer;
        lRec_AHSCG: Record "AHS Customer Group";
        lInt_ILE_No: Integer;
        lInt_Sign: Integer;
        lList_Text_DimSet: List of [Text];
    begin
        lInt_ILE_No := 0;

        RecTemp.Init();

        case ipInt_Type of
            0:
                begin
                    lInt_Sign := 1;
                    RecTemp."Sales District" := gRec_SIH."Sell-to City";
                    RecTemp."Sales Taker" := gRec_SIH."Salesperson Code";
                    if gRec_SP.Get(RecTemp."Sales Taker") then RecTemp."Sales Taker Name" := gRec_SP.Name;
                    RecTemp."Posting Date" := gRec_SIH."Posting Date";
                    RecTemp."Document No." := gRec_SIH."No.";
                    RecTemp."Invoice Account" := gRec_SIH."Bill-to Customer No.";
                    RecTemp."Invoice Name" := gRec_SIH."Bill-to Name";
                    RecTemp."Invoice Date" := gRec_SIH."Posting Date";
                    RecTemp."Invoice No." := gRec_SIH."NWV EI Invoice No.";
                    RecTemp."Orig Invoice No." := gRec_SIH."NWV Posted Sales InvNo.";
                    RecTemp."Orig eInvoice No." := gRec_SIH."NWV Original E-Invoice";
                    RecTemp."Orig Invoice Date" := gRec_SIH."NWV Original Invoice Date";
                    RecTemp."Credit Note" := false;
                    RecTemp."Customer Account" := gRec_SIH."Sell-to Customer No.";
                    RecTemp."Customer Name" := gRec_SIH."Sell-to Customer Name";

                    if lRec_C.Get(gRec_SIH."Sell-to Customer No.") then begin
                        RecTemp."Customer Group" := lRec_C."AHS Customer Group";
                        if lRec_AHSCG.Get(lRec_C."AHS Customer Group") then RecTemp."Customer Group Name" := lRec_AHSCG.Description;
                    end;

                    if gRec_SIH."Currency Factor" <> 0 then
                        RecTemp."Exchange Rate" := gCU_AHSGP.Divider(1, gRec_SIH."Currency Factor")
                    else
                        RecTemp."Exchange Rate" := 1;

                    RecTemp."Line No." := gRec_SIL."Line No.";
                    RecTemp."Sales Order" := ipText_SO;
                    RecTemp."Item Number" := gRec_SIL."No.";
                    RecTemp."Search Name" := gRec_SIL."NWV Vietnamese Description";
                    RecTemp.Description := gRec_SIL.Description;
                    RecTemp.Unit := gRec_SIL."Unit of Measure Code";
                    RecTemp."VAT %" := gRec_SIL."VAT %";
                    RecTemp."VAT Prod. Posting Group" := gRec_SIL."VAT Prod. Posting Group";

                    if gRec_SIL.Type = "Sales Line Type"::"G/L Account" then begin
                        lText_Item := gRec_SIL."No.";
                        if lText_Item.StartsWith('511') or lText_Item.StartsWith('521') then begin
                            RecTemp.Quantity := gRec_SIL.Quantity * lInt_Sign;
                            RecTemp."Unit Price" := gRec_SIL."Unit Price";
                            RecTemp.Amount := gRec_SIL."Line Amount" * lInt_Sign;
                            RecTemp."Amount (LCY)" := RecTemp.Amount * RecTemp."Exchange Rate";
                            RecTemp."Sales Tax Amount" := (gRec_SIL."VAT Base Amount" * RecTemp."VAT %" / 100) * lInt_Sign;
                        end;
                    end else begin
                        RecTemp.Quantity := gRec_SIL.Quantity * lInt_Sign;
                        RecTemp."Unit Price" := gRec_SIL."Unit Price";
                        RecTemp.Amount := gRec_SIL."Line Amount" * lInt_Sign;
                        RecTemp."Amount (LCY)" := RecTemp.Amount * RecTemp."Exchange Rate";
                        RecTemp."Sales Tax Amount" := (gRec_SIL."VAT Base Amount" * RecTemp."VAT %" / 100) * lInt_Sign;
                    end;

                    RecTemp."Cost Amount" := GetCostAmount(lInt_ILE_No, gRec_SIH."No.", gRec_SIL."Line No.", gRec_SIL."No.", gRec_SIH."Posting Date") * lInt_Sign;
                    GetWarehouse(RecTemp."Packing Slip", RecTemp.Warehouse, RecTemp."Physical Date", lInt_ILE_No);
                    lList_Text_DimSet := gCU_AHSGP.GetAllDimensionCodeValue(gRec_SIL."Dimension Set ID");
                    RecTemp."Branch Code" := lList_Text_DimSet.Get(1);
                    RecTemp."Branch Name" := lList_Text_DimSet.Get(2);
                    RecTemp."BU Code" := lList_Text_DimSet.Get(3);
                    RecTemp."BU Name" := lList_Text_DimSet.Get(4);
                    RecTemp."Cost Center" := lList_Text_DimSet.Get(5);
                    RecTemp."Cost Center Name" := lList_Text_DimSet.Get(6);
                end;

            1:
                begin
                    lInt_Sign := -1;
                    RecTemp."Sales District" := gRec_SCMH."Sell-to City";
                    RecTemp."Sales Taker" := gRec_SCMH."Salesperson Code";
                    if gRec_SP.Get(RecTemp."Sales Taker") then RecTemp."Sales Taker Name" := gRec_SP.Name;
                    RecTemp."Posting Date" := gRec_SCMH."Posting Date";
                    RecTemp."Document No." := gRec_SCMH."No.";
                    RecTemp."Invoice Account" := gRec_SCMH."Bill-to Customer No.";
                    RecTemp."Invoice Name" := gRec_SCMH."Bill-to Name";
                    RecTemp."Invoice Date" := gRec_SCMH."Posting Date";
                    RecTemp."Invoice No." := gRec_SCMH."NWV EI Invoice No.";
                    RecTemp."Orig Invoice No." := gRec_SCMH."NWV Posted Sales InvNo.";
                    RecTemp."Orig eInvoice No." := gRec_SCMH."NWV Original E-Invoice";
                    RecTemp."Orig Invoice Date" := gRec_SCMH."NWV Original Invoice Date";
                    RecTemp."Credit Note" := false;
                    RecTemp."Customer Account" := gRec_SCMH."Sell-to Customer No.";
                    RecTemp."Customer Name" := gRec_SCMH."Sell-to Customer Name";

                    if lRec_C.Get(gRec_SCMH."Sell-to Customer No.") then begin
                        RecTemp."Customer Group" := lRec_C."AHS Customer Group";
                        if lRec_AHSCG.Get(lRec_C."AHS Customer Group") then RecTemp."Customer Group Name" := lRec_AHSCG.Description;
                    end;

                    if gRec_SCMH."Currency Factor" <> 0 then
                        RecTemp."Exchange Rate" := gCU_AHSGP.Divider(1, gRec_SCMH."Currency Factor")
                    else
                        RecTemp."Exchange Rate" := 1;

                    RecTemp."Line No." := gRec_SCML."Line No.";
                    RecTemp."Sales Order" := ipText_SO;
                    RecTemp."Item Number" := gRec_SCML."No.";
                    RecTemp."Search Name" := gRec_SCML."NWV Vietnamese Description";
                    RecTemp.Description := gRec_SCML.Description;
                    RecTemp.Unit := gRec_SCML."Unit of Measure Code";
                    RecTemp."VAT %" := gRec_SCML."VAT %";
                    RecTemp."VAT Prod. Posting Group" := gRec_SCML."VAT Prod. Posting Group";

                    if gRec_SCML.Type = "Sales Line Type"::"G/L Account" then begin
                        lText_Item := gRec_SCML."No.";
                        if lText_Item.StartsWith('511') or lText_Item.StartsWith('521') then begin
                            RecTemp.Quantity := gRec_SCML.Quantity * lInt_Sign;
                            RecTemp."Unit Price" := gRec_SCML."Unit Price";
                            RecTemp.Amount := gRec_SCML."Line Amount" * lInt_Sign;
                            RecTemp."Amount (LCY)" := RecTemp.Amount * RecTemp."Exchange Rate";
                            RecTemp."Sales Tax Amount" := (gRec_SCML."VAT Base Amount" * RecTemp."VAT %" / 100) * lInt_Sign;
                        end;
                    end else begin
                        RecTemp.Quantity := gRec_SCML.Quantity * lInt_Sign;
                        RecTemp."Unit Price" := gRec_SCML."Unit Price";
                        RecTemp.Amount := gRec_SCML."Line Amount" * lInt_Sign;
                        RecTemp."Amount (LCY)" := RecTemp.Amount * RecTemp."Exchange Rate";
                        RecTemp."Sales Tax Amount" := (gRec_SCML."VAT Base Amount" * RecTemp."VAT %" / 100) * lInt_Sign;
                    end;

                    RecTemp."Cost Amount" := GetCostAmount(lInt_ILE_No, gRec_SCMH."No.", gRec_SCML."Line No.", gRec_SCML."No.", gRec_SCMH."Posting Date") * lInt_Sign;
                    GetWarehouse(RecTemp."Packing Slip", RecTemp.Warehouse, RecTemp."Physical Date", lInt_ILE_No);
                    lList_Text_DimSet := gCU_AHSGP.GetAllDimensionCodeValue(gRec_SCML."Dimension Set ID");
                    RecTemp."Branch Code" := lList_Text_DimSet.Get(1);
                    RecTemp."Branch Name" := lList_Text_DimSet.Get(2);
                    RecTemp."BU Code" := lList_Text_DimSet.Get(3);
                    RecTemp."BU Name" := lList_Text_DimSet.Get(4);
                    RecTemp."Cost Center" := lList_Text_DimSet.Get(5);
                    RecTemp."Cost Center Name" := lList_Text_DimSet.Get(6);
                end;

            2:
                begin
                    lInt_Sign := 1;
                    RecTemp."Posting Date" := gRec_GLE."Posting Date";
                    RecTemp."Document No." := gRec_GLE."External Document No.";
                    RecTemp."Invoice Date" := gRec_GLE."Posting Date";
                    RecTemp."Invoice No." := gRec_GLE."NWV EI Invoice No.";
                    RecTemp."Credit Note" := false;
                    RecTemp."Customer Name" := gRec_GLE.Description;
                    RecTemp."Item Number" := gRec_GLE."G/L Account No.";
                    RecTemp."Search Name" := gRec_GLE."NWV Vietnamese Description";
                    RecTemp.Amount := gRec_GLE.Amount * lInt_Sign;
                    RecTemp."Amount (LCY)" := gRec_GLE.Amount * lInt_Sign;
                end;
        end;

        RecTemp.Insert();
    end;

    local procedure GetDocSO(ipText_DocNo: Text): Text
    var
        lRec_SIH: Record "Sales Invoice Header";
        lRec_SIL: Record "Sales Invoice Line";
        lText_SO: Text;
    begin
        if ipText_DocNo <> '' then begin
            lRec_SIL.SetRange("Document No.", ipText_DocNo);
            if lRec_SIL.FindSet() then
                repeat
                    if not lText_SO.Contains(lRec_SIL."Order No.") then gCU_AHSGP.AddString(lText_SO, lRec_SIL."Order No.", '|');
                until lRec_SIL.Next() < 1;
        end;

        exit(lText_SO);
    end;

    local procedure GetCostAmount(var vpInt_ILE_No: Integer; ipText_DocNo: Text; ipInt_LineNo: Integer; ipText_ItemNo: Text; ipDate_Posting: Date) opDec_RT: Decimal
    var
        lQue_AHSVE4: Query "AHS Value Entry 4";
    begin
        lQue_AHSVE4.SetRange(Document_No_Filter, ipText_DocNo);
        lQue_AHSVE4.SetRange(Document_Line_No_Filter, ipInt_LineNo);
        lQue_AHSVE4.Open();
        while lQue_AHSVE4.Read() do begin
            vpInt_ILE_No := lQue_AHSVE4.Item_Ledger_Entry_No;
            opDec_RT += -lQue_AHSVE4.CostAmtActSum;
        end;
        lQue_AHSVE4.Close();
    end;

    local procedure GetWarehouse(var vpCode_DocNo: Code[20]; var vpCode_Location: Code[10]; var vpDate_Posting: Date; ipInt_EntryNo: Integer)
    var
        lRec_ILE: Record "Item Ledger Entry";
    begin
        lRec_ILE.SetRange("Entry No.", ipInt_EntryNo);
        if lRec_ILE.FindFirst() then begin
            vpCode_DocNo := lRec_ILE."Document No.";
            vpCode_Location := lRec_ILE."Location Code";
            vpDate_Posting := lRec_ILE."Posting Date"
        end;
    end;

    var
        DocumentNo: Text;
        InvoiceAccount: Text;
        eInvoiceNo: Text;
        OrigeInvoiceNo: Text;
        SalesOrder: Text;
        CustomerNo: Text;
        ItemNo: Text;
        FromPostingDate: Date;
        ToPostingDate: Date;
        VATProdPostingGroup: Text;
        gRec_SIH: Record "Sales Invoice Header";
        gRec_SIL: Record "Sales Invoice Line";
        gRec_SCMH: Record "Sales Cr.Memo Header";
        gRec_SCML: Record "Sales Cr.Memo Line";
        gRec_GLE: Record "G/L Entry";
        gRec_SP: Record "Salesperson/Purchaser";
        gCU_AHSGP: Codeunit "AHS General Process";
}
