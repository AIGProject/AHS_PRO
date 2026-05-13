pageextension 52022 "AHS Posted Purch Rcpt Sub Ext" extends "Posted Purchase Rcpt. Subform"
{
    layout
    {
        addlast(Control1)
        {
            field("AHS Driver"; Rec."AHS Driver")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Driver field.', Comment = '%';
            }
            field("AHS Number Plate"; Rec."AHS Number Plate")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Number Plate field.', Comment = '%';
            }
            field("AHS Starch %"; Rec."AHS Starch %")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Starch % field.', Comment = '%';
            }
            field("AHS Impurities %"; Rec."AHS Impurities %")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Impurities % field.', Comment = '%';
            }
            field("AHS Humidity"; Rec."AHS Humidity")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Humidity field.', Comment = '%';
            }
            field("AHS Notes For Humdity"; Rec."AHS Notes For Humdity")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Notes For Humdity field.', Comment = '%';
            }
        }
    }

    var
}