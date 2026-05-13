report 52018 "AHS Blanket Purch. Ord Oversea"
{
    ApplicationArea = All;
    Caption = 'AHS Blanket Purch. Order Oversea - R52018';
    DefaultLayout = RDLC;
    RDLCLayout = 'src/layout/R52018_AHSBlanketPurchOrderOversea.rdl';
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
            column(EMail; "E-Mail") { }
#pragma warning disable AL0432
            column(HomePage; "Home Page") { }
#pragma warning restore AL0432
            column(EnglishCompanyName; "NWVQC English Company Name") { }
            column(EnglishAddress; "NWVQC English Address") { }
            column(CompanyPicGroupHeader; "AHS Picutre Group Header") { }
            column(CompanyPicGroupFooter; "AHS Picutre Group Footer") { }
            column(CompanyPicHeader; "AHS Picutre Header") { }
            column(CompanyPicFooter; "AHS Picutre Footer") { }
            column(CompanyPic; Picture) { }
            column(BankName; "Bank Name" + ' - ' + "Bank Branch No.") { }
            column(BankAccountNo; "Bank Account No.") { }
            column(SWIFTCode; "SWIFT Code") { }

            dataitem(PurchaseHeader; "Purchase Header")
            {
                RequestFilterFields = "No.";

                column(No; "No.") { }
                column(BuyfromVendorName; "Buy-from Vendor Name") { }
                column(BuyfromAddress; "Buy-from Address" + ' ' + "Buy-from Address 2") { }
                column(BuyfromContact; "Buy-from Contact") { }
                column(BuyfromBankName; VendBank.Name) { }
                column(BuyfromBankAddress; VendBank.Address + ' ' + VendBank."Address 2") { }
                column(BuyfromBankAccount; VendBank."Bank Account No.") { }
                column(BuyfromBankIBAN; VendBank.IBAN) { }
                column(BuyfromBankSwiftCode; VendBank."SWIFT Code") { }
                column(BuyfromBankIntermediaryName; VendBank."AHS Intermediary Bank") { }
                column(BuyfromBankIntermediarySwiftCode; VendBank."Bank Clearing Code") { }
                column(DocumentDate; "Document Date") { }
                column(OrderDate; "Order Date") { }
                column(ExpectedReceiptDate; "Expected Receipt Date") { }
                column(ShiptoAddress; "Ship-to Address" + ' ' + "Ship-to Address 2") { }
                column(ShiptoContact; "Ship-to Contact") { }
                column(ShiptoPhoneNo; "Ship-to Phone No.") { }
                column(Incoterms; "NWV AHS Incoterms") { }
                column(DeliveryDocuments; "NWV AHS Delivery Documents") { }
                column(EntryPointName; EntryPointName) { }
                column(PaymentTermsName; PaymentTermsName) { }
                // column(Shipment; "NWV AHS Shipment") { }
                column(TermAndConditions; "NWV AHS Term and conditions") { }
                column(LineAmountInWords; LineAmountInWords) { }
                column(CurrencyCode; CurrencyCode) { }
                column(DocumentRequire; "AHS Document Require") { }
                column(ETDDate; "NWV AHS ETD Date") { }
                column(ETADate; "NWV AHS ETA Date") { }
                column(ContractNo; "NWV AHS Contract No.") { }

                column(PIC; tfPIC) { }
                column(PICPhone; tfPICPhone) { }
                column(PICEmail; tfPICEmail) { }
                column(PICSeller; tfPICSeller) { }
                column(PICPhoneSeller; tfPICPhoneSeller) { }
                column(PICFaxSeller; tfPICFaxSeller) { }

                dataitem(PurchaseLine; "Purchase Line")
                {
                    DataItemLink = "Document No." = field("No."),
                               "Document Type" = field("Document Type");
                    DataItemTableView = sorting("No.", "Line No.");

                    column(ItemNo; "No.") { }
                    column(LineNo; "Line No.") { }
                    column(UnitOfMeasure; GetUOMDescEng("Unit of Measure Code")) { }
                    column(Quantity; Quantity) { }
                    column(UnitCost; "Direct Unit Cost") { }
                    column(LineAmount; "Line Amount") { }
                    column(Specification; gText_Field_Specification) { }
                    column(ItemReferenceNo; "Item Reference No.") { }
                    column(AHSNotesLine; "AHS Notes") { }

                    dataitem(I; Item)
                    {
                        DataItemLink = "No." = field("No.");
                        DataItemLinkReference = PurchaseLine;
                        DataItemTableView = sorting("No.");

                        // column(NWVAHSPacking; "NWV AHS Packing") { }
                        column(Tolerance; "NWVQC % Tolerance") { }
                        column(ItemName; GetItemDesc("No.", 4)) { }
                    }

                    trigger OnAfterGetRecord()
                    begin
                        GetDataTable();
                        AmountInWords();
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    tfPIC := '';
                    tfPICPhone := '';
                    tfPICEmail := '';
                    if PurchaseHeader."Purchaser Code" <> '' then begin
                        recSP.Reset();
                        recSP.SetRange(Code, PurchaseHeader."Purchaser Code");
                        if recSP.FindFirst() then begin
                            tfPIC := recSP.Name;
                            tfPICPhone := recSP."Phone No.";
                            tfPICEmail := recSP."E-Mail";
                        end;
                    end;

                    tfPICSeller := '';
                    tfPICPhoneSeller := '';
                    tfPICFaxSeller := '';
                    if PurchaseHeader."Buy-from Contact No." <> '' then begin
                        recC.Reset();
                        recC.SetRange("No.", PurchaseHeader."Buy-from Contact No.");
                        if recC.FindFirst() then begin
                            tfPICSeller := recC.Name;
                            tfPICPhoneSeller := recC."Phone No.";
                            tfPICFaxSeller := recC."Fax No.";
                        end;
                    end;
                end;
            }
        }
    }

    local procedure GetDataTable()
    var
        EntryPoint: Record "Entry/Exit Point";
        PaymentTerm: Record "Payment Terms";
        Purchaser: Record "Salesperson/Purchaser";
        lRec_CountryRegion: Record "Country/Region";
        lText_ItemDesc3: Text;
    begin
        if PaymentTerm.Get(PurchaseHeader."Payment Terms Code") then
            PaymentTermsName := PaymentTerm.Description;
        if EntryPoint.Get(PurchaseHeader."Entry Point") then
            EntryPointName := EntryPoint.Description;
        if PurchaseHeader."Currency Code" = '' then begin
            CurrencyCode := 'VND';
        end else
            CurrencyCode := PurchaseHeader."Currency Code";

        gText_Field_Specification := '';
        if lRec_CountryRegion.Get(PurchaseLine."AHS Country/Region Origin Code") then
            gText_Field_Specification := lRec_CountryRegion."Name";
        if gText_Field_Specification <> '' then begin
            if PurchaseLine."AHS Packing Specification" <> '' then
                gText_Field_Specification += ' / ' + PurchaseLine."AHS Packing Specification";
        end else
            gText_Field_Specification := PurchaseLine."AHS Packing Specification";

        lText_ItemDesc3 := GetItemDesc(PurchaseLine."No.", 3);
        if gText_Field_Specification <> '' then begin
            if lText_ItemDesc3 <> '' then
                gText_Field_Specification += ' / ' + lText_ItemDesc3;
        end else
            gText_Field_Specification := lText_ItemDesc3;
    end;

    local procedure AmountInWords()
    var
        AmountInWordsCode: Codeunit "NWV Amount In Words";
        PurchLine: Record "Purchase Line";
        PurchAmount: Decimal;
        PurchAmountLCY: Decimal;

    begin
        PurchLine.SetFilter("Document No.", PurchaseHeader."No.");
        PurchLine.SetFilter("Document Type", 'Blanket Order');
        if PurchLine.FindSet() then begin
            PurchAmount := 0;
            repeat
                PurchAmount += PurchLine."Line Amount";
                PurchAmountLCY += PurchaseLine.Amount;
            until PurchLine.Next() = 0;
        end;
        if CurrencyCode = 'VND' then begin
            LineAmountInWords := AmountInWordsCode.Amount2VNWordWithCurrencyRTC(PurchAmount, CurrencyCode);
        end else
            LineAmountInWords := AmountInWordsCode.Amount2ENWordWithCurrency(PurchAmount, PurchLine."Currency Code");
    end;

    local procedure GetUOMDescEng(ipText_UOM: Text): Text
    var
        lRec_UOM: Record "Unit of Measure";
    begin
        if lRec_UOM.Get(ipText_UOM) then begin
            exit(lRec_UOM."AHS English Description");
        end;

        exit('');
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
        gText_Field_Specification: Text;
        VendBank: Record "Vendor Bank Account";
        PaymentTermsName: Text;
        EntryPointName: Text;
        LineAmountInWords: Text;
        CurrencyCode: Text;
        recSP: Record "Salesperson/Purchaser";
        tfPIC: Text;
        tfPICPhone: Text;
        tfPICEmail: Text;
        tfPICSeller: Text;
        tfPICPhoneSeller: Text;
        tfPICFaxSeller: Text;
        recC: Record Contact;
}
