table 52039 "AHS Flavour"
{
    Caption = 'AHS Flavour';
    DataClassification = CustomerContent;
    LookupPageId = "AHS Flavours";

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
