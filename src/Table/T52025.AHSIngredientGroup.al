table 52025 "AHS Ingredient Group"
{
    Caption = 'AHS Ingredient Group';
    DataClassification = CustomerContent;
    LookupPageId = "AHS Ingredient Group";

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
