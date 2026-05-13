page 52019 "AHS Item Category"
{
    Caption = 'AHS Item Category - P52019';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "AHS Item Category";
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