page 52020 "AHS Vendor Group"
{
    Caption = 'AHS Vendor Group - P52020';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "AHS Vendor Group";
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