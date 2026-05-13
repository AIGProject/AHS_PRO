pageextension 52068 "AHS Posted QC Order List Ext" extends "NWVQC Posted QC Order List"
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