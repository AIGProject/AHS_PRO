table 52035 "AHS Sales Pool"
{
    Caption = 'AHS Sales Pool';
    DataClassification = CustomerContent;
    LookupPageId = "AHS Sales Pool";

    fields
    {
        field(5; "Code"; Code[20]) { Caption = 'Code'; }
        field(10; "Description"; Text[250]) { Caption = 'Description'; }
        field(15; "Show on SA"; Boolean) { Caption = 'Show on SA'; }
        field(20; "Fixed Price"; Boolean) { Caption = 'Fixed Price'; }
        field(25; "Pool Tolerance Percent"; Integer) { Caption = 'Pool Tolerance Percent'; }
        field(30; "Direct Sales Order"; Boolean) { Caption = 'Direct Sales Order'; }
        field(35; "Principal Contract"; Boolean) { Caption = 'Principal Contract'; }
        field(40; "Show on SQ"; Boolean) { Caption = 'Show on SQ'; }
        field(45; "Fixed Quantity"; Boolean) { Caption = 'Fixed Quantity'; }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}
