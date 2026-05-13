pageextension 52041 "AHS Company Information Ext" extends "Company Information"
{
    layout
    {
        addlast(content)
        {
            group("AHS Company Picture")
            {
                field("AHS Picutre Group Header"; Rec."AHS Picutre Group Header")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AHS Picutre Group Header field.', Comment = '%';
                }
                field("AHS Picutre Group Footer"; Rec."AHS Picutre Group Footer")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AHS Picutre Group Footer field.', Comment = '%';
                }
                field("AHS Picutre Header"; Rec."AHS Picutre Header")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AHS Picutre Header field.', Comment = '%';
                }
                field("AHS Picutre Footer"; Rec."AHS Picutre Footer")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AHS Picutre Footer field.', Comment = '%';
                }
            }
        }
        // addafter("Address 2")
        // {
        //     field("AHS Old Address"; Rec."AHS Old Address")
        //     {
        //         ApplicationArea = All;
        //         ToolTip = 'Specifies the value of the AHS Old Address field.', Comment = '%';
        //     }
        // }
        // addafter("NWV AHS English Address")
        // {
        //     field("AHS Old English Address"; Rec."AHS Old English Address")
        //     {
        //         ApplicationArea = All;
        //         ToolTip = 'Specifies the value of the AHS Old English Address field.', Comment = '%';
        //     }
        // }
    }
}