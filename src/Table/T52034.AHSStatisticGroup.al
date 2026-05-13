table 52034 "AHS Statistic Group"
{
    Caption = 'AHS Statistic Group';
    DataClassification = CustomerContent;
    // LookupPageId = "AHS Statistic Group";

    fields
    {
        field(5; "Statistic Group"; Integer) { Caption = 'Statistic Group'; }
        field(10; "Description"; Text[100]) { Caption = 'Description'; }
        field(15; "Signer"; Text[100]) { Caption = 'Signer'; }
        field(20; "Position"; Text[100]) { Caption = 'Position'; }
        field(25; "Address"; Text[250]) { Caption = 'Address'; }
        field(30; "Phone"; Text[30]) { Caption = 'Phone'; }
        field(35; "Fax"; Text[30]) { Caption = 'Fax'; }
        field(40; "Responsible"; Text[100]) { Caption = 'Responsible'; }
    }

    keys
    {
        key(PK; "Statistic Group")
        {
            Clustered = true;
        }
    }
}
