report 51006 "AHS Proforma Invoice"
{
    ApplicationArea = All;
    Caption = 'AHS Proforma Invoice';
    DefaultLayout = RDLC;
    RDLCLayout = 'src/layout/R51006_AHSProformaInvoice.rdl';
    DataAccessIntent = ReadOnly;

    dataset
    {
        dataitem(CompInfo; "Company Information")
        {
            DataItemTableView = sorting("Primary Key");

            column(CompanyName; Name) { }
            column(CompanyAddress; Address + ' ' + "Address 2") { }
            column(CompanyPhone; "Phone No.") { }
            column(CompanyTeleFax; "Telex No.") { }
            column(VatRegNo; "VAT Registration No.") { }
            column(CompanyPic; Picture) { }
            column(CompanyPicGroupHeader; "AHS Picutre Group Header") { }
            column(CompanyPicGroupFooter; "AHS Picutre Group Footer") { }
            column(CompanyPicHeader; "AHS Picutre Header") { }
            column(CompanyPicFooter; "AHS Picutre Footer") { }
            column(companyEnglishName; "NWVQC English Company Name") { }
            column(companyEnglishAddress; "NWVQC English Address") { }
            // column(BankName; tfBankName) { }
            // column(CompBankAddress; tfCompBankAddress) { }
            // column(SWIFTCode; tfSwiftCode) { }
            // column(BankAccountNo; tfBankAccountNo) { }
            column(BankName; 'HSBC Bank (Viet Nam) Ltd') { }
            // column(CompBankAddress; 'Floor 1,2,6 the Metropolitan, 235 Dong Khoi street, Ben Nghe ward, District 1, Ho Chi Minh, Viet Nam') { }
            column(CompBankAddress; 'Yen Hoa Hamlet, Vinh Tuong Commune, Nghe An Province, Viet Nam') { }
            column(SWIFTCode; 'HSBCVNVX') { }
            column(BankAccountNo; '090570755101 (USD)') { }
            column(TitleComp; tfTitleComp) { }

            dataitem(SalesHeader; "Sales Header")
            {
                RequestFilterFields = "No.";

                column(No; "No.") { }
                column(OrderDate; "Order Date") { }
                column(DocumentDate; "Document Date") { }
                column(PostingDate; "Posting Date") { }
                column(TradeTerm; gText_Field_TradingTerm) { }
                column(RequestedDeliveryDate; "Requested Delivery Date") { }
                column(SelltoCustomerName; "Sell-to Customer Name") { }
                column(SelltoAddress; "Sell-to Address" + ' ' + "Sell-to Address 2") { }
                column(SelltoPhoneNo; "Sell-to Phone No.") { }
                column(PortOfLoading; gText_Field_PortLoadingDesc) { }
                column(PortOfDischarge; "NWV AHS Port of discharge") { }
                column(ContractNo; "NWV AHS Contract No.") { }
                column(ContractSigningDate; "NWV AHS Contract Signing Date") { }
                column(InvoiceNo; "AHS Proforma Invoice") { }
                column(Prepayment; "AHS Prepayment %") { }
                column(Currency; tfCurrency) { }
                column(CurrencyDesc; tfCurrencyDesc) { }
                column(ShippingTime; tfShippingTime) { }
                column(PaymTermDesc; tfPaymTermDesc) { }
                column(FOBDesc; tfFOBDesc) { }
                // column(UOMVar; tfUOMVar) { }
                column(Deposit; decfDeposit) { }
                column(Remaining; decfRemaining) { }
                column(RemainingPercent; decfRemainingPercent) { }

                dataitem(SalesLine; "Sales Line")
                {
                    DataItemLink = "Document No." = field("No."), "Document Type" = field("Document Type");
                    DataItemTableView = sorting("No.", "Line No.");

                    column(ItemNo; "No.") { }
                    column(ItemName; GetItemDesc("No.", 4)) { }
                    column(UnitOfMeasure; "Unit of Measure Code") { }
                    column(Packing; "NWV AHS Packing") { }
                    column(Quantity; Quantity) { }
                    column(UnitPrice; "Unit Price") { }
                    column(LineAmount; "Line Amount") { }
                }

                trigger OnAfterGetRecord()
                var
                    lRec_POL: Record "NWV AHS Port Of Loading";
                    lRec_SM: Record "Shipment Method";
                    recBankAccount: Record "Bank Account";
                    recCurrency: Record Currency;
                    recPT: Record "Payment Terms";
                begin
                    if SalesHeader."Currency Code" <> '' then begin
                        tfCurrency := SalesHeader."Currency Code";
                        recCurrency.Reset();
                        recCurrency.SetRange("Code", SalesHeader."Currency Code");
                        if recCurrency.FindFirst() then begin
                            tfCurrencyDesc := recCurrency.Description;
                        end;
                    end else begin
                        tfCurrency := 'VND';
                        tfCurrencyDesc := 'VND';
                    end;

                    if SalesHeader."Exit Point" <> '' then begin
                        recExitPoint.Reset();
                        recExitPoint.SetRange("Code", SalesHeader."Exit Point");
                        if recExitPoint.FindFirst() then begin
                            tfFOBDesc := recExitPoint.Description;
                        end;
                    end;

                    if SalesHeader."Payment Terms Code" <> '' then begin
                        recPT.Reset();
                        recPT.SetRange(Code, SalesHeader."Payment Terms Code");
                        if recPT.FindFirst() then
                            tfPaymTermDesc := recPT."AHS English Description";
                    end;

                    tfShippingTime := '';
                    if SalesHeader."Requested Delivery Date" <> 0D then begin
                        tfShippingTime := Format(SalesHeader."Requested Delivery Date", 0, '<Month Text, 3> <Year4>');
                    end;

                    gText_Field_PortLoadingDesc := '';
                    if lRec_POL.Get("NWV AHS Port of loading") then gText_Field_PortLoadingDesc := lRec_POL.Description;

                    gText_Field_TradingTerm := '';
                    if lRec_SM.Get("Shipment Method Code") then gText_Field_TradingTerm := lRec_SM.Description;

                    AmountInWords();
                    // decfDeposit := (decfTotalSales * SalesHeader."AHS Prepayment %") / 100;
                    // decfRemaining := decfTotalSales - decfDeposit;
                    // decfRemainingPercent := 100 - SalesHeader."AHS Prepayment %";
                    decfDeposit := SalesHeader."AHS Prepayment Amount";
                    decfRemaining := decfTotalSales - decfDeposit;
                    decfRemainingPercent := 100 - SalesHeader."AHS Prepayment %";
                end;
            }
        }
    }
    requestpage
    {
        trigger OnOpenPage()
        begin
            // tfTitleComp := 'ASIA COCONUT PROCESSING JSC';
            Crlf := cuTH.CRLFSeparator();
        end;
    }

    local procedure AmountInWords()
    var
        AmountInWordsCode: Codeunit "NWV Amount In Words";
        _SalesLine: Record "Sales Line";
        SalesAmount: Decimal;
        SalesAmountLCY: Decimal;
    begin
        _SalesLine.SetFilter("Document No.", SalesHeader."No.");
        _SalesLine.SetFilter("Document Type", 'Order');
        if _SalesLine.FindSet() then begin
            SalesAmount := 0;
            repeat
                SalesAmount += _SalesLine."Line Amount";
                SalesAmountLCY += _SalesLine.Amount;

            until _SalesLine.Next() = 0;
        end;
        decfTotalSales := SalesAmount;
    end;

    local procedure GetItemDesc(ipText_Item: Text; ipInt_TypeOfDesc: Integer): Text
    var
        lRec_Item: Record Item;
    begin
        if lRec_Item.Get(ipText_Item) then begin
            case ipInt_TypeOfDesc of
                2:
                    exit(lRec_Item."Description 2");
                3:
                    exit(lRec_Item."NWV MAITN Description 3");
                4:
                    exit(lRec_Item."NWV MAITN Description 4");
                else
                    exit(lRec_Item."Description");
            end;
        end;

        exit('');
    end;

    var
        gText_Field_PortLoadingDesc: Text;
        gText_Field_TradingTerm: Text;
        tfTitleComp: Text;
        Crlf: Text[2];
        cuTH: Codeunit "Type Helper";
        recI: Record Item;
        recExitPoint: Record "Entry/Exit Point";
        tfCurrency: Text;
        tfFOBDesc: Text;
        // tfBankName: Text;
        // tfCompBankAddress: Text;
        // tfSwiftCode: Text;
        // tfBankAccountNo: Text;
        decfTotalSales: Decimal;
        decfDeposit: Decimal;
        decfRemaining: Decimal;
        decfRemainingPercent: Decimal;
        tfShippingTime: Text;
        // tfUOMVar: Text;
        tfCurrencyDesc: Text;
        tfPaymTermDesc: Text;
}
