table 52023 "AHS Material Type"
{
    Caption = 'AHS Material Type';
    DataClassification = CustomerContent;
    LookupPageId = "AHS Material Type";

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
