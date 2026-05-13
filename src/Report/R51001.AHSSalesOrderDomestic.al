report 51001 "AHS Sales Order Domestic"
{
    ApplicationArea = All;
    Caption = 'AHS Sales Order Domestic - R51001';
    //UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'src/layout/R51001_AHSSalesOrderDomestic.rdl';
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
            column(CompanyBankAccountCode; "Bank Account No.") { }
            column(companyBankName; "Bank Name") { }
            column(companyBankBranchNo; "Bank Branch No.") { }

            dataitem(SalesHeader; "Sales Header")
            {
                RequestFilterFields = "No.";

                column(No; "No.") { }
                column(RequestedDeliveryDate; "Requested Delivery Date") { }
                column(PostingDate; "Posting Date") { }
                column(OrderDate; "Order Date") { }
                column(SelltoCustomerName; "Sell-to Customer Name") { }
                column(SelltoAddress; "Sell-to Address" + ' ' + "Sell-to Address 2") { }
                column(VATRegistrationNo; "VAT Registration No.") { }
                column(SelltoContactNo; "Sell-to Contact No.") { }
                column(SelltoContactName; "Sell-to Contact") { }
                column(SelltoPhoneNo; "Sell-to Phone No.") { }
                column(BilltoContactName; "Bill-to Contact") { }
                column(BilltoPhoneNo; BillContact."Phone No.") { }
                column(BilltoTitle; BillContact."Job Title") { }
                column(SalespersonName; Salesperson.Name) { }
                column(SalespersonTitle; Salesperson."Job Title") { }
                column(SalespersonPhone; Salesperson."Phone No.") { }
                column(SalespersonEmail; Salesperson."E-Mail") { }
                column(ShiptoAddress; "Ship-to Address" + ' ' + "Ship-to Address 2") { }
                column(ShiptoName; "Ship-to Name") { }
                column(ShiptoContactName; "Ship-to Contact") { }
                column(ShiptoPhoneNo; "Ship-to Phone No.") { }
                // column(Notes; "NWV AHS Notes") { }
                column(LineAmountInWords; LineAmountInWords) { }
                column(PaymentTermName; PaymentTermName) { }
                column(eInvoiceInfo; eInvoiceInfo) { }
                dataitem(SalesLine; "Sales Line")
                {
                    DataItemLink = "Document No." = field("No."),
                               "Document Type" = field("Document Type");
                    DataItemTableView = sorting("No.", "Line No.");
                    column(ItemNo; "No.") { }
                    column(ItemName; Description) { }
                    column(UnitOfMeasure; "Unit of Measure Code") { }
                    column(Quantity; Quantity) { }
                    column(UnitPrice; "Unit Price") { }
                    column(LineAmount; "Line Amount") { }
                    column(AmountIncludingVAT; "Amount Including VAT") { }
                    // column(ConfirmDeliveryDate; "NWV AHS Confirm Delivery Date") { }
                    column(ShipmentDate; "Shipment Date") { }

                    trigger OnAfterGetRecord()
                    begin
                        AmountInWords();
                        GetDataTable();
                    end;

                }
            }
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }

    local procedure GetDataTable()
    var
        TypeHelper: Codeunit "Type Helper";
        PaymentTerm: Record "Payment Terms";
        CustTable: Record Customer;
        Crlf: Text;
    begin
        Crlf := TypeHelper.CRLFSeparator();
        // CompanyInfo.Get();
        if Salesperson.Get(SalesHeader."Salesperson Code") then begin
        end;
        if BillContact.Get(SalesHeader."Bill-to Contact No.") then begin
        end;
        if PaymentTerm.Get(SalesHeader."Payment Terms Code") then begin
            PaymentTermName := PaymentTerm.Description;
        end;
        if SalesHeader."Bill-to Customer No." = SalesHeader."Sell-to Customer No." then begin
            eInvoiceInfo := 'Không';
        end else begin
            if CustTable.Get(SalesHeader."Bill-to Customer No.") then begin
                eInvoiceInfo := CustTable.Name + Crlf + CustTable.Address + ' ' + CustTable."Address 2" + Crlf + CustTable."VAT Registration No.";
            end;
        end;
    end;

    local procedure AmountInWords()
    var
        AmountInWordsCode: Codeunit "NWV Amount In Words";
        SalesLineLocal: Record "Sales Line";
        SalesAmount: Decimal;
        SalesAmountLCY: Decimal;
    begin
        SalesAmount := 0;
        SalesLineLocal.SetFilter("Document No.", SalesHeader."No.");
        SalesLineLocal.SetFilter("Document Type", Format("Sales Document Type"::Order));
        if SalesLineLocal.FindSet() then begin
            repeat
                SalesAmount += SalesLineLocal."Amount Including VAT";
                SalesAmountLCY += SalesLineLocal.Amount;
            until SalesLineLocal.Next() = 0;
        end;
        // LineAmountInWords := AmountInWordsCode.Amount2VNWord(SalesAmount);
        LineAmountInWords := AmountInWordsCode.Amount2VNWordWithCurrencyRTC(SalesAmount, '');
    end;

    var
        CompanyInfo: Record "Company Information";
        Salesperson: Record "Salesperson/Purchaser";
        BillContact: Record Contact;
        PaymentTermName: Text;
        eInvoiceInfo: Text;
        LineAmountInWords: Text;
}
