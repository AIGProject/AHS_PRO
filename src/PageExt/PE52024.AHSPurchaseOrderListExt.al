pageextension 52024 "AHS Purchase Order List Ext" extends "Purchase Order List"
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

            action("Export Template Excel")
            {
                Caption = 'Export Template Excel';
                ApplicationArea = All;
                Image = Export;
                Promoted = true;
                PromotedCategory = Report;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    ExportExcel();
                end;
            }

            action("Import Excel")
            {
                Caption = 'Import Excel';
                ApplicationArea = All;
                Image = Import;
                Promoted = true;
                PromotedCategory = Report;
                PromotedOnly = true;

                trigger OnAction()
                var
                begin
                    ImportExcel(false);
                end;
            }

            action("Export Template Excel Price - No Data")
            {
                Caption = 'Export Template Excel Price (No Data)';
                ApplicationArea = All;
                Image = Export;
                Promoted = true;
                PromotedCategory = Report;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    ExportExcelPrice(false);
                end;
            }

            action("Export Template Excel Price")
            {
                Caption = 'Export Template Excel Price';
                ApplicationArea = All;
                Image = Export;
                Promoted = true;
                PromotedCategory = Report;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    ExportExcelPrice(true);
                end;
            }

            action("Import Excel Price")
            {
                Caption = 'Import Excel Price';
                ApplicationArea = All;
                Image = Import;
                Promoted = true;
                PromotedCategory = Report;
                PromotedOnly = true;

                trigger OnAction()
                var
                begin
                    ImportExcel(true);
                end;
            }
        }
    }

    local procedure ExportExcelPrice(ipBool_HaveData: Boolean)
    var
        lText_FileName: Text;
        lRec_PH: Record "Purchase Header";
        lRec_PL: Record "Purchase Line";
        lRecRef: RecordRef;
        lListText_Header: List of [Text];
        lListText_Detail: List of [Text];
        lListText_DetailData: List of [Text];
    begin
        lText_FileName := 'PO Price Template';
        ExportHeaderPrice(lListText_Header);
        gCU_AHSGP.InitExcel(lListText_Header);

        if ipBool_HaveData then begin
            CurrPage.SetSelectionFilter(lRec_PH);
            if lRec_PH.FindSet() then
                repeat
                    lRec_PL.Reset();
                    lRec_PL.SetRange("Document No.", lRec_PH."No.");
                    if lRec_PL.FindSet() then
                        repeat
                            Clear(lListText_DetailData);
                            Clear(lRecRef);
                            lRecRef.GetTable(lRec_PL);
                            ExportDataDetailPrice(lListText_DetailData, lRecRef);
                            gCU_AHSGP.InitDataExcel(lListText_DetailData);
                        until lRec_PL.Next() < 1;
                until lRec_PH.Next() < 1;
        end;

        gCU_AHSGP.CreateSheetExcel(true, lText_FileName, lRec_PL.TableCaption);
        gCU_AHSGP.CreateExcel(lText_FileName);

        Message('Export Successful.');
    end;

    local procedure ExportHeaderPrice(var vpListText_Header: List of [Text])
    var
    begin
        vpListText_Header.Add('Document No. (*)');
        vpListText_Header.Add('AHS Number Plate');
        vpListText_Header.Add('Price');
    end;

    local procedure ExportDataDetailPrice(var vpListText_DetailData: List of [Text]; ipRecRef: RecordRef)
    begin
        vpListText_DetailData.Add(ipRecRef.Field(3).Value);
        vpListText_DetailData.Add(ipRecRef.Field(52010).Value);
        vpListText_DetailData.Add(ipRecRef.Field(22).Value);
    end;

    local procedure ImportExcel(ipBool_IsPrice: Boolean)
    var
        lInStream: InStream;
        lBool_Success: Boolean;
        lInt_CntSuccess: Integer;
    begin
        SelectFile(lInStream);
        if ipBool_IsPrice then
            lBool_Success := ProcessImportPrice(lInStream, lInt_CntSuccess)
        else
            lBool_Success := ProcessImport(lInStream, lInt_CntSuccess);

        if lBool_Success then begin
            if lInt_CntSuccess <> -1 then begin
                Message(StrSubstNo('Import Successful %1 rows.', lInt_CntSuccess));
            end;
        end;
    end;

    local procedure ProcessImportPrice(iviStream: InStream; var vlInt_CntSuccess: Integer): Boolean
    var
        lRec_PL: Record "Purchase Line";
        lText_SheetName, lText_Err : Text;
        lInt_Rows: Integer;
        lInt_Row: Integer;
        lListText_Err: List of [Text];
        lListText_POLine: List of [Text];
        lInt_CntLine: Integer;
        lInt_CntSuccess: Integer;
        lBool_IsUpdate: Boolean;
    begin
        gRec_AHSIHTmp.Reset();
        gRec_AHSIHTmp.DeleteAll();
        gRec_AHSILTmp.Reset();
        gRec_AHSILTmp.DeleteAll();

        gRec_ExcelBuffer.Reset();
        gRec_ExcelBuffer.DeleteAll();
        gRec_NVBuffer.Reset();
        if gRec_NVBuffer.FindSet() then
            repeat
                Clear(lText_SheetName);
                lText_SheetName := gRec_NVBuffer.Value;
                gRec_ExcelBuffer.OpenBookStream(iviStream, lText_SheetName);
                gRec_ExcelBuffer.ReadSheet();

                lInt_Rows := 0;
                gRec_ExcelBuffer.Reset();
                if gRec_ExcelBuffer.FindLast() then lInt_Rows := gRec_ExcelBuffer."Row No.";

                ImportPOLinePrice(lText_SheetName, lInt_Rows, lListText_Err, lListText_POLine);
            until gRec_NVBuffer.Next() < 1;

        if lListText_Err.Count = 0 then begin
            if Dialog.Confirm('Do you want to import ?', false) then begin
                gRec_AHSILTmp.Reset();
                if gRec_AHSILTmp.FindSet() then
                    repeat
                        lBool_IsUpdate := false;
                        Clear(lRec_PL);
                        lRec_PL.SetRange("Document No.", gRec_AHSILTmp."Text 01100");
                        lRec_PL.SetRange("AHS Number Plate", gRec_AHSILTmp."Text 02100");
                        if lRec_PL.FindSet() then
                            repeat
                                lRec_PL.Validate("Direct Unit Cost", gRec_AHSILTmp."Decimal 1");
                                lRec_PL.Modify();

                                lBool_IsUpdate := true;
                            until lRec_PL.Next() < 1;

                        if lBool_IsUpdate then lInt_CntSuccess += 1;
                    until gRec_AHSILTmp.Next() < 1;

                vlInt_CntSuccess := lInt_CntSuccess;
            end else
                vlInt_CntSuccess := -1;

            exit(true);
        end else begin
            lText_Err := 'Invalid Data. Please check: ';
            for lInt_Row := 1 to lListText_Err.Count do begin
                lText_Err += '\' + Format(lListText_Err.Get(lInt_Row));
            end;

            Message(lText_Err);
            exit(false);
        end;
    end;

    local procedure ImportPOLinePrice(ivtSheetName: Text; iviRows: Integer; var ivlstErr: List of [Text]; var ivlstPO: List of [Text])
    var
        iRow: Integer;
        t1, t2, t3, tErr : Text;
        lRec_PL: Record "Purchase Line";
    begin
        for iRow := 2 to iviRows do begin
            // bValid := true;
            t1 := GetValueAtCell(iRow, 1);
            if t1 = '' then begin
                ivlstErr.Add(StrSubstNo('Sheet %1 - Line %2: Document No. can''t be empty.', ivtSheetName, iRow));
            end else begin
                t2 := GetValueAtCell(iRow, 2);
                if t2 = '' then begin
                    ivlstErr.Add(StrSubstNo('Sheet %1 - Line %2: AHS Number Plate can''t be empty.', ivtSheetName, iRow));
                end else begin
                    lRec_PL.Reset();
                    lRec_PL.SetRange("Document No.", t1);
                    lRec_PL.SetRange("AHS Number Plate", t2);
                    if lRec_PL.IsEmpty then begin
                        ivlstErr.Add(StrSubstNo('Sheet %1 - Line %2: AHS Number Plate %3 not found.', ivtSheetName, iRow, t2));
                    end else begin
                        t3 := GetValueAtCell(iRow, 3);
                        if t3 = '' then begin
                            ivlstErr.Add(StrSubstNo('Sheet %1 - Line %2: Price can''t be empty.', ivtSheetName, iRow));
                        end;
                    end;
                end;
            end;
        end;

        if ivlstErr.Count = 0 then begin
            for iRow := 2 to iviRows do begin
                t1 := GetValueAtCell(iRow, 1);

                gInt_LineNo += 1;

                gRec_AHSILTmp.Init();
                gRec_AHSILTmp."Entry No" := gInt_LineNo;
                gRec_AHSILTmp."Text 01100" := t1;
                gRec_AHSILTmp."Text 02100" := GetValueAtCell(iRow, 2);
                Evaluate(gRec_AHSILTmp."Decimal 1", GetValueAtCell(iRow, 3));
                gRec_AHSILTmp.Insert();

                if not ivlstPO.Contains(t1) then ivlstPO.Add(t1);
            end;
        end;
    end;

    local procedure ProcessImport(iviStream: InStream; var vlInt_CntSuccess: Integer): Boolean
    var
        lRec_PH: Record "Purchase Header";
        lRec_PL: Record "Purchase Line";
        lText_SheetName, lText_Err : Text;
        lInt_Rows: Integer;
        lInt_Row: Integer;
        lListText_Err: List of [Text];
        lListText_POHeader: List of [Text];
        lListText_POLine: List of [Text];
        lBool_Created: Boolean;
        lCU_SequenceNoMgt: Codeunit "Sequence No. Mgt.";
        lBool_IsMatch: Boolean;
        lInt_Cnt: Integer;
        lInt_CntLine: Integer;
        lText_PO: Text;
        lInt_CntSuccess: Integer;
        lText_Location: Text;
        lInt_LineNo: Integer;
        lEnum_DeliveryType: Enum "AHS Delivery Type";
    begin
        gRec_AHSIHTmp.Reset();
        gRec_AHSIHTmp.DeleteAll();
        gRec_AHSILTmp.Reset();
        gRec_AHSILTmp.DeleteAll();

        gRec_ExcelBuffer.Reset();
        gRec_ExcelBuffer.DeleteAll();
        gRec_NVBuffer.Reset();
        if gRec_NVBuffer.FindSet() then
            repeat
                Clear(lText_SheetName);
                lText_SheetName := gRec_NVBuffer.Value;
                gRec_ExcelBuffer.OpenBookStream(iviStream, lText_SheetName);
                gRec_ExcelBuffer.ReadSheet();

                lInt_Rows := 0;
                gRec_ExcelBuffer.Reset();
                if gRec_ExcelBuffer.FindLast() then lInt_Rows := gRec_ExcelBuffer."Row No.";

                if lText_SheetName = lRec_PH.TableCaption then ImportPO(lText_SheetName, lInt_Rows, lListText_Err, lListText_POHeader);
                if lListText_Err.Count = 0 then
                    if lText_SheetName = lRec_PL.TableCaption then ImportPOLine(lText_SheetName, lInt_Rows, lListText_Err, lListText_POLine);
            until gRec_NVBuffer.Next() < 1;

        if lListText_Err.Count = 0 then begin
            for lInt_Cnt := 1 to lListText_POHeader.Count do begin
                lBool_IsMatch := false;
                lText_PO := lListText_POHeader.Get(lInt_Cnt);

                for lInt_CntLine := 1 to lListText_POLine.Count do begin
                    if lText_PO = lListText_POLine.Get(lInt_CntLine) then begin
                        lBool_IsMatch := true;
                        lInt_CntLine := lListText_POLine.Count;
                    end;
                end;

                if not lBool_IsMatch then begin
                    lListText_Err.Add(StrSubstNo('The PO %1 does not match.', lText_PO));
                end;
            end;

            for lInt_CntLine := 1 to lListText_POLine.Count do begin
                lBool_IsMatch := false;
                lText_PO := lListText_POLine.Get(lInt_CntLine);

                for lInt_Cnt := 1 to lListText_POHeader.Count do begin
                    if lText_PO = lListText_POHeader.Get(lInt_Cnt) then begin
                        lBool_IsMatch := true;
                        lInt_Cnt := lListText_POHeader.Count;
                    end;
                end;

                if not lBool_IsMatch then begin
                    lListText_Err.Add(StrSubstNo('The PO %1 does not match.', lText_PO));
                end;
            end;
        end;

        if lListText_Err.Count = 0 then begin
            if Dialog.Confirm('Do you want to import ?', false) then begin
                gRec_AHSIHTmp.Reset();
                if gRec_AHSIHTmp.FindSet() then
                    repeat
                        lBool_Created := false;

                        if not lBool_Created then begin
                            Clear(lRec_PH);

                            lRec_PH.InitRecord();
                            lRec_PH."No." := GetNextPONumber();
                            lRec_PH."Document Type" := lRec_PH."Document Type"::Order;
                            lRec_PH."Posting Date" := lRec_PH."Document Date";
                            lRec_PH."Posting Description" := StrSubstNo('Order %1', lRec_PH."No.");
                            lRec_PH.Validate(lRec_PH."Buy-from Vendor No.", gRec_AHSIHTmp."Text 2100");

                            if gRec_AHSIHTmp."Text 3100" = '' then lText_Location := lRec_PH."Location Code" else lText_Location := gRec_AHSIHTmp."Text 3100";
                            lRec_PH.Validate("Location Code", lText_Location);

                            if gRec_AHSIHTmp."Date 1" <> 0D then lRec_PH.Validate("Order Date", gRec_AHSIHTmp."Date 1");
                            if gRec_AHSIHTmp."Date 2" <> 0D then lRec_PH.Validate("Posting Date", gRec_AHSIHTmp."Date 2");
                            if gRec_AHSIHTmp."Date 3" <> 0D then lRec_PH.Validate("Due Date", gRec_AHSIHTmp."Date 3");

                            lRec_PH."NWV AHS Contract No." := gRec_AHSIHTmp."Text 4100";
                            lRec_PH."NWV AHS Notes" := gRec_AHSIHTmp."Text 112000";

                            lRec_PH."AHS Is Import" := true;
                            lRec_PH.Insert();

                            lInt_CntSuccess += 1;

                            lBool_Created := true;

                            lInt_LineNo := 0;
                        end;

                        if lBool_Created then begin
                            gRec_AHSILTmp.Reset();
                            gRec_AHSILTmp.SetRange("Text 01100", gRec_AHSIHTmp."Text 1100");
                            if gRec_AHSILTmp.FindSet() then
                                repeat
                                    lInt_LineNo += 10000;

                                    lRec_PL.Init();
                                    lRec_PL."Document No." := lRec_PH."No.";
                                    lRec_PL."Line No." := lInt_LineNo;
                                    lRec_PL.Validate(lRec_PL."Document Type", lRec_PH."Document Type");
                                    lRec_PL.Validate("Type", "Purchase Line Type"::Item);
                                    lRec_PL."No." := gRec_AHSILTmp."Text 02100";
                                    lRec_PL.Validate(lRec_PL."No.");
                                    lRec_PL.Validate("Buy-from Vendor No.");
                                    lRec_PL."Location Code" := lText_Location;
                                    lRec_PL."Description 2" := gRec_AHSILTmp."Text 03100";
                                    lRec_PL.Quantity := gRec_AHSILTmp."Decimal 1";
                                    lRec_PL.Validate(lRec_PL.Quantity);
                                    lRec_PL."Quantity (Base)" := gRec_AHSILTmp."Decimal 1";
                                    lRec_PL."Direct Unit Cost" := gRec_AHSILTmp."Decimal 2";
                                    lRec_PL.Validate(lRec_PL."Direct Unit Cost");
                                    lRec_PL."AHS Delivery Vehicle Qty" := gRec_AHSILTmp."Decimal 3";

                                    if gRec_AHSILTmp."Text 04100" <> '' then begin
                                        Evaluate(lEnum_DeliveryType, gRec_AHSILTmp."Text 04100");
                                        lRec_PL."AHS Type Of Delivery" := lEnum_DeliveryType;
                                    end;

                                    lRec_PL."AHS Number Plate" := gRec_AHSILTmp."Text 05100";
                                    lRec_PL.Validate("Expected Receipt Date", gRec_AHSILTmp."Date 1");
                                    lRec_PL."NWV AHS Planning Ref" := gRec_AHSILTmp."Text 06100";
                                    lRec_PL.Insert();
                                until gRec_AHSILTmp.Next() < 1;
                        end;
                    until gRec_AHSIHTmp.Next() < 1;

                vlInt_CntSuccess := lInt_CntSuccess;
            end else
                vlInt_CntSuccess := -1;

            exit(true);
        end else begin
            lText_Err := 'Invalid Data. Please check: ';
            for lInt_Row := 1 to lListText_Err.Count do begin
                lText_Err += '\' + Format(lListText_Err.Get(lInt_Row));
            end;

            Message(lText_Err);
            exit(false);
        end;
    end;

    local procedure ImportPO(ivtSheetName: Text; iviRows: Integer; var ivlstErr: List of [Text]; var ivlstPO: List of [Text])
    var
        iRow: Integer;
        t1, t2, t3, tErr : Text;
        lRec_Vendor: Record Vendor;
        recCT: Record Contact;
        recSP: Record "Salesperson/Purchaser";
        recC: Record Customer;
        recSTA: Record "Ship-to Address";
        lRec_Location: Record Location;
    begin
        for iRow := 2 to iviRows do begin
            t1 := GetValueAtCell(iRow, 1);
            if t1 = '' then begin
                ivlstErr.Add(StrSubstNo('Sheet %1 - Line %2: Document No. can''t be empty.', ivtSheetName, iRow));
            end else begin
                t2 := GetValueAtCell(iRow, 2);
                if t2 = '' then begin
                    ivlstErr.Add(StrSubstNo('Sheet %1 - Line %2: Buy-from Vendor No. can''t be empty.', ivtSheetName, iRow));
                end else begin
                    lRec_Vendor.Reset();
                    lRec_Vendor.SetRange("No.", t2);
                    if lRec_Vendor.FindFirst() then begin
                        //Location
                        t3 := GetValueAtCell(iRow, 3);
                        if t3 = '' then begin
                            ivlstErr.Add(StrSubstNo('Sheet %1 - Line %2: Location Code can''t be empty.', ivtSheetName, iRow));
                        end else begin
                            lRec_Location.Reset();
                            lRec_Location.SetRange(Code, t3);
                            if lRec_Location.IsEmpty then begin
                                ivlstErr.Add(StrSubstNo('Sheet %1 - Line %2: Location Code %3 not found.', ivtSheetName, iRow, t3));
                            end;
                        end;
                    end else begin
                        ivlstErr.Add(StrSubstNo('Sheet %1 - Line %2: Buy-from Vendor No. %3 not found.', ivtSheetName, iRow, t2));
                    end;
                end;
            end;
        end;

        if ivlstErr.Count = 0 then begin
            for iRow := 2 to iviRows do begin
                t1 := GetValueAtCell(iRow, 1);
                t2 := GetValueAtCell(iRow, 2);
                t3 := GetValueAtCell(iRow, 3);

                gInt_LineNo += 1;

                gRec_AHSIHTmp.Init();
                gRec_AHSIHTmp."Entry No" := gInt_LineNo;
                gRec_AHSIHTmp."Text 1100" := t1;
                gRec_AHSIHTmp."Text 2100" := t2;
                gRec_AHSIHTmp."Text 3100" := t3;
                Evaluate(gRec_AHSIHTmp."Date 1", GetValueAtCell(iRow, 4));
                Evaluate(gRec_AHSIHTmp."Date 2", GetValueAtCell(iRow, 5));
                Evaluate(gRec_AHSIHTmp."Date 3", GetValueAtCell(iRow, 6));
                gRec_AHSIHTmp."Text 4100" := GetValueAtCell(iRow, 7);
                gRec_AHSIHTmp."Text 112000" := GetValueAtCell(iRow, 8);
                gRec_AHSIHTmp.Insert();

                if not ivlstPO.Contains(t1) then ivlstPO.Add(t1);
            end;
        end;
    end;

    local procedure ImportPOLine(ivtSheetName: Text; iviRows: Integer; var ivlstErr: List of [Text]; var ivlstPO: List of [Text])
    var
        iRow: Integer;
        t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, tErr : Text;
        lRec_Item: Record Item;
        lEnum_DeliveryType: Enum "AHS Delivery Type";
    begin
        for iRow := 2 to iviRows do begin
            // bValid := true;
            t1 := GetValueAtCell(iRow, 1);
            if t1 = '' then begin
                ivlstErr.Add(StrSubstNo('Sheet %1 - Line %2: Document No. can''t be empty.', ivtSheetName, iRow));
            end else begin
                t2 := GetValueAtCell(iRow, 2);
                if t2 = '' then begin
                    ivlstErr.Add(StrSubstNo('Sheet %1 - Line %2: Item No. can''t be empty.', ivtSheetName, iRow));
                end else begin
                    lRec_Item.Reset();
                    lRec_Item.SetRange("No.", t2);
                    if lRec_Item.IsEmpty then begin
                        ivlstErr.Add(StrSubstNo('Sheet %1 - Line %2: Item No. %3 not found.', ivtSheetName, iRow, t2));
                    end else begin
                        t7 := GetValueAtCell(iRow, 7);
                        if t7 = '' then begin
                            ivlstErr.Add(StrSubstNo('Sheet %1 - Line %2: AHS Type Of Delivery can''t be empty.', ivtSheetName, iRow));
                        end else begin
                            if not Evaluate(lEnum_DeliveryType, t7) then begin
                                ivlstErr.Add(StrSubstNo('Sheet %1 - Line %2: AHS Type Of Delivery %3 not found.', ivtSheetName, iRow, t2));
                            end;
                        end;
                    end;
                end;
            end;
        end;

        if ivlstErr.Count = 0 then begin
            for iRow := 2 to iviRows do begin
                t1 := GetValueAtCell(iRow, 1);

                gInt_LineNo += 1;

                gRec_AHSILTmp.Init();
                gRec_AHSILTmp."Entry No" := gInt_LineNo;
                gRec_AHSILTmp."Text 01100" := t1;
                gRec_AHSILTmp."Text 02100" := GetValueAtCell(iRow, 2);
                gRec_AHSILTmp."Text 03100" := GetValueAtCell(iRow, 3);
                Evaluate(gRec_AHSILTmp."Decimal 1", GetValueAtCell(iRow, 4));
                Evaluate(gRec_AHSILTmp."Decimal 2", GetValueAtCell(iRow, 5));
                Evaluate(gRec_AHSILTmp."Decimal 3", GetValueAtCell(iRow, 6));
                gRec_AHSILTmp."Text 04100" := GetValueAtCell(iRow, 7);
                gRec_AHSILTmp."Text 05100" := GetValueAtCell(iRow, 8);
                Evaluate(gRec_AHSILTmp."Date 1", GetValueAtCell(iRow, 9));
                gRec_AHSILTmp."Text 06100" := GetValueAtCell(iRow, 10);
                gRec_AHSILTmp.Insert();

                if not ivlstPO.Contains(t1) then ivlstPO.Add(t1);
            end;
        end;
    end;

    procedure GetNextPONumber(): Code[20]
    var
        NoSeriesMgt: Codeunit "No. Series";
        PurchSetup: Record "Purchases & Payables Setup";
        NextNo: Code[20];
    begin
        // Get Purchases & Payables Setup
        PurchSetup.Get();

        // Use the PO Number Series from setup
        NextNo := NoSeriesMgt.GetNextNo(PurchSetup."Order Nos.", WorkDate(), true);

        exit(NextNo);
    end;

    local procedure GetValueAtCell(ipInt_RowNo: Integer; ipInt_ColNo: Integer): Text
    begin
        gRec_ExcelBuffer.Reset();

        If gRec_ExcelBuffer.Get(ipInt_RowNo, ipInt_ColNo) then
            exit(gRec_ExcelBuffer."Cell Value as Text")
        else
            exit('');
    end;

    local procedure SelectFile(var ipInStream: InStream)
    var
        bUploadResult: Boolean;
        lText_FileName, lText_SheetName, lText_DialogCaption : Text;
    begin
        lText_DialogCaption := 'Select File to upload';
        bUploadResult := UploadIntoStream(lText_DialogCaption, '', '', lText_FileName, ipInStream);
        If lText_FileName <> '' then
            // lText_SheetName := recExcelBuffTmp.SelectSheetsNameStream(instrNVInStream)
            gRec_ExcelBuffer.GetSheetsNameListFromStream(ipInStream, gRec_NVBuffer)
        else
            Error('No Excel file found!');
    end;

    local procedure ExportExcel()
    var
        lText_FileName: Text;
        lRec_PH: Record "Purchase Header";
        lRec_PL: Record "Purchase Line";
        lListText_Header: List of [Text];
        lListText_Detail: List of [Text];
    begin
        lText_FileName := 'PO Template';

        ExportHeader(lListText_Header, lListText_Detail);

        gCU_AHSGP.InitExcel(lListText_Header);

        gCU_AHSGP.CreateSheetExcel(true, lText_FileName, lRec_PH.TableCaption);

        if lListText_Detail.Count <> 0 then begin
            gCU_AHSGP.AddSheetExcel(lListText_Detail, lText_FileName, lRec_PL.TableCaption);
        end;

        gCU_AHSGP.CreateExcel(lText_FileName);

        Message('Export Successful.');
    end;

    local procedure ExportHeader(var vpListText_Header: List of [Text]; var vpListText_Detail: List of [Text])
    var
    begin
        vpListText_Header.Add('Document No. (*)');
        vpListText_Header.Add('Buy-from Vendor No. (*)');
        vpListText_Header.Add('Location Code');
        vpListText_Header.Add('Order Date');
        vpListText_Header.Add('Posting Date');
        vpListText_Header.Add('Due Date');
        vpListText_Header.Add('Contract No');
        vpListText_Header.Add('AHS Notes');

        vpListText_Detail.Add('Document No. (*)');
        vpListText_Detail.Add('Item No. (*)');
        vpListText_Detail.Add('Description 2');
        vpListText_Detail.Add('Quantity (*)');
        vpListText_Detail.Add('Unit Cost (*)');
        vpListText_Detail.Add('AHS Delivery Vehicle Qty');
        vpListText_Detail.Add('AHS Type Of Delivery (*)');
        vpListText_Detail.Add('AHS Number Plate');
        vpListText_Detail.Add('Expected Receipt Date');
        vpListText_Detail.Add('Planning Ref');
    end;

    local procedure GetPurchaseDomestic()
    var
        Field: Record "Purchase Header";
        FieldRec: Record "Purchase Header";
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
        lRec_Ref: RecordRef;
        FieldReport: Report "AHS Purch. Order Domestic";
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
        FieldReport: Report "AHS Purch. Order Oversea";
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
        gCU_AHSGP: Codeunit "AHS General Process";
        gRec_ExcelBuffer: Record "Excel Buffer" temporary;
        gRec_NVBuffer: Record "Name/Value Buffer" temporary;
        gRec_AHSIHTmp: Record "AHS Import Header Tmp";
        gRec_AHSILTmp: Record "AHS Import Line Tmp";
        gInt_LineNo: Integer;
}