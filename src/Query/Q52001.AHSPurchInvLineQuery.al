query 52001 "AHS Purch. Inv. Line Query"
{
    QueryType = Normal;
    DataAccessIntent = ReadOnly;

    elements
    {
        dataitem(PIH; "Purch. Inv. Header")
        {
            filter(PostingDate_Filter; "Posting Date") { }
            filter(BuyFromVendor_Filter; "Buy-from Vendor No.") { }

            dataitem(PIL; "Purch. Inv. Line")
            {
                DataItemLink = "Document No." = PIH."No.";
                SqlJoinType = InnerJoin;

                filter(ItemNo_Filter; "No.") { }
                filter(UOM_Filter; "Unit of Measure Code") { }

                column(ItemNo; "No.") { }
                column(ItemDesc; "Description") { }
                column(UOM; "Unit of Measure Code") { }

                column(Quantity; Quantity) { Method = Sum; }
            }
        }

    }
}