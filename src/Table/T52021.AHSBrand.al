table 52021 "AHS Brand"
{
    Caption = 'AHS Brand';
    DataClassification = CustomerContent;
    LookupPageId = "AHS Brand";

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
