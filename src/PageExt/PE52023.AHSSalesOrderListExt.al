pageextension 52023 "AHS Sales Order List Ext" extends "Sales Order List"
{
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

    procedure GetValueFromFilter(ivtSeparators: Text): Text
    var
        lRec_Look: Record "Sales Header";
        lRecRef: RecordRef;
        lCU_SelectionFilterManagement: Codeunit SelectionFilterManagement;
        lCU_AHSGP: Codeunit "AHS General Process";
        lList: List of [Text];
        lInt_Cnt: Integer;
        lText_Sel: Text;
    begin
        CurrPage.SetSelectionFilter(lRec_Look);
        lRecRef.GetTable(lRec_Look);
        lList := lCU_AHSGP.GetValueFromFilter(lRecRef, lRec_Look.FieldNo("No."));
        // lList := lCU_AHSGP.GetValueFromFilter(lRecRef, iviFieldID);
        for lInt_Cnt := 1 to lList.Count do begin
            lText_Sel += Format(lList.Get(lInt_Cnt) + ivtSeparators);
        end;
        lText_Sel := lText_Sel.Remove(StrLen(lText_Sel), 1);
        exit(lText_Sel);
    end;

    //Global
    var
}