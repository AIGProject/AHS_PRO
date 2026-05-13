pageextension 52031 "AHS Item Card Ext" extends "Item Card"
{
    layout
    {
        addafter(Item)
        {
            group("Other Information")
            {
                field("AHS Brand Code"; Rec."AHS Brand Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AHS Brand Code field.', Comment = '%';
                }
                field("AHS Item Group Code"; Rec."AHS Item Group Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AHS Item Group Code field.', Comment = '%';

                    trigger OnValidate()
                    begin
                        if Rec."AHS Item Group Code" <> xRec."AHS Item Group Code" then
                            Clear(Rec."AHS Item Sub Group Code");
                    end;
                }
                field("AHS Item Sub Group Code"; Rec."AHS Item Sub Group Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AHS Item Sub Group Code field.', Comment = '%';
                }
                field("AHS Material Type Code"; Rec."AHS Material Type Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AHS Material Type Code field.', Comment = '%';
                }
                field("AHS Item Type Code"; Rec."AHS Item Type Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AHS Item Type Code field.', Comment = '%';
                }
                field("AHS Ingredient Group Code"; Rec."AHS Ingredient Group Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AHS Ingredient Group Code field.', Comment = '%';
                }
                field("AHS Item Category Code"; Rec."AHS Item Category Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AHS Item Category Code field.', Comment = '%';
                }
                field("AHS Flavour Code"; Rec."AHS Flavour Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AHS Flavour Code field.', Comment = '%';
                }
                field("AHS Item Ref"; Rec."AHS Item Ref")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AHS Item Ref field.', Comment = '%';
                }
                field("AHS SID No"; Rec."AHS SID No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AHS SID No field.', Comment = '%';
                }
                field("AHS FDA"; Rec."AHS FDA")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AHS FDA field.', Comment = '%';
                }
                field("AHS FCE"; Rec."AHS FCE")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AHS FCE field.', Comment = '%';
                }
            }
        }
        addafter("Safety Stock Quantity")
        {
            field("AHS Max Stock Quantity"; Rec."AHS Max Stock Quantity")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Max Stock Quantity field.', Comment = '%';
            }
        }
    }
}