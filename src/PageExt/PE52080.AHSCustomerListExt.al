pageextension 52080 "AHS Customer List Ext" extends "Customer List"
{
    actions
    {
        addlast(processing)
        {
            action(ACCARSalesBalance)
            {
                ApplicationArea = All;
                Caption = 'Export Sales Balance To Excel';
                Image = Export;
                Promoted = true;
                PromotedCategory = Process;
                // Visible = gBool_HavePerm;

                trigger OnAction();
                var
                    ARSalesBalance: Page "AHS Excel Sales Balance";
                begin
                    ARSalesBalance.Run();
                end;
            }
        }
    }

    procedure GetValueFromFilter(ivtSeparators: Text): Text
    var
        lRec_Look: Record "Customer";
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