pageextension 52032 "AHS Vendor Card Ext" extends "Vendor Card"
{
    layout
    {
        addlast(General)
        {
            field("AHS Vendor Group Code"; Rec."AHS Vendor Group Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Vendor Group Code field.', Comment = '%';
            }
            field("AHS Vendor Sub Group"; Rec."AHS Vendor Sub Group")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Vendor Sub Group field.', Comment = '%';
            }
            field("AHS Vendor Category Code"; Rec."AHS Vendor Category Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Vendor Category Code field.', Comment = '%';
            }
            field("AHS Vendor Class Code"; Rec."AHS Vendor Class Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Vendor Class Code field.', Comment = '%';
            }
        }
        addafter("Purchaser Code")
        {
            field("AHS Purchaser Name"; Rec."AHS Purchaser Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Purchaser Name field.', Comment = '%';
            }
            field("AHS Supplier Mgt. Code"; Rec."AHS Supplier Mgt. Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Supplier Mgt. Code field.', Comment = '%';
            }
            field("AHS Supplier Mgt. Name"; Rec."AHS Supplier Mgt. Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Supplier Mgt. Name field.', Comment = '%';
            }
            field("AHS Accounting Code"; Rec."AHS Accounting Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Accounting Code field.', Comment = '%';
            }
            field("AHS Accounting Name"; Rec."AHS Accounting Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Accounting Name field.', Comment = '%';
            }
        }
    }
}