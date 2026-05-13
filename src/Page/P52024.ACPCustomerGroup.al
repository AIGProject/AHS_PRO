page 52024 "AHS Customer Group"
{
    Caption = 'AHS Customer Group - P52024';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "AHS Customer Group";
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