table 52014 "AHS Production Planning"
{
    Caption = 'AHS Production Planning';
    DataClassification = CustomerContent;

    fields
    {
        field(5; "Item No"; Code[20]) { TableRelation = Item; }
        field(10; "Description"; Text[150])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Item.Description where("No." = field("Item No")));
        }
        field(15; "Year No"; Integer) { }
        field(20; "Jan"; Decimal) { }
        field(25; "Feb"; Decimal) { }
        field(30; "Mar"; Decimal) { }
        field(35; "Apr"; Decimal) { }
        field(40; "May"; Decimal) { }
        field(45; "Jun"; Decimal) { }
        field(50; "Jul"; Decimal) { }
        field(55; "Aug"; Decimal) { }
        field(60; "Sep"; Decimal) { }
        field(65; "Oct"; Decimal) { }
        field(70; "Nov"; Decimal) { }
        field(75; "Dec"; Decimal) { }
        field(80; "Total Year"; Decimal) { Editable = false; }
        field(85; "Total Last Year"; Decimal) { Editable = false; }
        field(90; "Growth %"; Decimal)
        {
            DecimalPlaces = 0 : 1;
            MinValue = 0;
            MaxValue = 100;
            Editable = false;
        }
        field(95; "Notes"; Text[250]) { }
    }

    keys
    {
        key(PK; "Item No", "Year No")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        CalcTotalYear();
    end;

    trigger OnModify()
    begin
        CalcTotalYear();
    end;

    local procedure CalcTotalYear()
    var
        lRec_AHSPP: Record "AHS Production Planning";
        lCU_AHSGP: Codeunit "AHS General Process";
    begin
        "Total Year" := Jan + Feb + Mar + Apr + May + Jun + Jul + Aug + Sep + Oct + Nov + Dec;

        "Total Last Year" := 0;
        if lRec_AHSPP.Get("Item No", "Year No" - 1) then
            "Total Last Year" := lRec_AHSPP.Jan + lRec_AHSPP.Feb + lRec_AHSPP.Mar + lRec_AHSPP.Apr + lRec_AHSPP.May + lRec_AHSPP.Jun + lRec_AHSPP.Jul + lRec_AHSPP.Aug + lRec_AHSPP.Sep + lRec_AHSPP.Oct + lRec_AHSPP.Nov + lRec_AHSPP.Dec;

        "Growth %" := lCU_AHSGP.Divider(("Total Year" - "Total Last Year") * 100, "Total Last Year");
    end;
}
