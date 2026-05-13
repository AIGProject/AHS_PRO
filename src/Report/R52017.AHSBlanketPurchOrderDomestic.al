report 52017 "AHS Blanket Purch. Ord Dom"
{
    ApplicationArea = All;
    Caption = 'AHS Blanket Purch. Order Domestic - R52017';
    DefaultLayout = RDLC;
    RDLCLayout = 'src/layout/R52017_AHSBlanketPurchOrderDomestic.rdl';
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

            column(CompanyPic; Picture) { }
            column(CompanyPicGroupHeader; "AHS Picutre Group Header") { }
            column(CompanyPicGroupFooter; "AHS Picutre Group Footer") { }
            column(CompanyPicHeader; "AHS Picutre Header") { }
            column(CompanyPicFooter; "AHS Picutre Footer") { }
            column(BankName; "Bank Name" + ' - ' + "Bank Branch No.") { }
            column(BankAccountNo; "Bank Account No.") { }
            column(SWIFTCode; "SWIFT Code") { }

            dataitem(PurchaseHeader; "Purchase Header")
            {
                RequestFilterFields = "No.";

                column(No; "No.") { }
                column(BuyfromVendorNo; "Buy-from Vendor No.") { }
                column(BuyfromVendorName; "Buy-from Vendor Name") { }
                column(BuyfromAddress; "Buy-from Address" + ' ' + "Buy-from Address 2") { }
                column(DocumentDate; "Document Date") { }
                column(OrderDate; "Order Date") { }
                column(ExpectedReceiptDate; "Expected Receipt Date") { }
                column(BuyfromContact; "Buy-from Contact") { }
                column(ContactPerson; tfContactPerson) { }
                column(ShiptoAddress; "Ship-to Address" + ' ' + "Ship-to Address 2") { }
                column(ShiptoContact; "Ship-to Contact") { }
                column(ShiptoPhoneNo; "Ship-to Phone No.") { }
                column(DeliveryDocuments; "NWV AHS Delivery Documents") { }
                column(DocumentRequire; "AHS Document Require") { }
                column(PurchaserReceiving; PurchaserReceiving) { }
                column(PaymenTermName; PaymenTermName) { }
                column(LineAmountInWords; LineAmountInWords) { }

                dataitem(PurchaseLine; "Purchase Line")
                {
                    DataItemLink = "Document No." = field("No."),
                               "Document Type" = field("Document Type");
                    DataItemTableView = sorting("No.", "Line No.");

                    column(LineNo; "Line No.") { }
                    column(ItemNo; "No.") { }
                    column(ItemName; Description) { }
                    column(UnitOfMeasure; "Unit of Measure Code") { }
                    column(Quantity; Quantity) { }
                    column(UnitCost; "Direct Unit Cost") { }
                    column(LineAmount; "Line Amount") { }
                    column(AmountIncludingVAT; "Amount Including VAT") { }
                    column(VATAmount; "Amount Including VAT" - "Amount") { }
                    column(Specification; gText_Field_Specification) { }
                    column(ItemReferenceNo; "Item Reference No.") { }
                    column(VAT_Percent; "VAT %") { }
                    column(AHSNotesLine; "AHS Notes") { }

                    trigger OnAfterGetRecord()
                    begin
                        AmountInWords();
                        GetDataTable();
                    end;
                }
            }
        }
    }

    local procedure GetDataTable()
    var
        Purchaser: Record "Salesperson/Purchaser";
        ContactTable: Record Contact;
        lRec_CountryRegion: Record "Country/Region";
        lText_ItemDesc3: Text;
    begin
        if PurchaseHeader."Purchaser Code" <> '' then begin
            Purchaser.SetRange(Code, PurchaseHeader."Purchaser Code");
            if Purchaser.FindFirst() then begin
                if Purchaser.Name <> '' then PurchaserReceiving := Purchaser.Name;

                if Purchaser."E-Mail" <> '' then begin
                    if PurchaserReceiving = '' then
                        PurchaserReceiving := Purchaser."E-Mail"
                    else
                        PurchaserReceiving := StrSubstNo('%1 - %2', PurchaserReceiving, Purchaser."E-Mail");
                end;

                if Purchaser."Phone No." <> '' then begin
                    if PurchaserReceiving = '' then
                        PurchaserReceiving := Purchaser."Phone No."
                    else
                        PurchaserReceiving := StrSubstNo('%1 - %2', PurchaserReceiving, Purchaser."Phone No.");
                end;
            end;
        end;

        tfContactPerson := '';
        if ContactTable.Get(PurchaseHeader."Buy-from Contact No.") then begin
            if ContactTable.Name <> '' then tfContactPerson := ContactTable.Name;

            if ContactTable."E-Mail" <> '' then begin
                if tfContactPerson <> '' then begin
                    tfContactPerson := StrSubstNo('%1 - %2', tfContactPerson, ContactTable."E-Mail");
                end else begin
                    tfContactPerson := ContactTable."E-Mail";
                end;
            end;

            if ContactTable."Mobile Phone No." <> '' then begin
                if tfContactPerson <> '' then begin
                    tfContactPerson := StrSubstNo('%1 - %2', tfContactPerson, ContactTable."Mobile Phone No.");
                end else begin
                    tfContactPerson := ContactTable."Mobile Phone No.";
                end;
            end;
        end;

        PaymenTermName := cuAHSGP.GetPaymTerm(PurchaseHeader."Payment Terms Code");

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
        PurchAmountIncludingVAT: Decimal;
    begin

        PurchLine.SetFilter("Document No.", PurchaseHeader."No.");
        PurchLine.SetFilter("Document Type", 'Blanket Order');
        if PurchLine.FindSet() then begin
            PurchAmount := 0;
            PurchAmountIncludingVAT := 0;
            repeat
                PurchAmount += PurchLine."Line Amount";
                PurchAmountLCY += PurchLine.Amount;
                PurchAmountIncludingVAT += PurchLine."Amount Including VAT";
            until PurchLine.Next() = 0;
        end;
        LineAmountInWords := AmountInWordsCode.Amount2VNWordWithCurrencyRTC(PurchAmountIncludingVAT, '');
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
        PurchaserReceiving: Text;
        gText_Field_Specification: Text;
        tfContactPerson: Text;
        PaymenTermName: Text;
        LineAmountInWords: Text;
        cuAHSGP: Codeunit "AHS General Process";
}
