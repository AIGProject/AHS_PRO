page 52002 "AHS Report Title"
{
    Caption = 'AHS Report Title - P52002';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "AHS Report Title";

    layout
    {
        area(content)
        {
            repeater(ListView)
            {
                field(Object_ID; Rec."Object ID")
                {
                    ApplicationArea = all;
                }
                field("Object Name"; Rec."Object Name")
                {
                    ToolTip = 'Specifies the value of the Object Name field.', Comment = '%';
                    Editable = false;
                }
                field(Title; Rec.Title)
                {
                    ToolTip = 'Specifies the value of the Title field.', Comment = '%';
                }
                field("Title Description"; Rec."Title Description")
                {
                    ToolTip = 'Specifies the value of the Title Description field.', Comment = '%';
                }
                field("English Title"; Rec."English Title")
                {
                    ToolTip = 'Specifies the value of the English Title field.', Comment = '%';
                }
                field("English Title Description"; Rec."English Title Description")
                {
                    ToolTip = 'Specifies the value of the English Title Description field.', Comment = '%';
                }
                field(Notes; Rec.Notes)
                {
                    ToolTip = 'Specifies the value of the Notes field.', Comment = '%';
                }
            }
        }
    }

    var
}