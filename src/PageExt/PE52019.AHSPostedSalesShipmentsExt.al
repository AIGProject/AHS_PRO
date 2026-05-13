pageextension 52019 "AHS Posted Sales Shipments Ext" extends "Posted Sales Shipments"
{
    actions
    {
        addlast(Reporting)
        {
            action("AHS Bien Ban Giao Hang")
            {
                Caption = 'AHS Biên Bản Giao Hàng';
                ApplicationArea = All;
                Image = Report;

                trigger OnAction()
                var
                    lRP: Report "AHS Bien Ban Giao Hang";
                begin
                    lRP.SetParameters(Rec."No.");
                    lRP.RunModal();
                end;
            }

            action("AHS Inv. Iss Note Posted (Multi)")
            {
                Caption = 'AHS Inv. Iss Note Posted (Multi)';
                ApplicationArea = All;
                Image = Report;

                trigger OnAction()
                var
                    rp: Report "AHS Inv Iss Note Posted Multi";
                begin
                    rp.SetParameters(Rec."No.", Rec."Posting Date");
                    rp.RunModal();
                end;
            }
        }

        addlast("Category_Report")
        {
            actionref(AHS_BienBanGiaoHang_Promoted; "AHS Bien Ban Giao Hang") { }
            actionref(AHS_InvIssNotePostedMulti_Promoted; "AHS Inv. Iss Note Posted (Multi)") { }
        }
    }
}