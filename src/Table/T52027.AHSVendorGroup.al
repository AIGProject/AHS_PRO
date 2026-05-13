table 52027 "AHS Vendor Group"
{
    Caption = 'AHS Vendor Group';
    DataClassification = CustomerContent;
    LookupPageId = "AHS Vendor Group";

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
