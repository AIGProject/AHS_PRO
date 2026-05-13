table 52033 "AHS Customer Group"
{
    Caption = 'AHS Customer Group';
    DataClassification = CustomerContent;
    LookupPageId = "AHS Customer Group";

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
