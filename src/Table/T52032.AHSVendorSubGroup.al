table 52032 "AHS Vendor Sub Group"
{
    Caption = 'AHS Vendor Sub Group';
    DataClassification = CustomerContent;
    LookupPageId = "AHS Vendor Sub Group";

    fields
    {
        field(5; "Code"; Code[20]) { Caption = 'Code'; }
        field(10; "Description"; Text[150]) { Caption = 'Description'; }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}
