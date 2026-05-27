page 52028 "AHS Ke Hoach San Xuat"
{
    Caption = 'AHS Kế Hoạch Sản Xuất - P52028';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "AHS Production Planning";
    DelayedInsert = true;


    layout
    {
        area(Content)
        {
            repeater(ListView)
            {
                field("Item No"; Rec."Item No")
                {
                    ToolTip = 'Specifies the value of the Item No field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                    DrillDown = false;
                }
                field("Year No"; Rec."Year No")
                {
                    ToolTip = 'Specifies the value of the Year No field.', Comment = '%';
                }
                field(Jan; Rec.Jan)
                {
                    ToolTip = 'Specifies the value of the Jan field.', Comment = '%';
                }
                field(Feb; Rec.Feb)
                {
                    ToolTip = 'Specifies the value of the Feb field.', Comment = '%';
                }
                field(Mar; Rec.Mar)
                {
                    ToolTip = 'Specifies the value of the Mar field.', Comment = '%';
                }
                field(Apr; Rec.Apr)
                {
                    ToolTip = 'Specifies the value of the Apr field.', Comment = '%';
                }
                field(May; Rec.May)
                {
                    ToolTip = 'Specifies the value of the May field.', Comment = '%';
                }
                field(Jun; Rec.Jun)
                {
                    ToolTip = 'Specifies the value of the Jun field.', Comment = '%';
                }
                field(Jul; Rec.Jul)
                {
                    ToolTip = 'Specifies the value of the Jul field.', Comment = '%';
                }
                field(Aug; Rec.Aug)
                {
                    ToolTip = 'Specifies the value of the Aug field.', Comment = '%';
                }
                field(Sep; Rec.Sep)
                {
                    ToolTip = 'Specifies the value of the Sep field.', Comment = '%';
                }
                field(Oct; Rec.Oct)
                {
                    ToolTip = 'Specifies the value of the Oct field.', Comment = '%';
                }
                field(Nov; Rec.Nov)
                {
                    ToolTip = 'Specifies the value of the Nov field.', Comment = '%';
                }
                field(Dec; Rec.Dec)
                {
                    ToolTip = 'Specifies the value of the Dec field.', Comment = '%';
                }
                field("Total Year"; Rec."Total Year")
                {
                    ToolTip = 'Specifies the value of the Total Year field.', Comment = '%';
                }
                field("Total Last Year"; Rec."Total Last Year")
                {
                    ToolTip = 'Specifies the value of the Total Last Year field.', Comment = '%';
                }
                field("Growth %"; Rec."Growth %")
                {
                    ToolTip = 'Specifies the value of the Growth % field.', Comment = '%';
                }
                field(Notes; Rec.Notes)
                {
                    ToolTip = 'Specifies the value of the Notes field.', Comment = '%';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Export Template Excel")
            {
                Caption = 'Export Template Excel';
                ApplicationArea = All;
                Image = Excel;
                Promoted = true;
                PromotedCategory = Process;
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
                Image = Excel;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    ImportExcel();
                end;
            }
        }
        area(Navigation)
        {
            action("Production Planning Formula")
            {
                Caption = 'Production Planning Formula';
                ApplicationArea = All;
                Image = Setup;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    Page.Run(Page::"AHS Prod Planning Formula");
                end;
            }
        }
    }

    local procedure ImportExcel()
    var
        lInStream: InStream;
        lInt_Rows: Integer;
        lInt_NewRows: Integer;
        lInt_UpdRows: Integer;
        lCU_TH: Codeunit "Type Helper";
        lText_Crlf: Text;
    begin
        SelectFile(lInStream);
        lInt_Rows := ProcessImport(lInStream, lInt_NewRows, lInt_UpdRows);

        if lInt_Rows <> -1 then begin
            lText_Crlf := lCU_TH.CRLFSeparator();
            Message(StrSubstNo('Total row processed: %1%2  - %3 new rows%4  - %5 updated rows', lInt_Rows, lText_Crlf
                                                                        , lInt_NewRows, lText_Crlf
                                                                        , lInt_UpdRows, lText_Crlf));
        end;
    end;

    local procedure ProcessImport(ipInStream: InStream; var vpInt_InsRows: Integer; var vpInt_UpdRows: Integer) opRT: Integer
    var
        lRec_AHSPP: Record "AHS Production Planning";
        lRec_I: Record Item;
        lText_SheetName, lText_Err : Text;
        lText_F1: Text;
        lInt_F2: Integer;
        lInt_Rows: Integer;
        lInt_Row: Integer;
        lListText_Err: List of [Text];
    begin
        gRec_ExcelBuffer.Reset();
        gRec_ExcelBuffer.DeleteAll();
        gRec_NVBuffer.Reset();
        if gRec_NVBuffer.FindSet() then
            repeat
                Clear(lText_SheetName);
                lText_SheetName := gRec_NVBuffer.Value;
                gRec_ExcelBuffer.OpenBookStream(ipInStream, lText_SheetName);
                gRec_ExcelBuffer.ReadSheet();

                lInt_Rows := 0;
                gRec_ExcelBuffer.Reset();
                if gRec_ExcelBuffer.FindLast() then lInt_Rows := gRec_ExcelBuffer."Row No.";

                for lInt_Row := 2 to lInt_Rows do begin
                    lText_F1 := GetValueAtCell(lInt_Row, 1);
                    if lText_F1 = '' then begin
                        lListText_Err.Add(StrSubstNo('Line %1: Item No. can''t be empty.', lInt_Row));
                    end else begin
                        if not lRec_I.Get(lText_F1) then begin
                            lListText_Err.Add(StrSubstNo('Line %1: Item No %2 not found.', lInt_Row, lText_F1));
                        end;
                    end;
                end;

                if lListText_Err.Count = 0 then begin
                    for lInt_Row := 2 to lInt_Rows do begin
                        lText_F1 := GetValueAtCell(lInt_Row, 1);
                        Evaluate(lInt_F2, GetValueAtCell(lInt_Row, 2));

                        lRec_AHSPP.Reset();
                        if lRec_AHSPP.Get(lText_F1, lInt_F2) then begin
                            Evaluate(lRec_AHSPP.Jan, GetValueAtCell(lInt_Row, 3));
                            Evaluate(lRec_AHSPP.Feb, GetValueAtCell(lInt_Row, 4));
                            Evaluate(lRec_AHSPP.Mar, GetValueAtCell(lInt_Row, 5));
                            Evaluate(lRec_AHSPP.Apr, GetValueAtCell(lInt_Row, 6));
                            Evaluate(lRec_AHSPP.May, GetValueAtCell(lInt_Row, 7));
                            Evaluate(lRec_AHSPP.Jun, GetValueAtCell(lInt_Row, 8));
                            Evaluate(lRec_AHSPP.Jul, GetValueAtCell(lInt_Row, 9));
                            Evaluate(lRec_AHSPP.Aug, GetValueAtCell(lInt_Row, 10));
                            Evaluate(lRec_AHSPP.Sep, GetValueAtCell(lInt_Row, 11));
                            Evaluate(lRec_AHSPP.Oct, GetValueAtCell(lInt_Row, 12));
                            Evaluate(lRec_AHSPP.Nov, GetValueAtCell(lInt_Row, 13));
                            Evaluate(lRec_AHSPP.Dec, GetValueAtCell(lInt_Row, 14));
                            lRec_AHSPP.Notes := GetValueAtCell(lInt_Row, 15);
                            lRec_AHSPP.Modify();

                            vpInt_UpdRows += 1;
                            opRT += 1;
                        end else begin
                            lRec_AHSPP.Init();
                            lRec_AHSPP."Item No" := lText_F1;
                            lRec_AHSPP."Year No" := lInt_F2;
                            Evaluate(lRec_AHSPP.Jan, GetValueAtCell(lInt_Row, 3));
                            Evaluate(lRec_AHSPP.Feb, GetValueAtCell(lInt_Row, 4));
                            Evaluate(lRec_AHSPP.Mar, GetValueAtCell(lInt_Row, 5));
                            Evaluate(lRec_AHSPP.Apr, GetValueAtCell(lInt_Row, 6));
                            Evaluate(lRec_AHSPP.May, GetValueAtCell(lInt_Row, 7));
                            Evaluate(lRec_AHSPP.Jun, GetValueAtCell(lInt_Row, 8));
                            Evaluate(lRec_AHSPP.Jul, GetValueAtCell(lInt_Row, 9));
                            Evaluate(lRec_AHSPP.Aug, GetValueAtCell(lInt_Row, 10));
                            Evaluate(lRec_AHSPP.Sep, GetValueAtCell(lInt_Row, 11));
                            Evaluate(lRec_AHSPP.Oct, GetValueAtCell(lInt_Row, 12));
                            Evaluate(lRec_AHSPP.Nov, GetValueAtCell(lInt_Row, 13));
                            Evaluate(lRec_AHSPP.Dec, GetValueAtCell(lInt_Row, 14));
                            lRec_AHSPP.Notes := GetValueAtCell(lInt_Row, 15);
                            lRec_AHSPP.Insert();

                            vpInt_InsRows += 1;
                            opRT += 1;
                        end;
                    end;
                end else begin
                    lText_Err := 'Invalid Data. Please check: ';
                    for lInt_Row := 1 to lListText_Err.Count do begin
                        lText_Err += '\' + Format(lListText_Err.Get(lInt_Row));
                    end;

                    Message(lText_Err);
                    exit(-1);
                end;
            until gRec_NVBuffer.Next() < 1;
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
        lListText_Header: List of [Text];
        lRec_AHSPP: Record "AHS Production Planning";
    begin
        lText_FileName := 'Production Planning Template';
        ExportHeader(lListText_Header);
        gCU_AHSGP.InitExcel(lListText_Header);
        gCU_AHSGP.CreateSheetExcel(true, lText_FileName, lRec_AHSPP.TableCaption);
        gCU_AHSGP.CreateExcel(lText_FileName);

        Message('Export Successful.');
    end;

    local procedure ExportHeader(var vpListText_Header: List of [Text])
    var
    begin
        vpListText_Header.Add('Item No (*)');
        vpListText_Header.Add('Year No (*)');
        vpListText_Header.Add('Jan');
        vpListText_Header.Add('Feb');
        vpListText_Header.Add('Mar');
        vpListText_Header.Add('Apr');
        vpListText_Header.Add('May');
        vpListText_Header.Add('Jun');
        vpListText_Header.Add('Jul');
        vpListText_Header.Add('Aug');
        vpListText_Header.Add('Sep');
        vpListText_Header.Add('Oct');
        vpListText_Header.Add('Nov');
        vpListText_Header.Add('Dec');
        vpListText_Header.Add('Notes');
    end;

    var
        gCU_AHSGP: Codeunit "AHS General Process";
        gRec_ExcelBuffer: Record "Excel Buffer" temporary;
        gRec_NVBuffer: Record "Name/Value Buffer" temporary;
}