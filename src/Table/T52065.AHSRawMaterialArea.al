table 52065 "AHS Raw Material Area"
{
    Caption = 'AHS Raw Material Area';
    DataClassification = CustomerContent;
    LookupPageID = "AHS Raw Material Area List";

    fields
    {
        field(5; "Code"; Code[20]) { Caption = 'Code'; }
        field(10; "Description"; Text[250]) { Caption = 'Description'; }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}
