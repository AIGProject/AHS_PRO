pageextension 52025 "AHS Purchase Order Ext" extends "Purchase Order"
{
    layout
    {
        addafter("NWV AHS Delivery Documents")
        {
            field("AHS Document Require"; Rec."AHS Document Require")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Document Require field.', Comment = '%';
                MultiLine = true;
            }
        }
    }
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
        RecRef: RecordRef;
        FieldReport: Report "AHS Purch. Order Domestic";
    begin
        CurrPage.SetSelectionFilter(Field);
        RecRef.GetTable(Field);

        FieldRec.SetCurrentKey("No.");
        FieldRec.SetFilter("No.", SelectionFilterManagement.GetSelectionFilter(RecRef, Field.FieldNo("No.")));
        FieldReport.SetTableView(FieldRec);
        FieldReport.Run();
    end;

    local procedure GetPurchaseOversea()
    var
        Field: Record "Purchase Header";
        FieldRec: Record "Purchase Header";
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
        FieldReport: Report "AHS Purch. Order Oversea";
    begin
        CurrPage.SetSelectionFilter(Field);
        RecRef.GetTable(Field);

        FieldRec.SetCurrentKey("No.");
        FieldRec.SetFilter("No.", SelectionFilterManagement.GetSelectionFilter(RecRef, Field.FieldNo("No.")));
        FieldReport.SetTableView(FieldRec);
        FieldReport.Run();
    end;

    //Global
    var
}