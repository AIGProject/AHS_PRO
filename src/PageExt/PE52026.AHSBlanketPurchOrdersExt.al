pageextension 52026 "AHS Blanket Purch Orders Ext" extends "Blanket Purchase Orders"
{
    actions
    {
        addlast("O&rder")
        {
            action("PODomestic")
            {
                Caption = 'AHS - Đơn đặt hàng';
                ApplicationArea = All;
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                PromotedOnly = true;

                trigger OnAction()
                var
                begin
                    GetPurchaseDomestic();
                end;
            }
            action("POOversea")
            {
                Caption = 'AHS - Purchase Order';
                ApplicationArea = All;
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                PromotedOnly = true;

                trigger OnAction()
                var
                begin
                    GetPurchaseOversea();
                end;
            }
        }
    }

    local procedure GetPurchaseDomestic()
    var
        Field: Record "Purchase Header";
        FieldRec: Record "Purchase Header";
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
        lRec_Ref: RecordRef;
        FieldReport: Report "AHS Blanket Purch. Ord Dom";
    begin
        CurrPage.SetSelectionFilter(Field);
        lRec_Ref.GetTable(Field);

        FieldRec.SetCurrentKey("No.");
        FieldRec.SetFilter("No.", SelectionFilterManagement.GetSelectionFilter(lRec_Ref, Field.FieldNo("No.")));
        FieldReport.SetTableView(FieldRec);
        FieldReport.Run();
    end;

    local procedure GetPurchaseOversea()
    var
        Field: Record "Purchase Header";
        FieldRec: Record "Purchase Header";
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
        lRec_Ref: RecordRef;
        FieldReport: Report "AHS Blanket Purch. Ord Oversea";
    begin
        CurrPage.SetSelectionFilter(Field);
        lRec_Ref.GetTable(Field);

        FieldRec.SetCurrentKey("No.");
        FieldRec.SetFilter("No.", SelectionFilterManagement.GetSelectionFilter(lRec_Ref, Field.FieldNo("No.")));
        FieldReport.SetTableView(FieldRec);
        FieldReport.Run();
    end;

    //Global
    var
}