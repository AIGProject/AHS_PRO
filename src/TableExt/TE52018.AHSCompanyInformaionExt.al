tableextension 52018 "AHS Company Information Ext" extends "Company Information"
{
    fields
    {
        field(52005; "AHS Picutre Group Header"; BLOB)
        {
            Caption = 'AHS Picutre Group Header';
            SubType = Bitmap;
        }
        field(52010; "AHS Picutre Group Footer"; BLOB)
        {
            Caption = 'AHS Picutre Group Footer';
            SubType = Bitmap;
        }
        field(52015; "AHS Picutre Header"; BLOB)
        {
            Caption = 'AHS Picutre Header';
            SubType = Bitmap;
        }
        field(52020; "AHS Picutre Footer"; BLOB)
        {
            Caption = 'AHS Picutre Footer';
            SubType = Bitmap;
        }
        // field(52025; "AHS Old Address"; Text[250])
        // {
        //     Caption = 'AHS Old Address';
        // }
        // field(52030; "AHS Old English Address"; Text[250])
        // {
        //     Caption = 'AHS Old English Address';
        // }
    }
}