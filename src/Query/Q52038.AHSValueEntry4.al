query 52038 "AHS Value Entry 4"
{
    QueryType = Normal;
    DataAccessIntent = ReadOnly;

    elements
    {
        dataitem(VLE; "Value Entry")
        {
            //Filter
            filter(Posting_Date_Filter; "Posting Date") { }
            filter(Item_Ledger_Entry_Type_Filter; "Item Ledger Entry Type") { }
            filter(Document_Type_Filter; "Document Type") { }
            filter(Document_No_Filter; "Document No.") { }
            filter(Document_Line_No_Filter; "Document Line No.") { }
            filter(Item_No_Filter; "Item No.") { }
            filter(Source_No_Filter; "Source No.") { }
            filter(Sales_Person_Filter; "Salespers./Purch. Code") { }

            //Field
            column(Item_Ledger_Entry_No; "Item Ledger Entry No.") { }

            //Calculate
            // column(InvQtySum; "Invoiced Quantity")
            // {
            //     Method = Sum;
            // }
            // column(SalesAmtSum; "Sales Amount (Actual)")
            // {
            //     Method = Sum;
            // }
            column(CostAmtActSum; "Cost Amount (Actual)")
            {
                Method = Sum;
            }
        }
    }
}