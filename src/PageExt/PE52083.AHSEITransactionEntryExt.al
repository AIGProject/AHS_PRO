pageextension 52083 "AHS EI Transaction Entry Ext" extends "NWV EI Transaction Entry"
{
    procedure GetValueFromFilter(ivtSeparators: Text): Text
    var
        lRec_Look: Record "NWV EI Transaction Entry";
        lRecRef: RecordRef;
        lCU_AHSGP: Codeunit "AHS General Process";
        lList: List of [Text];
        lInt_Cnt: Integer;
        lText_Sel: Text;
    begin
        CurrPage.SetSelectionFilter(lRec_Look);
        lRecRef.GetTable(lRec_Look);
        lList := lCU_AHSGP.GetValueFromFilter(lRecRef, lRec_Look.FieldNo("EI Invoice No."));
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