tableextension 52022 "AHS Item Ext" extends "Item"
{
    fields
    {
        field(52005; "AHS Brand Code"; Code[20])
        {
            Caption = 'AHS Brand Code';
            TableRelation = "AHS Brand";
        }
        field(52010; "AHS Item Group Code"; Code[20])
        {
            Caption = 'AHS Item Group Code';
            TableRelation = "AHS Item Group";
        }
        field(52015; "AHS Material Type Code"; Code[20])
        {
            Caption = 'AHS Material Type Code';
            TableRelation = "AHS Material Type";
        }
        field(52020; "AHS Item Type Code"; Code[20])
        {
            Caption = 'AHS Item Type Code';
            TableRelation = "AHS Item Type";
        }
        field(52025; "AHS Ingredient Group Code"; Code[20])
        {
            Caption = 'AHS Ingredient Group Code';
            TableRelation = "AHS Ingredient Group";
        }
        field(52030; "AHS Item Category Code"; Code[20])
        {
            Caption = 'AHS Item Category Code';
            TableRelation = "AHS Item Category";
        }
        field(52035; "AHS Item Sub Group Code"; Code[20])
        {
            Caption = 'AHS Item Sub Group Code';
            TableRelation = "AHS Item Sub Group".Code where("Item Group Code" = field("AHS Item Group Code"));
        }
        field(52040; "AHS Flavour Code"; Code[20])
        {
            Caption = 'AHS Flavour Code';
            TableRelation = "AHS Flavour";
        }
        field(52045; "AHS Max Stock Quantity"; Decimal)
        {
            Caption = 'AHS Max Stock Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(52050; "AHS Item Ref"; Text[20])
        {
            Caption = 'AHS Item Ref';
        }
        field(52055; "AHS SID No"; Text[50])
        {
            Caption = 'AHS SID No';
        }
        field(52060; "AHS FDA"; Text[50])
        {
            Caption = 'AHS FDA';
        }
        field(52065; "AHS FCE"; Text[50])
        {
            Caption = 'AHS FCE';
        }
    }
}