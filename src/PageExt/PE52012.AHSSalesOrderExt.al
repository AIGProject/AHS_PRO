pageextension 52012 "AHS Sales Order Ext" extends "Sales Order"
{
    layout
    {
        addlast(General)
        {
            field("NWV AHS PO No."; Rec."NWV AHS PO No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the PO No. field.', Comment = '%';
            }
            field("AHS Notify"; Rec."AHS Notify")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Notify field.', Comment = '%';
            }
            field("AHS Proforma Invoice"; Rec."AHS Proforma Invoice")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Proforma Invoice field.', Comment = '%';
            }
            field("AHS Receipt Partner"; Rec."AHS Receipt Partner")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Receipt Partner field.', Comment = '%';
            }
            field("AHS Receipt Contact Partner"; Rec."AHS Receipt Contact Partner")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Receipt Contact Partner field.', Comment = '%';
                MultiLine = true;
            }
        }
        addafter("Prepayment %")
        {
            field("AHS Prepayment %"; Rec."AHS Prepayment %")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Prepayment % field.', Comment = '%';
            }
            field("AHS Prepayment Amount"; Rec."AHS Prepayment Amount")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Prepayment Amount field.', Comment = '%';
            }
        }
        modify("Prepayment %")
        {
            Visible = false;
        }
    }
    actions
    {
        addlast(Reporting)
        {
            action("AHS SO Domestic")
            {
                Caption = 'AHS Đơn đặt hàng';
                ApplicationArea = All;
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                PromotedOnly = true;

                trigger OnAction()
                var
                begin
                    GetSalesDomestic();
                end;
            }

            action("AHS SO ProformaInvoice")
            {
                Caption = 'AHS Proforma Invoice';
                ApplicationArea = All;
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                PromotedOnly = true;

                trigger OnAction()
                var
                begin
                    GetProformaInvoice();
                end;
            }

            action("AHS Bien Ban Giao Hang")
            {
                Caption = 'AHS Biên Bản Giao Hàng';
                ApplicationArea = All;
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                PromotedOnly = true;

                trigger OnAction()
                var
                    lRP: Report "AHS Bien Ban Giao Hang SO";
                begin
                    lRP.SetParameters(Rec."No.");
                    lRP.RunModal();
                end;
            }

            action("AHS Phieu Xuat Kho Glucose")
            {
                Caption = 'AHS Phiếu Xuất Kho Glucose';
                ApplicationArea = All;
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                PromotedOnly = true;

                trigger OnAction()
                var
                    lRP: Report "AHS Phieu Xuat Kho Glucose";
                begin
                    lRP.SetParameters(Rec."No.");
                    lRP.RunModal();
                end;
            }
        }
    }

    local procedure GetProformaInvoice()
    var
        Field: Record "Sales Header";
        FieldRec: Record "Sales Header";
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
        FieldReport: Report "AHS Proforma Invoice";
    begin
        CurrPage.SetSelectionFilter(Field);
        RecRef.GetTable(Field);

        FieldRec.SetCurrentKey("No.");
        FieldRec.SetFilter("No.", SelectionFilterManagement.GetSelectionFilter(RecRef, Field.FieldNo("No.")));
        FieldReport.SetTableView(FieldRec);
        FieldReport.Run();
    end;

    local procedure GetSalesDomestic()
    var
        Field: Record "Sales Header";
        FieldRec: Record "Sales Header";
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
        FieldReport: Report "AHS Sales Order Domestic";
    begin
        CurrPage.SetSelectionFilter(Field);
        RecRef.GetTable(Field);

        FieldRec.SetCurrentKey("No.");
        FieldRec.SetFilter("No.", SelectionFilterManagement.GetSelectionFilter(RecRef, Field.FieldNo("No.")));
        FieldReport.SetTableView(FieldRec);
        FieldReport.Run();
    end;
}