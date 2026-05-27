codeunit 52001 "AHS General Process"
{
    SingleInstance = true;
    // Permissions = tabledata "AHS Setup Parameter" = R;

    trigger OnRun()
    begin

    end;

    procedure InitDataExcel(ivlstData: List of [Text])
    var
        iCol: Integer;
    begin
        recExcelBuffer.NewRow();
        for iCol := 1 to ivlstData.Count do begin
            recExcelBuffer.AddColumn(ivlstData.Get(iCol), false, '', false, false, false, '', recExcelBuffer."Cell Type"::Text);
        end;
    end;

    procedure CreateExcel(ivtFileName: Text)
    begin
        recExcelBuffer.CloseBook();
        recExcelBuffer.SetFriendlyFilename(ivtFileName + '_' + Format(Today, 0, '<Day,2><Month,2><Year4>'));
        recExcelBuffer.OpenExcel();
    end;

    procedure CreateSheetExcel(ivbNewBook: Boolean; ivtWB: Text; ivtWS: Text)
    begin
        if ivbNewBook then recExcelBuffer.CreateNewBook(ivtWS);
        recExcelBuffer.WriteSheet(ivtWB, CompanyName, UserId);
    end;

    procedure AddSheetExcel(ivlstData: List of [Text]; ivtWB: Text; ivtWS: Text)
    var
        iCol: Integer;
    begin
        recExcelBuffer.DeleteAll();
        recExcelBuffer.SetCurrent(0, 0);
        recExcelBuffer.SelectOrAddSheet(ivtWS);
        recExcelBuffer.NewRow();
        for iCol := 1 to ivlstData.Count do begin
            recExcelBuffer.AddColumn(ivlstData.Get(iCol), false, '', true, false, false, '', recExcelBuffer."Cell Type"::Text)
        end;
        recExcelBuffer.WriteSheet(ivtWB, CompanyName, UserId);
    end;

    procedure InitExcel(ipListText_Data: List of [Text])
    var
        iCol: Integer;
    begin
        recExcelBuffer.Reset();
        recExcelBuffer.DeleteAll();
        recExcelBuffer.NewRow();
        for iCol := 1 to ipListText_Data.Count do begin
            recExcelBuffer.AddColumn(ipListText_Data.Get(iCol), false, '', true, false, false, '', recExcelBuffer."Cell Type"::Text);
        end;
    end;

    procedure CalcGrossNetWeight(ipText_Item: Text; ipText_UOM: Text; ipDec_Qty: Decimal; ipDec_Gross: Decimal; ipDec_Net: Decimal) opRt: List of [Decimal]
    var
        lRec_IUOM: Record "Item Unit of Measure";
        lDec_Convert: Decimal;
    begin
        if lRec_IUOM.Get(ipText_Item, ipText_UOM) then begin
            opRt.Add(ipDec_Qty * lRec_IUOM."Qty. per Unit of Measure" * ipDec_Gross);
            opRt.Add(ipDec_Qty * lRec_IUOM."Qty. per Unit of Measure" * ipDec_Net);
        end;

        exit(opRt);
    end;

    procedure CalcGrossNetWeight(ipText_Item: Text; ipText_UOM: Text; ipDec_Qty: Decimal) opRt: List of [Decimal]
    var
        lRec_Item: Record Item;
        lRec_IUOM: Record "Item Unit of Measure";
    begin
        if lRec_Item.Get(ipText_Item) then begin
            if lRec_IUOM.Get(ipText_Item, ipText_UOM) then begin
                opRt.Add(ipDec_Qty * lRec_IUOM."Qty. per Unit of Measure" * lRec_Item."Gross Weight");
                opRt.Add(ipDec_Qty * lRec_IUOM."Qty. per Unit of Measure" * lRec_Item."Net Weight");
            end;
        end;

        exit(opRt);
    end;

    procedure GetPaymTerm(ivt: Text) ovtRt: Text
    var
        lRec_PT: Record "Payment Terms";
    begin
        lRec_PT.Reset();
        lRec_PT.SetRange(Code, ivt);
        if lRec_PT.FindFirst() then begin
            ovtRt := lRec_PT.Description.Replace('Vendor TN-', '').Replace('Customer-', '').Replace('9996-', '');
        end;
    end;

    procedure GetObjectID(ipText_ObjectID: Text) opRt: Text
    var
        lInt_Pos: Integer;
    begin
        lInt_Pos := StrPos(ipText_ObjectID, ' ');
        opRt := CopyStr(ipText_ObjectID, lInt_Pos + 1, StrLen(ipText_ObjectID) - lInt_Pos);
    end;

    procedure CalcPackingQty(ipText_ItemNo: Text; ipText_PackingUOM: Text; ipDec_Qty: Decimal): Decimal
    var
        lRec_IUOM: Record "Item Unit of Measure";
    begin
        lRec_IUOM.Reset();
        lRec_IUOM.SetRange("Item No.", ipText_ItemNo);
        lRec_IUOM.SetRange("Code", ipText_PackingUOM);
        lRec_IUOM.SetFilter("Qty. per Unit of Measure", '<> 1');
        if lRec_IUOM.FindFirst() then exit(Round(Divider(ipDec_Qty, lRec_IUOM."Qty. per Unit of Measure"), 1, '>'));

        exit(0);
    end;

    procedure ConcatString(ipText_1: Text; ipText_2: Text; ipText_Split: Text): Text
    begin
        if (ipText_1 <> '') and (ipText_2 <> '') then
            exit(StrSubstNo('%1%2%3', ipText_1, ipText_Split, ipText_2))
        else begin
            if ipText_1 <> '' then
                exit(ipText_1)
            else
                exit(ipText_2);
        end;

        exit('');
    end;

    procedure AddString(var vtStrOrig: Text; ivtStrAdd: Text; ivtSplit: Text)
    begin
        if vtStrOrig = '' then begin
            vtStrOrig += StrSubstNo('%1', ivtStrAdd)
        end else begin
            vtStrOrig += ivtSplit + StrSubstNo('%1', ivtStrAdd);
        end;
    end;

    procedure Divider(ipDec_Num1: Decimal; ipDec_Num2: Decimal) opRT: Decimal
    var
    begin
        if ipDec_Num2 = 0 then opRT := 0 else opRT := ipDec_Num1 / ipDec_Num2;

        exit(opRT);
    end;

    procedure GetAllDimensionCodeValue(ipInt_DimSetId: Integer) op_Rt: List of [Text]
    var
        lRec_DSE: Record "Dimension Set Entry";
        lText_Branch: Text;
        lText_BranchName: Text;
        lText_BusinessUnit: Text;
        lText_BusinessUnitName: Text;
        lText_Contract: Text;
        lText_ContractName: Text;
        lText_CostCenter: Text;
        lText_CostCenterName: Text;
        lText_Division: Text;
        lText_DivisionName: Text;
        lText_Employee: Text;
        lText_EmployeeName: Text;
        lText_Entity: Text;
        lText_EntityName: Text;
        lText_ExpeseType: Text;
        lText_ExpeseTypeName: Text;
        lText_ProdCategory: Text;
        lText_ProdCategoryName: Text;
        lText_ProdLine: Text;
        lText_ProdLineName: Text;
        lText_ProdPackaging: Text;
        lText_ProdPackagingName: Text;
        lText_Project: Text;
        lText_ProjectName: Text;
    begin
        lRec_DSE.SetRange("Dimension Set ID", ipInt_DimSetId);
        if lRec_DSE.FindSet() then begin
            repeat
                case lRec_DSE."Dimension Code" of
                    'BRANCH':
                        begin
                            lText_Branch := lRec_DSE."Dimension Value Code";
                            lText_BranchName := lRec_DSE."Dimension Value Name";
                        end;
                    'BUSINESSUNIT':
                        begin
                            lText_BusinessUnit := lRec_DSE."Dimension Value Code";
                            lText_BusinessUnitName := lRec_DSE."Dimension Value Name";
                        end;
                    'CONTRACT':
                        begin
                            lText_Contract := lRec_DSE."Dimension Value Code";
                            lText_ContractName := lRec_DSE."Dimension Value Name";
                        end;
                    'COSTCENTER':
                        begin
                            lText_CostCenter := lRec_DSE."Dimension Value Code";
                            lText_CostCenterName := lRec_DSE."Dimension Value Name";
                        end;
                    'DIVISION':
                        begin
                            lText_Division := lRec_DSE."Dimension Value Code";
                            lText_DivisionName := lRec_DSE."Dimension Value Name";
                        end;
                    'EMPLOYEE':
                        begin
                            lText_Employee := lRec_DSE."Dimension Value Code";
                            lText_EmployeeName := lRec_DSE."Dimension Value Name";
                        end;
                    'ENTITY':
                        begin
                            lText_Entity := lRec_DSE."Dimension Value Code";
                            lText_EntityName := lRec_DSE."Dimension Value Name";
                        end;
                    'EXPENSETYPE':
                        begin
                            lText_ExpeseType := lRec_DSE."Dimension Value Code";
                            lText_ExpeseTypeName := lRec_DSE."Dimension Value Name";
                        end;
                    'PRODCATEGORY':
                        begin
                            lText_ProdCategory := lRec_DSE."Dimension Value Code";
                            lText_ProdCategoryName := lRec_DSE."Dimension Value Name";
                        end;
                    'PROD-LINE':
                        begin
                            lText_ProdLine := lRec_DSE."Dimension Value Code";
                            lText_ProdLineName := lRec_DSE."Dimension Value Name";
                        end;
                    'PROD-PACKAGING':
                        begin
                            lText_ProdPackaging := lRec_DSE."Dimension Value Code";
                            lText_ProdPackagingName := lRec_DSE."Dimension Value Name";
                        end;
                    'PROJECT':
                        begin
                            lText_Project := lRec_DSE."Dimension Value Code";
                            lText_ProjectName := lRec_DSE."Dimension Value Name";
                        end;
                end;
            until lRec_DSE.Next() < 1;
        end;

        op_Rt.Add(lText_Branch);//1
        op_Rt.Add(lText_BranchName);//2
        op_Rt.Add(lText_BusinessUnit);//3
        op_Rt.Add(lText_BusinessUnitName);//4
        op_Rt.Add(lText_Contract);//5
        op_Rt.Add(lText_ContractName);//6
        op_Rt.Add(lText_CostCenter);//7
        op_Rt.Add(lText_CostCenterName);//8
        op_Rt.Add(lText_Division);//9
        op_Rt.Add(lText_DivisionName);//10
        op_Rt.Add(lText_Employee);//11
        op_Rt.Add(lText_EmployeeName);//12
        op_Rt.Add(lText_Entity);//13
        op_Rt.Add(lText_EntityName);//14
        op_Rt.Add(lText_ExpeseType);//15
        op_Rt.Add(lText_ExpeseTypeName);//16
        op_Rt.Add(lText_ProdCategory);//17
        op_Rt.Add(lText_ProdCategoryName);//18
        op_Rt.Add(lText_ProdLine);//19
        op_Rt.Add(lText_ProdLineName);//20
        op_Rt.Add(lText_ProdPackaging);//21
        op_Rt.Add(lText_ProdPackagingName);//22
        op_Rt.Add(lText_Project);//23
        op_Rt.Add(lText_ProjectName);//24

        exit(op_Rt);
    end;

    procedure GetValueFromFilter(var TempRecRef: RecordRef; SelectionFieldID: Integer): List of [Text]
    var
        cuSFM: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
        FieldRef: FieldRef;
        FirstRecRef: Text;
        LastRecRef: Text;
        SelectionFilter: Text;
        SavePos: Text;
        TempRecRefCount: Integer;
        More: Boolean;
        tValue: Text;
        lstFilter: List of [Text];
    begin
        if TempRecRef.IsTemporary then begin
            RecRef := TempRecRef.Duplicate();
            RecRef.Reset();
        end else
            RecRef.Open(TempRecRef.Number, false, TempRecRef.CurrentCompany);

        TempRecRefCount := TempRecRef.Count();
        if TempRecRefCount > 0 then begin
            TempRecRef.Ascending(true);
            TempRecRef.Find('-');
            while TempRecRefCount > 0 do begin
                TempRecRefCount := TempRecRefCount - 1;
                RecRef.SetPosition(TempRecRef.GetPosition());
                RecRef.Find();
                FieldRef := RecRef.Field(SelectionFieldID);
                FirstRecRef := Format(FieldRef.Value);
                LastRecRef := FirstRecRef;
                tValue := cuSFM.AddQuotes(LastRecRef);
                if not lstFilter.Contains(tValue) then
                    lstFilter.Add(tValue);
                // lstFilter.Add(cuSFM.AddQuotes(LastRecRef));
                More := TempRecRefCount > 0;
                while More do
                    if RecRef.Next() = 0 then
                        More := false
                    else begin
                        SavePos := TempRecRef.GetPosition();
                        TempRecRef.SetPosition(RecRef.GetPosition());
                        if not TempRecRef.Find() then begin
                            More := false;
                            TempRecRef.SetPosition(SavePos);
                        end else begin
                            FieldRef := RecRef.Field(SelectionFieldID);
                            LastRecRef := Format(FieldRef.Value);
                            tValue := cuSFM.AddQuotes(LastRecRef);
                            if not lstFilter.Contains(tValue) then
                                lstFilter.Add(tValue);
                            // lstFilter.Add(cuSFM.AddQuotes(LastRecRef));
                            TempRecRefCount := TempRecRefCount - 1;
                            if TempRecRefCount = 0 then
                                More := false;
                        end;
                    end;

                if TempRecRefCount > 0 then
                    TempRecRef.Next();
            end;
            exit(lstFilter);
        end;
    end;

    //Global
    var
        recExcelBuffer: Record "Excel Buffer" temporary;
        gText_Crlf: Text[2];
        gCU_TH: Codeunit "Type Helper";
}