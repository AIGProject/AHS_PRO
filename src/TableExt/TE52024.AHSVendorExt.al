tableextension 52024 "AHS Vendor Ext" extends "Vendor"
{
    fields
    {
        field(52005; "AHS Vendor Group Code"; Code[20]) { Caption = 'AHS Vendor Group Code'; TableRelation = "AHS Vendor Group".Code; }
        field(52010; "AHS Sector"; Text[150]) { Caption = 'AHS Sector'; }
        field(52015; "AHS Sub Sector"; Text[150]) { Caption = 'AHS Sub Sector'; }
        field(52020; "AHS Vendor Sub Group"; Code[20]) { Caption = 'AHS Vendor Sub Group'; TableRelation = "AHS Vendor Sub Group".Code; }
        field(52025; "AHS Purchaser Name"; Text[50])
        {
            Caption = 'AHS Purchaser Name';
            FieldClass = FlowField;
            CalcFormula = lookup("Salesperson/Purchaser".Name where(Code = field("Purchaser Code")));
        }
        field(52030; "AHS Supplier Mgt. Code"; Code[20]) { Caption = 'AHS Supplier Mgt. Code'; TableRelation = "Salesperson/Purchaser"; }
        field(52035; "AHS Supplier Mgt. Name"; Text[50])
        {
            Caption = 'AHS Supplier Mgt. Name';
            FieldClass = FlowField;
            CalcFormula = lookup("Salesperson/Purchaser".Name where(Code = field("AHS Supplier Mgt. Code")));
        }
        field(52040; "AHS Accounting Code"; Code[20]) { Caption = 'AHS Accounting Code'; TableRelation = "Salesperson/Purchaser"; }
        field(52045; "AHS Accounting Name"; Text[50])
        {
            Caption = 'AHS Accounting Name';
            FieldClass = FlowField;
            CalcFormula = lookup("Salesperson/Purchaser".Name where(Code = field("AHS Accounting Code")));
        }
        field(52050; "AHS Bank Account Code"; Code[20])
        {
            Caption = 'AHS Bank Account Code';
            FieldClass = FlowField;
            CalcFormula = lookup("Vendor Bank Account".Code where("Vendor No." = field("No."), Code = field("Preferred Bank Account Code")));
        }
        field(52055; "AHS Bank Account Name"; Text[100])
        {
            Caption = 'AHS Bank Account Name';
            FieldClass = FlowField;
            CalcFormula = lookup("Vendor Bank Account".Name where("Vendor No." = field("No."), Code = field("Preferred Bank Account Code")));
        }
        field(52060; "AHS Bank Account Name (VN)"; Text[150])
        {
            Caption = 'AHS Bank Account Name (VN)';
            FieldClass = FlowField;
            CalcFormula = lookup("Vendor Bank Account"."NWV Vietnamese Name" where("Vendor No." = field("No."), Code = field("Preferred Bank Account Code")));
        }
        field(52065; "AHS Bank Account City"; Text[30])
        {
            Caption = 'AHS Bank Account City';
            FieldClass = FlowField;
            CalcFormula = lookup("Vendor Bank Account".City where("Vendor No." = field("No."), Code = field("Preferred Bank Account Code")));
        }
        field(52070; "AHS Bank Branch No."; Text[20])
        {
            Caption = 'AHS Bank Branch No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Vendor Bank Account"."Bank Branch No." where("Vendor No." = field("No."), Code = field("Preferred Bank Account Code")));
        }
        field(52075; "AHS Bank Account No."; Text[30])
        {
            Caption = 'AHS Bank Account No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Vendor Bank Account"."Bank Account No." where("Vendor No." = field("No."), Code = field("Preferred Bank Account Code")));
        }
        field(52080; "AHS Vendor Category Code"; Code[20])
        {
            Caption = 'AHS Vendor Category Code';
            TableRelation = "AHS Vendor Category".Code where("Code" = field("AHS Vendor Category Code"));
        }
        field(52085; "AHS Vendor Class Code"; Code[20])
        {
            Caption = 'AHS Vendor Class Code';
            TableRelation = "AHS Vendor Class".Code where("Code" = field("AHS Vendor Class Code"));
        }
    }
}