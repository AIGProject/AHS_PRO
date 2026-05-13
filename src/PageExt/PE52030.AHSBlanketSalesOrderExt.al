pageextension 52030 "AHS Blanket Sales Order Ext" extends "Blanket Sales Order"
{
    actions
    {
        addlast(Reporting)
        {
            action("AHS Sales Contract Act")
            {
                Caption = 'AHS Sales Contract';
                ApplicationArea = All;
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                PromotedOnly = true;

                trigger OnAction()
                var
                    rp: Report "AHS Sales Contract";
                begin
                    rp.SetParameters(Rec."No.");
                    rp.RunModal();
                end;
            }
        }
    }

    //Global
    var
        recSH: Record "Sales Header";
}