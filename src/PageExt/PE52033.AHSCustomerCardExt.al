pageextension 52033 "AHS Customer Card Ext" extends "Customer Card"
{
    layout
    {
        addlast(General)
        {
            field("AHS International Sales"; Rec."AHS International Sales")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS International Sales field.', Comment = '%';
            }
            field("AHS Note For Expiration"; Rec."AHS Note For Expiration")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Note For Expiration field.', Comment = '%';
                MultiLine = true;
            }
        }
        addafter(Reserve)
        {
            field("AHS Approximate Quantity"; Rec."AHS Approximate Quantity")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Approximate Quantity field.', Comment = '%';
            }
            field("AHS Port Of Loading"; Rec."AHS Port Of Loading")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Port Of Loading field.', Comment = '%';
            }
            field("AHS Port Of Discharge"; Rec."AHS Port Of Discharge")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Port Of Discharge field.', Comment = '%';
            }
            field("AHS Exit Point"; Rec."AHS Exit Point")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Exit Point field.', Comment = '%';
            }
        }
        addafter("Credit Limit (LCY)")
        {
            field("AHS SA Group"; Rec."AHS SA Group")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS SA Group field.', Comment = '%';
                // TableRelation = Customer;
            }
            field("AHS Group Credit Limit"; Rec."AHS Group Credit Limit")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Group Credit Limit field.', Comment = '%';
                // TableRelation = Customer;
            }
            field("AHS Customer Group"; Rec."AHS Customer Group")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Customer Group field.', Comment = '%';
                // TableRelation = Customer;
            }
            field("AHS Customer Group Description"; Rec."AHS Customer Group Description")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Customer Group Description field.', Comment = '%';
            }
        }
        addafter("Salesperson Code")
        {
            field("AHS Salesperson Name"; Rec."AHS Salesperson Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Salesperson Name field.', Comment = '%';
                DrillDown = false;
            }
        }
        addlast(PricesandDiscounts)
        {
            field("AHS Sales Pool"; Rec."AHS Sales Pool")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Sales Pool field.', Comment = '%';
            }
            field("AHS Sta. Group Desc"; Rec."AHS Sta. Group Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Statistic Group Description field.', Comment = '%';
            }
        }
        addafter(General)
        {
            group(Note)
            {
                field("AHS Customer Notes"; Rec."AHS Customer Notes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AHS Customer Notes field.', Comment = '%';
                    MultiLine = true;
                }
                field("AHS Internal Notes"; Rec."AHS Internal Notes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AHS Internal Notes field.', Comment = '%';
                }
                field("AHS Delivery Notes"; Rec."AHS Delivery Notes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AHS Delivery Notes field.', Comment = '%';
                    MultiLine = true;
                }
                field("AHS Invoice Notes"; Rec."AHS Invoice Notes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AHS Invoice Notes field.', Comment = '%';
                    MultiLine = true;
                }
            }
        }
        addbefore("Payment Terms Code")
        {
            field("AHS Payment Info"; Rec."AHS Payment Info")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Payment Info field.', Comment = '%';
            }
        }
        modify("Statistics Group")
        {
            Visible = true;
        }
    }
}