pageextension 52069 "ACP Posted QC Order Card Ext" extends "NWVQC Posted QC Order Card"
{
    actions
    {
        addlast(Reporting)
        {
            action("AHS COA Form")
            {
                Caption = 'AHS COA Form';
                ApplicationArea = All;
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                PromotedOnly = true;

                trigger OnAction()
                var
                    lRP: Report "AHS COA Form";
                begin
                    lRP.SetParameters(Rec."No.");
                    lRP.RunModal();
                end;
            }
        }
    }

    //Global
    var
}