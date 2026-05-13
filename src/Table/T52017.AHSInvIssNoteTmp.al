table 52017 "AHS Inv Iss Note Tmp"
{
    DataClassification = ToBeClassified;
    Caption = 'AHS Inv. Iss. Note Tmp';
    TableType = Temporary;

    fields
    {
        field(5; PO_No; Text[100])
        {
            Caption = 'PO No.';
            DataClassification = ToBeClassified;
        }
        field(10; Item_No; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
        }
        field(20; Lot_No; Code[250])
        {
            Caption = 'Lot No.';
            DataClassification = ToBeClassified;
        }
        field(30; Item_Name; Text[150])
        {
            Caption = 'Item Name';
            DataClassification = ToBeClassified;
        }
        field(40; UOM; Code[10])
        {
            Caption = 'UOM';
            DataClassification = ToBeClassified;
        }
        field(50; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
        }
        field(55; "Quantity CTN"; Decimal)
        {
            Caption = 'Quantity CTN';
            DataClassification = ToBeClassified;
        }
        field(60; Cust_Name; Text[100])
        {
            Caption = 'Cust Name';
            DataClassification = ToBeClassified;
        }
        field(70; Driver; Text[250])
        {
            Caption = 'Driver';
            DataClassification = ToBeClassified;
        }
        field(80; Plate_No; Text[100])
        {
            Caption = 'Plate No';
            DataClassification = ToBeClassified;
        }
        field(90; Ship_To_Address; Text[150])
        {
            Caption = 'Ship To Address';
            DataClassification = ToBeClassified;
        }
        field(100; Contact; Text[100])
        {
            Caption = 'Contact';
            DataClassification = ToBeClassified;
        }
        field(110; Container_No; Text[250])
        {
            Caption = 'Container No';
            DataClassification = ToBeClassified;
        }
        field(120; Ship_To_Phone; Text[30])
        {
            Caption = 'Ship To Phone';
            DataClassification = ToBeClassified;
        }
        field(130; SO_Number; Text[250])
        {
            Caption = 'SO Number';
            DataClassification = ToBeClassified;
        }
        field(140; PO_IDP; Text[250])
        {
            Caption = 'PO IDP';
            DataClassification = ToBeClassified;
        }
        field(150; PO_Number; Text[250])
        {
            Caption = 'PO Number';
            DataClassification = ToBeClassified;
        }
        field(160; Notes; Text[250])
        {
            Caption = 'Notes';
            DataClassification = ToBeClassified;
        }
        field(170; Seal_No; Text[100])
        {
            Caption = 'Seal No.';
            DataClassification = ToBeClassified;
        }
        field(175; Inv_No; Text[250])
        {
            Caption = 'Inv No.';
            DataClassification = ToBeClassified;
        }
        field(180; "Manufacturing Date"; Date)
        {
            Caption = 'Manufacturing Date';
            DataClassification = ToBeClassified;
        }
        field(185; "Location Code"; Text[50]) { Caption = 'Location Code'; }
        field(190; "Location Name"; Text[150]) { Caption = 'Location Name'; }
    }

    keys
    {
        key(PK; PO_No, Item_No, Lot_No)
        {
            Clustered = true;
        }
    }
}