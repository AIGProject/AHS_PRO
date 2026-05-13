table 52063 "AHS Vendor Class"
{
    Caption = 'AHS Vendor Class';
    DataClassification = CustomerContent;
    LookupPageID = "AHS Vendor Class";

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
