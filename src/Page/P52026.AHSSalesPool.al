page 52026 "AHS Sales Pool"
{
    Caption = 'AHS Sales Pool - P52026';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "AHS Sales Pool";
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
                field("Show on SA"; Rec."Show on SA")
                {
                    ToolTip = 'Specifies the value of the Show on SA field.', Comment = '%';
                }
                field("Fixed Price"; Rec."Fixed Price")
                {
                    ToolTip = 'Specifies the value of the Fixed Price field.', Comment = '%';
                }
                field("Pool Tolerance Percent"; Rec."Pool Tolerance Percent")
                {
                    ToolTip = 'Specifies the value of the Pool Tolerance Percent field.', Comment = '%';
                }
                field("Direct Sales Order"; Rec."Direct Sales Order")
                {
                    ToolTip = 'Specifies the value of the Direct Sales Order field.', Comment = '%';
                }
                field("Principal Contract"; Rec."Principal Contract")
                {
                    ToolTip = 'Specifies the value of the Principal Contract field.', Comment = '%';
                }
                field("Show on SQ"; Rec."Show on SQ")
                {
                    ToolTip = 'Specifies the value of the Show on SQ field.', Comment = '%';
                }
                field("Fixed Quantity"; Rec."Fixed Quantity")
                {
                    ToolTip = 'Specifies the value of the Fixed Quantity field.', Comment = '%';
                }
            }
        }
    }
}