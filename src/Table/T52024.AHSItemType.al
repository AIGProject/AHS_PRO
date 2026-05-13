table 52024 "AHS Item Type"
{
    Caption = 'AHS Item Type';
    DataClassification = CustomerContent;
    LookupPageId = "AHS Item Type";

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
