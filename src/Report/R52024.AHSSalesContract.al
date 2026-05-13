report 52024 "AHS Sales Contract"
{
    ApplicationArea = All;
    Caption = 'AHS Sales Contract - R52024';
    // UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/R52024_AHSSalesContract.rdl';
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
            column(CompanyPicGroupHeader; "AHS Picutre Group Header") { }
            column(CompanyPicGroupFooter; "AHS Picutre Group Footer") { }
            column(CompanyPicHeader; "AHS Picutre Header") { }
            column(CompanyPicFooter; "AHS Picutre Footer") { }
            column(CompanyPic; Picture) { }
            column(EnglishCompanyName; "NWVQC English Company Name") { }

            column(EnglishAddress; "NWVQC English Address") { }

            column(TilteRpt; tfTitleRpt) { }
            column(TitleComp; tfTitleComp) { }
            column(ContactNameComp; tsSellerRepresent) { }
            column(ContactTitleComp; tsSellerTitle) { }

            dataitem(SH; "Sales Header")
            {
                DataItemTableView = sorting("Document Type", "No.") where("Document Type" = const("Sales Document Type"::"Blanket Order"));

                column(DocumentNo; "No.") { }
                column(ContractNo; "NWV AHS Contract No.") { }//c
                column(ContractSigningDate; "NWV AHS Contract Signing Date") { }//c
                column(SelltoCustomerNo; "Sell-to Customer No.") { }
                column(SelltoCustomerName; "Sell-to Customer Name") { }
                column(SelltoPhoneNo; "Sell-to Phone No.") { }
                column(SelltoContactNo; "Sell-to Contact No.") { }
                column(SelltoAddress; StrSubstNo('%1 %2', "Sell-to Address", "Sell-to Address 2")) { }
                column(SalespersonCode; "Salesperson Code") { }
                column(PackingList; "NWV AHS Packing List") { }
                column(PackingSize; "NWV AHS Packing Size") { }
                // column(NWVAHSPortofloading; "NWV AHS Port of loading") { }
                // column(NWVAHSPortofdischarge; "NWV AHS Port of discharge") { }
                column(RequestedDeliveryDate; tfDeliveryTime) { }
                column(PaymentTermsCode; "Payment Terms Code") { }
                column(Shipment_Method_Code; "Shipment Method Code") { }
                column(DueDate; "Due Date") { }
                column(ExternalDocumentNo; "External Document No.") { }
                column(DocumentDate; "Document Date") { }
                // column(AHSApproximateQuantity; "AHS Approximate Quantity") { }
                // column(NWVAHSOtherRequirement; "NWV AHS Other Requirement") { }
                // column(NWVAHSOther; "NWV AHS Other") { }
                // column(NWVAHSPONo; "NWV AHS PO No.") { }

                column(CurrencyCode; tfCurrencyCode) { }
                column(SelltoFaxNo; tfSelltoFaxNo) { }
                column(SelltoContactName; tfSelltoContactName) { }
                column(SelltoContactTitle; tfSelltoContactTitle) { }
                column(PaymTermDesc; tfPaymTermDesc) { }
                column(FOBDesc; tfFOBDesc) { }
                column(CurrencyDesc; tfCurrencyDesc) { }
                column(BankName; tfBankName) { }
                column(CompBankAddress; tfCompBankAddress) { }
                column(SWIFTCode; tfSwiftCode) { }
                column(BankAccountNo; tfBankAccountNo) { }
                column(VATBusPostingGr; tfVATBusPostingGr) { }

                dataitem(SL; "Sales Line")
                {
                    DataItemLink = "Document No." = field("No.");
                    DataItemLinkReference = SH;
                    DataItemTableView = sorting("Document Type", "Document No.", "Line No.");

                    column(No; "No.") { }
                    column(Quantity; Quantity) { }
                    column(UnitPrice; "Unit Price") { }
                    column(QuantityBase; "Quantity (Base)") { }
                    column(LineAmount; "Line Amount") { }
                    column(Type_SL; 1) { }

                    column(UnitofMeasureCode; gText_Field_UOM) { }
                    column(UnitofMeasureCodeHeader; gText_Field_UOMHeader) { }
                    column(ItemType; ifItemType) { }
                    column(Description; tfDescription) { }
                    column(ItemName; tfItemName) { }
                    column(Origin; tfOrigin) { }
                    column(ShelfLife; tfShelfLife) { }
                    column(PackingSpecification; tfPackingSpecification) { }
                    column(PackingStandard; tfPackingStandard) { }
                    column(LabellingStandard; tfLabellingStandard) { }

                    trigger OnAfterGetRecord()
                    var
                        recI: Record Item;
                        tPackingSize: Text;
                        recCR: Record "Country/Region";
                        lRec_UOM: Record "Unit of Measure";
                    begin
                        tfOrigin := '';
                        tfShelfLife := '';
                        tfPackingSpecification := '';
                        tfItemName := '';
                        ifItemType := 0;
                        gText_Field_Code := '';

                        if tfVATBusPostingGr = 'OVERSEA' then begin
                            lRec_UOM.SetRange(Code, SL."Unit of Measure Code");
                            if lRec_UOM.FindFirst() then begin
                                gText_Field_UOM := lRec_UOM."AHS English Description";
                                if not gText_Field_UOMHeader.Contains(lRec_UOM."AHS English Description") then gCU_AHSGP.AddString(gText_Field_UOMHeader, lRec_UOM."AHS English Description", '|');
                            end;
                        end else begin
                            gText_Field_UOM := SL."Unit of Measure Code";
                            if not gText_Field_UOMHeader.Contains(SL."Unit of Measure Code") then gCU_AHSGP.AddString(gText_Field_UOMHeader, SL."Unit of Measure Code", '|');
                        end;

                        case SL.Type of
                            "Sales Line Type"::Item:
                                begin
                                    recI.SetRange("No.", SL."No.");
                                    if recI.FindFirst() then begin
                                        // tfPackingSpecification := recI."NWV AHS Packing Specification";

                                        // tfItemName := recI."NWV MAITN Description 4";

                                        // tfShelfLife := StrSubstNo('%1', recI."NWV AHS Shelf Life");
                                        if tfShelfLife.Contains('D') then begin
                                            tfShelfLife := tfShelfLife.Replace('D', ' Days');
                                        end;
                                        if tfShelfLife.Contains('M') then begin
                                            tfShelfLife := tfShelfLife.Replace('M', ' Months');
                                        end;
                                        if tfShelfLife.Contains('Y') then begin
                                            tfShelfLife := tfShelfLife.Replace('Y', ' Years');
                                        end;

                                        // if SL."NWV AHS Packing Size" <> '' then tPackingSize := SL."NWV AHS Packing Size" else tPackingSize := recI."NWV AHS Packing";

                                        if recCR.Get(recI."Country/Region of Origin Code") then
                                            tfOrigin := recCR.Name;

                                        // gText_Field_Code := recI."NWV AHS Lot No. Prefix";
                                    end;

                                    // tfDescription := StrSubstNo('%1%2Code: %3%4Packing: %5', recI."NWV MAITN Description 4", Crlf, gText_Field_Code, Crlf, tfPackingSpecification);
                                    // tfPackingStandard := StrSubstNo('As per %1''s standard specification', SL."NWV AHS Packing Standard");
                                    // tfLabellingStandard := StrSubstNo('As per %1''s standard specification', SL."NWV AHS Labelling Standard");
                                end;
                            "Sales Line Type"::"G/L Account":
                                begin
                                    ifItemType := 1;
                                    recGLA.Reset();
                                    recGLA.SetRange("No.", SL."No.");
                                    if recGLA.FindFirst() then begin
                                        tfItemName := recGLA.Name;
                                    end;

                                    tfDescription := StrSubstNo('%1', tfItemName);
                                end;
                        end;
                    end;
                }

                dataitem(DR; "NWV AHS Document Requirements")
                {
                    DataItemLink = "Customer No." = field("Sell-to Customer No.");
                    DataItemLinkReference = SH;
                    DataItemTableView = sorting("Line No.") where(Use = const(true));

                    column(DocumentName_DR; "Document Name") { }
                    column(Original_DR; Original) { }
                    column(Photo_DR; Photo) { }
                    column(Type_DR; 2) { }
                }

                trigger OnAfterGetRecord()
                var
                    recC: Record Customer;
                    recContact: Record Contact;
                    recPaymentTerm: Record "Payment Terms";
                    recExitPoint: Record "Entry/Exit Point";
                    recCurrency: Record Currency;
                    recBankAccount: Record "Bank Account";
                begin
                    tfSelltoFaxNo := '';
                    tfVATBusPostingGr := '';
                    recC.SetRange("No.", SH."Sell-to Customer No.");
                    if recC.FindFirst() then begin
                        tfSelltoFaxNo := recC."Fax No.";
                        tfVATBusPostingGr := recC."VAT Bus. Posting Group";
                    end;

                    tfSelltoContactName := '';
                    tfSelltoContactTitle := '';
                    if SH."Sell-to Contact No." <> '' then begin
                        recContact.SetRange("No.", SH."Sell-to Contact No.");
                        if recContact.FindFirst() then begin
                            tfSelltoContactName := recContact.Name;
                            tfSelltoContactTitle := recContact."Job Title";
                        end;
                    end;

                    tfPaymTermDesc := '';
                    if SH."Payment Terms Code" <> '' then begin
                        recPaymentTerm.SetRange("Code", SH."Payment Terms Code");
                        if recPaymentTerm.FindFirst() then begin
                            if tfVATBusPostingGr = 'OVERSEA' then tfPaymTermDesc := recPaymentTerm."AHS English Description" else tfPaymTermDesc := recPaymentTerm.Description;
                        end;
                    end;

                    tfFOBDesc := '';
                    if SH."Shipment Method Code" <> '' then begin
                        tfFOBDesc := SH."Shipment Method Code";
                    end;

                    if SH."Exit Point" <> '' then begin
                        recExitPoint.Reset();
                        recExitPoint.SetRange("Code", SH."Exit Point");
                        if recExitPoint.FindFirst() then begin
                            if tfFOBDesc <> '' then
                                tfFOBDesc += ', ' + recExitPoint.Description
                            else
                                tfFOBDesc := recExitPoint.Description;
                        end;
                    end;

                    tfCurrencyCode := '';
                    tfCurrencyDesc := '';
                    if SH."Currency Code" <> '' then begin
                        tfCurrencyCode := SH."Currency Code";
                        recCurrency.Reset();
                        recCurrency.SetRange("Code", SH."Currency Code");
                        if recCurrency.FindFirst() then begin
                            tfCurrencyDesc := recCurrency.Description;
                        end;
                    end else begin
                        tfCurrencyCode := 'VND';
                        tfCurrencyDesc := 'VND';
                    end;

                    tfDeliveryTime := '';
                    if SH."Requested Delivery Date" <> 0D then begin
                        tfDeliveryTime := Format(SH."Requested Delivery Date", 0, '<Month Text, 3> <Year4>');

                        //     if SH."NWV AHS Req. Delivery To Date" <> 0D then begin
                        //         if not tfDeliveryTime.Contains(Format(SH."NWV AHS Req. Delivery To Date", 0, '<Month Text, 3> <Year4>')) then tfDeliveryTime += ' - ' + Format(SH."NWV AHS Req. Delivery To Date", 0, '<Month Text, 3> <Year4>');
                        //     end;
                        // end else begin
                        //     if SH."NWV AHS Req. Delivery To Date" <> 0D then tfDeliveryTime := Format(SH."NWV AHS Req. Delivery To Date", 0, '<Month Text, 3> <Year4>');
                    end;

                    tfBankName := '';
                    tfCompBankAddress := '';
                    tfSwiftCode := '';
                    tfBankAccountNo := '';
                    if SH."Company Bank Account Code" <> '' then begin
                        recBankAccount.SetRange("No.", SH."Company Bank Account Code");
                        if recBankAccount.FindFirst() then begin
                            tfBankName := recBankAccount.Name;
                            if recBankAccount."Bank Branch No." <> '' then tfBankName += ' - ' + recBankAccount."Bank Branch No.";

                            tfCompBankAddress := recBankAccount.Address;
                            tfSwiftCode := recBankAccount."SWIFT Code";
                            tfBankAccountNo := recBankAccount."Bank Account No.";
                        end;
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    if tsDocNo <> '' then SetRange("No.", tsDocNo) else CurrReport.Break();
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
                group("Filter")
                {
                    field(tsDocNo; tsDocNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Blanket Sales Order';
                        TableRelation = "Sales Header"."No." where("Document Type" = const("Sales Document Type"::"Blanket Order"));
                    }
                }
                group("Represent Information")
                {
                    field(tsSellerRepresent; tsSellerRepresent)
                    {
                        ApplicationArea = All;
                        Caption = 'Represented By';
                    }
                    field(tsSellerTitle; tsSellerTitle)
                    {
                        ApplicationArea = All;
                        Caption = 'Title';
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            // tfTitleComp := 'Asia Coconut Processing Join Stock Company';
            tfTitleRpt := 'SALES CONTRACT';
            tsSellerRepresent := 'Mr. Sun Zhenyu';
            tsSellerTitle := 'International Sales Director';
            Crlf := cuTH.CRLFSeparator();
        end;
    }

    #region - AHS Func
    procedure SetParameters(ivtParm: Text)
    var
    begin
        tsDocNo := ivtParm;
    end;
    #endregion

    //Global
    var
        gCU_AHSGP: Codeunit "AHS General Process";
        gText_Field_Code: Text;
        gText_Field_UOM: Text;
        gText_Field_UOMHeader: Text;
        tfTitleRpt: Text;
        tfTitleComp: Text;
        tsDocNo: Text;
        tsSellerRepresent: Text;
        tsSellerTitle: Text;
        tfSelltoFaxNo: Text;
        tfSelltoContactName: Text;
        tfSelltoContactTitle: Text;
        tfPaymTermDesc: Text;
        tfCompBankAddress: Text;
        tfFOBDesc: Text;
        tfCurrencyDesc: Text;
        tfCurrencyCode: Text;
        tfDescription: Text;
        Crlf: Text[2];
        cuTH: Codeunit "Type Helper";
        tfOrigin: Text;
        tfShelfLife: Text;
        tfPackingSpecification: Text;
        tfPackingStandard: Text;
        tfLabellingStandard: Text;
        tfDeliveryTime: Text;
        tfBankName: Text;
        tfSwiftCode: Text;
        tfBankAccountNo: Text;
        tfVATBusPostingGr: Text;
        tfItemName: Text;
        ifItemType: Integer;
        recGLA: Record "G/L Account";
}