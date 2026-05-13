report 52071 "AHS Debit Confirm 2"
{
    Caption = 'AHS Bảng xác nhận công nợ - R52071';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = 'src/layout/R52071.AHSDebitConfirmation_2.rdl';
    DataAccessIntent = ReadOnly;

    dataset
    {
        dataitem(AHSSG; "AHS Statistic Group")
        {
            // DataItemTableView = sorting("Statistic Group");

            RequestFilterFields = "Statistic Group";
            column(Statistics_group; "Statistic group") { }
            column(Position; "Position") { }
            column(Signers; "Signer") { }
            column(DesciptionSG; "Description") { }
            column(AddressSG; "Address") { }
            column(PhoneSG; "Phone") { }
            column(FaxSG; "Fax") { }
            column(UesrResponsibleSG; "Responsible") { }
        }
        dataitem("Cust. Ledger Entry"; "Cust. Ledger Entry")
        {
            DataItemTableView = sorting("Customer No.");
            RequestFilterFields = "Entry No.", "Customer No.";
            CalcFields = "Remaining Amount";
            column(No_; "Entry No.") { }
            column(Customer_No_; "Customer No.") { }
            column(Customer_Name; GetCustomerName("Customer No.")) { }
            column(Address; GetAddress("Customer No.")) { }
            column(Address_2; GetAddress2("Customer No.")) { }
            column(Address_3; GetAddress3("Customer No.")) { }
            column(Posting_Date; "Posting Date") { }
            column(Document_Date; "Document Date") { }
            column(End_of_Date; DatGEndOfDate) { }
            // column(External_Document_No_; "External Document No.") { }
            column(External_Document_No_; GetEInvoiceFromExternal("External Document No.")) { }
            column(Document_No_; "Document No.") { }
            column(Due_Date; "Due Date") { }
            column(Remaining_Amount; "Remaining Amount") { }
            column(Remaining_Amount_LCY; "Remaining Amt. (LCY)") { }
            column(Remaining_Amount2; DecGRemainingAmount) { }
            column(FormatReport; RecLGeneralLedgerSetup."AHS Format Report") { }
            column(Remaining_Amount_Over60D; DecGReamningAmountOver60D) { }
            column(Remaining_Amount_Between30DAnd60D; DecGReamningAmountBetween30DAnd60D) { }
            column(Remaining_Amount_Under30D; DecGReamningAmountUnder30D) { }
            // column(Total_Remaining_Amount_In_Words; CodGBLTAmountInWords.AmountInWordsCurrencyVN(DecGTotalReamningAmount, '', false)){}
            column(Total_Remaining_Amount_In_Words; gCU_NWVAIW.Amount2VNWordWithCurrencyRTC(DecGTotalReamningAmount, "Currency Code")) { }
            column(Currency; "Currency Code") { }
            // column(Currency; RecLGeneralLedgerSetup."LCY Code") { }
            trigger OnPreDataItem()
            begin
                // SetRange("Posting Date", 0D, DatGEndOfDate);
                SetFilter("Date Filter", '..%1', DatGEndOfDate);
                // SetFilter("Remaining Amount", '<>%1', 0);
            end;

            trigger OnAfterGetRecord()
            var
                RecLCustomer: Record Customer;
            begin

                // if RecLCustomer.Get("Customer No.") then
                //     if RecLCustomer."Statistics group" <> AHSSG."Statistic group" then
                //         CurrReport.Skip();

                CodGCurrencyCode := "Currency Code";

                if CodGLastCustomerNo <> "Customer No." then begin
                    DecGTotalReamningAmount := 0;
                    CodGLastCustomerNo := "Customer No.";
                end;

                DecGTotalReamningAmount += "Remaining Amount";

                Clear(DecGReamningAmountOver60D);
                Clear(DecGReamningAmountBetween30DAnd60D);
                Clear(DecGReamningAmountUnder30D);
                Clear(DecGRemainingAmount);

                DatGDueDate := "Due Date";
                IntGOverdueDays := DatGEndOfDate - DatGDueDate; // Tính số ngày quá hạn

                if IntGOverdueDays > 60 then
                    DecGReamningAmountOver60D := "Remaining Amount"
                else if IntGOverdueDays > 30 then
                    DecGReamningAmountBetween30DAnd60D := "Remaining Amount"
                else if IntGOverdueDays >= 0 then
                    DecGReamningAmountUnder30D := "Remaining Amount";

                if IntGOverdueDays < 0 then
                    DecGRemainingAmount := 0
                else
                    DecGRemainingAmount := "Remaining Amount";
            end;
        }
        dataitem(companyInformation; "Company Information")
        {
            CalcFields = Picture;
            DataItemTableView = sorting("Primary Key");

            column(ReportLanguege; RecLGeneralLedgerSetup."AHS Report Language")
            {

            }
            column(Com_Name; Name)
            {

            }
            column(Com_Name2; "Name 2")
            {

            }
            column(comAddress; Address)
            {

            }
            column(comAddress_2; "Address 2")
            {

            }
            column(Phone_No_; "Phone No.")
            {

            }
            column(Phone_No_2; "Phone No. 2")
            {

            }
            column(Fax_No_; "Fax No.")
            {

            }
            column(Picture; "AHS Picutre Group Header")
            {

            }
        }
    }
    requestpage
    {
        SaveValues = true;
        layout
        {
            area(content)
            {
                group(General)
                {
                    field(End_of_Date; DatGEndOfDate)
                    {
                        ApplicationArea = All;
                        Caption = 'End of Date';
                        ToolTip = 'Select the date to be used for the report.';
                        trigger OnValidate()
                        begin
                            // Tự động set Date Filter khi End of Date thay đổi
                            SetDateFilter();
                        end;
                    }
                }
            }
        }
    }

    trigger OnPreReport()
    begin
        if (DatGEndOfDate = 0D) then
            Error('Please Enter End of Date');

        // Tự động set Date Filter trước khi chạy report
        SetDateFilter();
    end;

    local procedure SetDateFilter()
    begin
        // Tự động set Date Filter cho Customer Ledger Entry
        "Cust. Ledger Entry".SetFilter("Date Filter", '..%1', DatGEndOfDate);
    end;

    local procedure GetAddress(Code: Code[20]): Text
    var
        RecLCustomer: Record "Customer";
    begin
        if RecLCustomer.Get(Code) then
            exit(RecLCustomer.Address)
        else
            exit('');
    end;

    local procedure GetAddress2(Code: Code[20]): Text
    var
        RecLCustomer: Record "Customer";
    begin
        if RecLCustomer.Get(Code) then
            exit(RecLCustomer."Address 2")
        else
            exit('');
    end;

    local procedure GetAddress3(Code: Code[20]): Text
    var
        RecLCustomer: Record "Customer";
    begin
        if RecLCustomer.Get(Code) then
            exit(RecLCustomer."NWV Vietnamese Address")
        else
            exit('');
    end;

    local procedure GetCustomerName(Code: Code[20]): Text
    var
        RecLCustomer: Record "Customer";
    begin
        if RecLCustomer.Get(Code) then
            exit(RecLCustomer.Name)
        else
            exit('');
    end;

    trigger OnInitReport()
    begin
        RecLGeneralLedgerSetup.Get;
        // Set default End of Date nếu chưa có giá trị
        if DatGEndOfDate = 0D then
            DatGEndOfDate := WorkDate();
    end;

    local procedure GetEInvoiceFromExternal(ipText_External: Text) opRt: Text
    var
        lInt_Pos: Integer;
    begin
        opRt := ipText_External;
        if ipText_External.Contains('|') then begin
            lInt_Pos := ipText_External.IndexOf('|', 1);
            opRt := ipText_External.Substring(lInt_Pos + 1, StrLen(ipText_External) - lInt_Pos);
        end;
    end;

    var
        DatGEndOfDate: Date;
        DatGDueDate: Date;
        DecGReamningAmountOver60D: Decimal;
        DecGReamningAmountBetween30DAnd60D: Decimal;
        DecGReamningAmountUnder30D: Decimal;
        DecGTotalReamningAmount: Decimal;
        IntGOverdueDays: Integer;
        gCU_NWVAIW: Codeunit "NWV Amount In Words";
        CodGCurrencyCode: Code[10];
        DecGRemainingAmount: Decimal;
        RecLGeneralLedgerSetup: Record "General Ledger Setup";
        CodGLastCustomerNo: Code[20];
}