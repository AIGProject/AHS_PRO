table 52036 "AHS Item Sub Group"
{
    Caption = 'AHS Item Sub Group';
    DataClassification = CustomerContent;
    LookupPageId = "AHS Item Sub Group";

    fields
    {
        field(5; "Item Group Code"; Code[20]) { Caption = 'Item Group Code'; TableRelation = "AHS Item Group"; }
        field(10; "Code"; Code[20]) { Caption = 'Code'; }
        field(15; "Description"; Text[150]) { Caption = 'Description'; }
    }

    keys
    {
        key(PK; "Item Group Code", "Code")
        {
            Clustered = true;
        }
    }
}
