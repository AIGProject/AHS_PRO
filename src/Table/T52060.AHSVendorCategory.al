table 52060 "AHS Vendor Category"
{
    Caption = 'AHS Vendor Category';
    DataClassification = CustomerContent;
    LookupPageID = "AHS Vendor Category";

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
