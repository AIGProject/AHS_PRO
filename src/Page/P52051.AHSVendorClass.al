page 52051 "AHS Vendor Class"
{
    Caption = 'AHS Vendor Class - P52051';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "AHS Vendor Class";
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