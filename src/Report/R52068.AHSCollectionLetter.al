report 52068 "AHS Collection Letter"
{
    Caption = 'AHS Thư nhắc nợ - R52068';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultRenderingLayout = CollectionLetter1;
    DataAccessIntent = ReadOnly;

    dataset
    {
        dataitem("Issued Reminder Header"; "Issued Reminder Header")
        {
            RequestFilterFields = "No.";
            column(No_; "No.") { }
            column(Customer_No_; "Customer No.") { }
            column(Customer_Name; "Name") { }
            column(Address; Address) { }
            column(Address_2; "Address 2") { }
            column(Address_3; GetAddress3("Customer No.")) { }
            column(Posting_Date; "Posting Date") { }
            column(First_submission_date; "AHS First submission date") { }
            column(Second_submission_date; "AHS Second submission date") { }
            column(Third_submission_date; "AHS Third submission date") { }
            column(Statistics_group; GRecStatisticsGroup."Statistic group") { }
            column(Position; GRecStatisticsGroup."Position") { }
            column(Signers; GRecStatisticsGroup."Signer") { }
            column(DesciptionSG; GRecStatisticsGroup."Description") { }
            column(AddressSG; GRecStatisticsGroup."Address") { }
            column(PhoneSG; GRecStatisticsGroup."Phone") { }
            column(FaxSG; GRecStatisticsGroup."Fax") { }
            column(UserResponsibleSG; GRecStatisticsGroup."Responsible") { }
            column(Currency; RecLGeneralLedgerSetup."LCY Code") { }
            dataitem("Issued Reminder Line"; "Issued Reminder Line")
            {
                DataItemLinkReference = "Issued Reminder Header";
                DataItemLink = "Reminder No." = field("No.");
                // RequestFilterFields = Open, "Posting Date";
                // CalcFields = "Remaining Amount";
                column(Document_No_; "Document No.") { }
                column(Document_Date; "Document Date") { }
                column(Due_Date; "Due Date") { }
                column(Remaining_Amount; "Remaining Amount") { }
                column(Remaining_Amount2; DecGRemainingAmount) { }
                column(FormatReport; RecLGeneralLedgerSetup."AHS Format Report") { }
                column(Remaining_Amount_Over60D; DecGReamningAmountOver60D) { }
                column(Remaining_Amount_Between30DAnd60D; DecGReamningAmountBetween30DAnd60D) { }
                column(Remaining_Amount_Under30D; DecGReamningAmountUnder30D) { }
                column(Interest_Rate; DecGInterestRate) { }
                dataitem("Cust. Ledger Entry"; "Cust. Ledger Entry")
                {
                    DataItemLinkReference = "Issued Reminder Line";
                    DataItemLink = "Document No." = field("Document No.");
                    column(External_Document_No_; "External Document No.") { }
                    column(eInvoice_No_; "NWV EI Invoice No.") { }
                    trigger OnAfterGetRecord()
                    begin
                        if "Cust. Ledger Entry"."Customer No." <> "Issued Reminder Header"."Customer No." then CurrReport.Skip();
                    end;

                }
                // Issued Reminder Line
                trigger OnPreDataItem()
                begin
                    SetRange(Type, Type::"Customer Ledger Entry");
                end;

                trigger OnAfterGetRecord()
                var
                begin
                    Clear(DecGReamningAmountOver60D);
                    Clear(DecGReamningAmountBetween30DAnd60D);
                    Clear(DecGReamningAmountUnder30D);
                    Clear(DecGRemainingAmount);

                    DatGDueDate := "Due Date";

                    IntGOverdueDays := "Issued Reminder Header"."Posting Date" - DatGDueDate; // Tính số ngày quá hạn                 

                    if IntGOverdueDays > 60 then
                        DecGReamningAmountOver60D := "Remaining Amount"
                    else if IntGOverdueDays > 30 then
                        DecGReamningAmountBetween30DAnd60D := "Remaining Amount"
                    else if IntGOverdueDays >= 0 then
                        DecGReamningAmountUnder30D := "Remaining Amount";

                    if IntGOverdueDays < 0 then begin
                        DecGRemainingAmount := 0;
                        DecGInterestRate := 0; // Tính lãi suất
                    end else begin
                        DecGRemainingAmount := "Remaining Amount";
                        DecGTotalReamningAmount += "Remaining Amount";
                        DecGInterestRate := "Issued Reminder Header"."AHS Interest Rate" * IntGOverdueDays * DecGRemainingAmount / 36500;
                        DecGTotalReamningAmount2 += DecGRemainingAmount + DecGInterestRate;
                    end;
                end;
            }

            trigger OnAfterGetRecord()
            var
                RecLCustomer: Record Customer;
            begin
                RecLCustomer.Get("Customer No.");
                GRecStatisticsGroup.Get(RecLCustomer."Statistics Group");
            end;

        }
        dataitem(companyInformation; "Company Information")
        {
            CalcFields = Picture;
            DataItemTableView = sorting("Primary Key");

            column(ReportLanguege; RecLGeneralLedgerSetup."AHS Report Language") { }
            column(Com_Name; Name) { }
            column(Com_Name2; "Name 2") { }
            column(comAddress; Address) { }
            column(comAddress_2; "Address 2") { }
            column(Phone_No_; "Phone No.") { }
            column(Phone_No_2; "Phone No. 2") { }
            column(Fax_No_; "Fax No.") { }
            column(Picture; "AHS Picutre Group Header") { }
            // column(Total_Remaining_Amount_In_Words; gCU_NWVAIW.AmountInWordsCurrencyVN(Round(DecGTotalReamningAmount), '', false)) { }
            // column(Total_Remaining_Amount_In_Words2; gCU_NWVAIW.AmountInWordsCurrencyVN(Round(DecGTotalReamningAmount2), '', false)) { }
            column(Total_Remaining_Amount_In_Words; gCU_NWVAIW.Amount2VNWordWithCurrencyRTC(Round(DecGTotalReamningAmount), '')) { }
            column(Total_Remaining_Amount_In_Words2; gCU_NWVAIW.Amount2VNWordWithCurrencyRTC(Round(DecGTotalReamningAmount2), '')) { }
        }
    }
    requestpage
    {
        SaveValues = true;
    }

    rendering
    {
        layout(CollectionLetter1)
        {
            Type = RDLC;
            LayoutFile = 'src/layout/R52068.AHSCollectionLetter.rdl';
            Caption = 'Thư nhắc nợ lần 1';
        }
        layout(CollectionLetter2)
        {
            Type = RDLC;
            LayoutFile = 'src/layout/R52068.AHSCollectionLetter_2.rdl';
            Caption = 'Thư nhắc nợ lần 2';
        }
        layout(CollectionLetter3)
        {
            Type = RDLC;
            LayoutFile = 'src/layout/R52068.AHSCollectionLetter_3.rdl';
            Caption = 'Thư nhắc nợ lần 3';
        }
    }

    trigger OnInitReport()
    begin
        RecLGeneralLedgerSetup.Get;
    end;

    var
        RecGIssuedReminderHeader: Record "Issued Reminder Header";
        DatGDueDate: Date;
        DecGReamningAmountOver60D: Decimal;
        DecGReamningAmountBetween30DAnd60D: Decimal;
        DecGReamningAmountUnder30D: Decimal;
        DecGTotalReamningAmount: Decimal;
        DecGTotalReamningAmount2: Decimal;
        IntGOverdueDays: Integer;
        // gCU_NWVAIW: Codeunit "BLT AmountInWords";
        gCU_NWVAIW: Codeunit "NWV Amount In Words";
        DecGRemainingAmount: Decimal;
        RecLGeneralLedgerSetup: Record "General Ledger Setup";
        GRecStatisticsGroup: Record "AHS Statistic group";
        DecGInterestRate: Decimal;

    local procedure GetAddress3(Code: Code[20]): Text
    var
        RecLCustomer: Record "Customer";
    begin
        if RecLCustomer.Get(Code) then
            exit(RecLCustomer."NWV Vietnamese Address")
        else
            exit('');
    end;
}