table 52019 "AHS Prod Planning Formula"
{
    DataClassification = ToBeClassified;
    Caption = 'AHS Production Planning Formula';

    fields
    {
        field(5; "Entry No"; Integer) { AutoIncrement = true; }
        field(10; "Starting Date"; Date) { }
        field(15; "Item No"; Code[20]) { TableRelation = Item; }
        field(20; "Description"; Text[150])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Item.Description where("No." = field("Item No")));
        }
        field(25; "Operator"; Enum "AHS Operator") { }
        field(30; "Applied Value"; Decimal) { DecimalPlaces = 0 : 5; }
        field(35; "Applied Value %"; Decimal)
        {
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            MaxValue = 100;
        }
    }

    keys
    {
        key(PK; "Entry No")
        {
            Clustered = true;
        }
    }
}