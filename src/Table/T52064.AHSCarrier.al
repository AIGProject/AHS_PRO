table 52064 "AHS Carrier"
{
    Caption = 'AHS Carrier';
    DataClassification = CustomerContent;
    LookupPageID = "AHS Carriers";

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
