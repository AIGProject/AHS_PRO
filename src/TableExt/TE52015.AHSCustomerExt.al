tableextension 52015 "AHS Customer Ext" extends "Customer"
{
    fields
    {
        field(52005; "AHS Channel"; Text[150]) { Caption = 'AHS Channel'; }
        field(52010; "AHS Sub Channel"; Text[150]) { Caption = 'AHS Sub Channel'; }
        field(52015; "AHS Sector"; Text[150]) { Caption = 'AHS Sector'; }
        field(52020; "AHS Sub Sector"; Text[150]) { Caption = 'AHS Sub Sector'; }
        field(52025; "AHS IG/OG"; Text[150]) { Caption = 'AHS IG/OG'; }
        field(52030; "AHS Approximate Quantity"; Text[50]) { Caption = 'AHS Approximate Quantity'; }
        field(52035; "AHS SA Group"; Code[20]) { Caption = 'AHS SA Group'; TableRelation = Customer; }
        field(52040; "AHS Group Credit Limit"; Code[20]) { Caption = 'AHS Group Credit Limit'; TableRelation = Customer; }
        field(52045; "AHS Customer Group"; Code[20]) { Caption = 'AHS Customer Group'; TableRelation = "AHS Customer Group"; }
        field(52050; "AHS Customer Group Description"; Text[150])
        {
            Caption = 'AHS Customer Group Description';
            FieldClass = FlowField;
            CalcFormula = lookup("AHS Customer Group".Description where(Code = field("AHS Customer Group")));
        }
        field(52055; "AHS Sta. Group Desc"; Text[100])
        {
            Caption = 'AHS Statistic Group Description';
            FieldClass = FlowField;
            CalcFormula = lookup("AHS Statistic Group".Description where("Statistic Group" = field("Statistics Group")));
        }
        field(52060; "AHS Sales Pool"; Code[20]) { Caption = 'AHS Sales Pool'; TableRelation = "AHS Sales Pool"; }
        field(52065; "AHS Customer Notes"; Text[1000]) { Caption = 'AHS Customer Notes'; }
        field(52070; "AHS Invoice Notes"; Text[1000]) { Caption = 'AHS Invoice Notes'; }
        field(52075; "AHS Delivery Notes"; Text[1000]) { Caption = 'AHS Delivery Notes'; }
        field(52080; "AHS Salesperson Name"; Text[50])
        {
            Caption = 'AHS Salesperson Name';
            FieldClass = FlowField;
            CalcFormula = lookup("Salesperson/Purchaser".Name where("Code" = field("Salesperson Code")));
        }
        field(52085; "AHS Payment Info"; Code[20]) { Caption = 'AHS Payment Info'; TableRelation = "Bank Account"; }
        field(52090; "AHS Exit Point"; Code[10]) { Caption = 'AHS Exit Point'; TableRelation = "Entry/Exit Point"; }
        // field(52095; "AHS Port Of Loading"; Code[20]) { Caption = 'AHS Port Of Loading'; TableRelation = "NWV AHS Port Of Loading"; }
        field(52095; "AHS Port Of Loading"; Code[20]) { Caption = 'AHS Port Of Loading'; }
        field(52100; "AHS Port Of Discharge"; Text[250]) { Caption = 'AHS Port Of Discharge'; }
        field(52105; "AHS Internal Notes"; Text[1000]) { Caption = 'AHS Internal Notes'; }
        field(52110; "AHS International Sales"; Boolean) { Caption = 'AHS International Sales'; }
        field(52115; "AHS Note For Expiration"; Text[250]) { Caption = 'AHS Note For Expiration'; }

        modify("Statistics Group")
        {
            TableRelation = "AHS Statistic Group";
        }
    }
}