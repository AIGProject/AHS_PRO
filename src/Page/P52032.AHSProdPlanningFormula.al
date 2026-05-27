page 52032 "AHS Prod Planning Formula"
{
    Caption = 'AHS Production Planning Formula - P52032';
    PageType = List;
    ApplicationArea = All;
    // UsageCategory = Lists;
    SourceTable = "AHS Prod Planning Formula";
#pragma warning disable AL0254
    SourceTableView = sorting("Starting Date");
#pragma warning restore AL0254
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            repeater(ListView)
            {
                field("Starting Date"; Rec."Starting Date")
                {
                    ToolTip = 'Specifies the value of the Starting Date field.', Comment = '%';
                }
                field("Item No"; Rec."Item No")
                {
                    ToolTip = 'Specifies the value of the Item No field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                    DrillDown = false;
                }
                field(Operator; Rec.Operator)
                {
                    ToolTip = 'Specifies the value of the Operator field.', Comment = '%';
                    //Have many values, but only display 2 value in enum
                    // ValuesAllowed = Addition, Subtraction;

                    trigger OnValidate()
                    begin
                        SetEditable();
                        CurrPage.Update(true);
                    end;
                }
                field("Applied Value"; Rec."Applied Value")
                {
                    ToolTip = 'Specifies the value of the Applied Value field.', Comment = '%';
                }
                field("Applied Value %"; Rec."Applied Value %")
                {
                    ToolTip = 'Specifies the value of the Applied Value % field.', Comment = '%';
                    Editable = gBool_Editable;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetEditable();
    end;

    local procedure SetEditable()
    var
        lEnum_Operator: Enum "AHS Operator";
    begin
        if (Rec.Operator = lEnum_Operator::Addition) or (Rec.Operator = lEnum_Operator::Subtraction) then
            gBool_Editable := true
        else
            gBool_Editable := false;
    end;

    var
        gBool_Editable: Boolean;
}