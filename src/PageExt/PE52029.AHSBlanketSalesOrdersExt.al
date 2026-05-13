pageextension 52029 "AHS Blanket Sales Orders Ext" extends "Blanket Sales Orders"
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