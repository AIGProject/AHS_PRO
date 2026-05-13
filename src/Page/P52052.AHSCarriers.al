page 52052 "AHS Carriers"
{
    Caption = 'AHS Carriers - P52052';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "AHS Carrier";
    DelayedInsert = true;


    layout
    {
        area(Content)
        {
            repeater(ListView)
            {
                field("Code"; Rec."Code")
                {
                    ToolTip = 'Specifies the value of the Code field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
            }
        }
    }
}