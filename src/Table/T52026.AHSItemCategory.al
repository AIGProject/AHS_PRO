table 52026 "AHS Item Category"
{
    Caption = 'AHS Item Category';
    DataClassification = CustomerContent;
    LookupPageId = "AHS Item Category";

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
