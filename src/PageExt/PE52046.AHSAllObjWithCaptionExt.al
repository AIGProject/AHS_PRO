pageextension 52046 "AHS All Obj With Caption Ext" extends "All Objects with Caption"
{
    procedure GetValueFromFilter(ivtSeparators: Text): Text
    var
        recAOWC: Record "AllObjWithCaption";
        recRef: RecordRef;
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
        cuAHSGP: Codeunit "AHS General Process";
        lst: List of [Text];
        iCnt: Integer;
        tSel: Text;
    begin
        CurrPage.SetSelectionFilter(recAOWC);
        recRef.GetTable(recAOWC);
        lst := cuAHSGP.GetValueFromFilter(recRef, recAOWC.FieldNo("Object ID"));
        for iCnt := 1 to lst.Count do begin
            tSel += Format(lst.Get(iCnt) + ivtSeparators);
        end;
        tSel := tSel.Remove(StrLen(tSel), 1);
        exit(tSel);
    end;
}