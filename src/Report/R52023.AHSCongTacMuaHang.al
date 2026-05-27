report 52023 "AHS Cong Tac Mua Hang"
{
    Caption = 'AHS Công Tác Mua Hàng - R52023';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/R52023_AHSCongTacMuaHang.rdl';
    DataAccessIntent = ReadOnly;

    dataset
    {
        dataitem(Int; Integer)
        {
            DataItemTableView = sorting(Number);

            column(Text_Field_TitleRpt; gText_Field_TitleRpt) { }
            column(Text_Field_Item; gText_Field_Item) { }
            column(Text_Field_ItemDesc; gText_Field_ItemDesc) { }
            column(Text_Field_UOM; gText_Field_UOM) { }
            column(Text_Field_Search_Desc1; gText_Field_Search_Desc1) { }
            column(Text_Field_Search_Desc2; gText_Field_Search_Desc2) { }
            column(Text_Field_Search_Desc3; gText_Field_Search_Desc3) { }
            column(Text_Field_Search_Desc4; gText_Field_Search_Desc4) { }
            column(Text_Field_Search_Represent; gText_Field_Search_Represent) { }
            column(Dec_Field_YearPlanning; gDec_Field_YearPlanning) { }
            column(Dec_Field_MonthPlanning; gDec_Field_MonthPlanning) { }
            column(Dec_Field_Actual; gDec_Field_Actual) { }
            column(Dec_Field_Accumulated; gDec_Field_Accumulated) { }
            column(Dec_Field_Grow; gDec_Field_Grow) { }
            column(Dec_Field_NextMonthPlanning; gDec_Field_NextMonthPlanning) { }
            column(Date_Field_Search_F; gDate_Field_Search_F) { }
            column(Date_Field_Search_T; gDate_Field_Search_T) { }

            trigger OnPreDataItem()
            begin
                gQue_PIL.SetRange(PostingDate_Filter, gDate_Field_Search_F, gDate_Field_Search_T);
                gQue_PIL.Open();
            end;

            trigger OnAfterGetRecord()
            var
                lRec_PP: Record "AHS Production Planning";
                lRec_PP_1: Record "AHS Production Planning";
                lRec_PPF: Record "AHS Prod Planning Formula";
                lRec_PPF_1: Record "AHS Prod Planning Formula";
                lDec_Value: Decimal;
                lDec_ValueNext: Decimal;
                lEnum_Operator: Enum "AHS Operator";
            begin
                if not gQue_PIL.Read() then
                    CurrReport.Break();

                gText_Field_Item := gQue_PIL.ItemNo;
                gText_Field_ItemDesc := gQue_PIL.ItemDesc;
                gText_Field_UOM := gQue_PIL.UOM;
                gDec_Field_Actual := gQue_PIL.Quantity;

                gDec_Field_MonthPlanning := 0;
                gDec_Field_YearPlanning := 0;
                lRec_PP.SetRange("Item No", gText_Field_Item);
                lRec_PP.SetRange("Year No", gInt_Field_SearchYear);
                if lRec_PP.FindFirst() then begin
                    case gInt_Field_SearchMonth of
                        1:
                            begin
                                lDec_Value := lRec_PP."Jan";
                                lDec_ValueNext := lRec_PP."Feb";
                            end;
                        2:
                            begin
                                lDec_Value := lRec_PP."Feb";
                                lDec_ValueNext := lRec_PP."Mar";
                            end;
                        3:
                            begin
                                lDec_Value := lRec_PP."Mar";
                                lDec_ValueNext := lRec_PP."Apr";
                            end;
                        4:
                            begin
                                lDec_Value := lRec_PP."Apr";
                                lDec_ValueNext := lRec_PP."May";
                            end;
                        5:
                            begin
                                lDec_Value := lRec_PP."May";
                                lDec_ValueNext := lRec_PP."Jun";
                            end;
                        6:
                            begin
                                lDec_Value := lRec_PP."Jun";
                                lDec_ValueNext := lRec_PP."Jul";
                            end;
                        7:
                            begin
                                lDec_Value := lRec_PP."Jul";
                                lDec_ValueNext := lRec_PP."Aug";
                            end;
                        8:
                            begin
                                lDec_Value := lRec_PP."Aug";
                                lDec_ValueNext := lRec_PP."Sep";
                            end;
                        9:
                            begin
                                lDec_Value := lRec_PP."Sep";
                                lDec_ValueNext := lRec_PP."Oct";
                            end;
                        10:
                            begin
                                lDec_Value := lRec_PP."Oct";
                                lDec_ValueNext := lRec_PP."Nov";
                            end;
                        11:
                            begin
                                lDec_Value := lRec_PP."Nov";
                                lDec_ValueNext := lRec_PP."Dec";
                            end;
                        12:
                            begin
                                lDec_Value := lRec_PP."Dec";

                                lRec_PP_1.Reset();
                                lRec_PP_1.SetRange("Item No", gText_Field_Item);
                                lRec_PP_1.SetRange("Year No", gInt_Field_SearchYear + 1);
                                if lRec_PP_1.FindFirst() then begin
                                    lDec_ValueNext := lRec_PP_1."Jan";
                                end;
                            end;
                    end;

                    lRec_PPF.SetCurrentKey("Starting Date");
                    lRec_PPF.Ascending(false);
                    lRec_PPF.SetFilter("Starting Date", '<= %1', gDate_Field_Search_F);
                    if lRec_PPF.FindFirst() then begin
                        case lRec_PPF.Operator of
                            lEnum_Operator::Addition:
                                begin
                                    if lRec_PPF."Applied Value" <> 0 then begin
                                        lDec_Value += lRec_PPF."Applied Value";
                                    end else begin
                                        if lRec_PPF."Applied Value %" <> 0 then begin
                                            lDec_Value += lDec_Value * gCU_AHSGP.Divider(lRec_PPF."Applied Value", 100);
                                        end;
                                    end;
                                end;
                            lEnum_Operator::Subtraction:
                                begin
                                    if lRec_PPF."Applied Value" <> 0 then begin
                                        lDec_Value -= lRec_PPF."Applied Value";
                                    end else begin
                                        if lRec_PPF."Applied Value %" <> 0 then begin
                                            lDec_Value -= lDec_Value * gCU_AHSGP.Divider(lRec_PPF."Applied Value", 100);
                                        end;
                                    end;
                                end;
                            lEnum_Operator::Multiplication:
                                begin
                                    if lRec_PPF."Applied Value" <> 0 then begin
                                        lDec_Value := lDec_Value * lRec_PPF."Applied Value";
                                    end;
                                end;
                            lEnum_Operator::Division:
                                begin
                                    if lRec_PPF."Applied Value" <> 0 then begin
                                        lDec_Value := gCU_AHSGP.Divider(lDec_Value, lRec_PPF."Applied Value");
                                    end;
                                end;
                        end;
                    end;

                    lRec_PPF_1.SetCurrentKey("Starting Date");
                    lRec_PPF_1.Ascending(false);
                    lRec_PPF_1.SetFilter("Starting Date", '<= %1', gDate_Field_Search_T + 1);
                    if lRec_PPF_1.FindFirst() then begin
                        case lRec_PPF_1.Operator of
                            lEnum_Operator::Addition:
                                begin
                                    if lRec_PPF_1."Applied Value" <> 0 then begin
                                        lDec_ValueNext += lRec_PPF_1."Applied Value";
                                    end else begin
                                        if lRec_PPF_1."Applied Value %" <> 0 then begin
                                            lDec_ValueNext += lDec_ValueNext * gCU_AHSGP.Divider(lRec_PPF_1."Applied Value", 100);
                                        end;
                                    end;
                                end;
                            lEnum_Operator::Subtraction:
                                begin
                                    if lRec_PPF_1."Applied Value" <> 0 then begin
                                        lDec_ValueNext -= lRec_PPF_1."Applied Value";
                                    end else begin
                                        if lRec_PPF_1."Applied Value %" <> 0 then begin
                                            lDec_ValueNext -= lDec_ValueNext * gCU_AHSGP.Divider(lRec_PPF_1."Applied Value", 100);
                                        end;
                                    end;
                                end;
                            lEnum_Operator::Multiplication:
                                begin
                                    if lRec_PPF_1."Applied Value" <> 0 then begin
                                        lDec_ValueNext := lDec_ValueNext * lRec_PPF_1."Applied Value";
                                    end;
                                end;
                            lEnum_Operator::Division:
                                begin
                                    if lRec_PPF_1."Applied Value" <> 0 then begin
                                        lDec_ValueNext := gCU_AHSGP.Divider(lDec_ValueNext, lRec_PPF_1."Applied Value");
                                    end;
                                end;
                        end;
                    end;

                    gDec_Field_MonthPlanning := lDec_Value;
                    gDec_Field_YearPlanning := lRec_PP."Total Year";
                    gDec_Field_NextMonthPlanning := lDec_ValueNext;

                    gDec_Field_Accumulated := 0;
                    gQue_PIL_1.SetRange(PostingDate_Filter, gDate_AccumulatedF, gDate_AccumulatedT);
                    gQue_PIL_1.SetRange(ItemNo_Filter, gText_Field_Item);
                    gQue_PIL_1.SetRange(UOM_Filter, gText_Field_UOM);
                    gQue_PIL_1.Open();
                    if gQue_PIL_1.Read() then begin
                        gDec_Field_Accumulated := gQue_PIL_1.Quantity;
                    end;
                    gQue_PIL_1.Close();

                    gDec_Field_Grow := gCU_AHSGP.Divider(gDec_Field_Accumulated, gDec_Field_YearPlanning);
                end;
            end;

            trigger OnPostDataItem()
            begin
                gQue_PIL.Close();
            end;
        }
    }

    requestpage
    {
        // SaveValues = true;

        layout
        {
            area(Content)
            {
                group("Filter")
                {
                    field(gDate_Field_Search_F; gDate_Field_Search_F)
                    {
                        ApplicationArea = All;
                        Caption = 'Posting Date From';

                        trigger OnValidate()
                        begin
                            if gDate_Field_Search_F <> 0D then begin
                                gDate_Field_Search_T := CalcDate('<CM>', gDate_Field_Search_F);
                                gInt_Field_SearchYear := Date2DMY(gDate_Field_Search_T, 3);
                                gInt_Field_SearchMonth := Date2DMY(gDate_Field_Search_T, 2);
                                gDate_AccumulatedF := DMY2Date(1, 1, gInt_Field_SearchYear);
                                gDate_AccumulatedT := gDate_Field_Search_T;
                                // gDate_Next := CalcDate('<+1D>', gDate_Field_Search_T);
                                // gInt_NextYear := Date2DMY(gDate_Next, 3);
                                // gInt_NextMonth := Date2DMY(gDate_Next, 2);
                            end;
                        end;
                    }
                    field(gDate_Field_Search_T; gDate_Field_Search_T)
                    {
                        ApplicationArea = All;
                        Caption = 'Posting Date To';
                        Editable = false;
                    }
                }
                group(Information)
                {
                    field(gText_Field_Search_Desc1; gText_Field_Search_Desc1)
                    {
                        ApplicationArea = All;
                        Caption = 'Description 1';
                        Multiline = true;
                    }
                    field(gText_Field_Search_Desc2; gText_Field_Search_Desc2)
                    {
                        ApplicationArea = All;
                        Caption = 'Description 2';
                        Multiline = true;
                    }
                    field(gText_Field_Search_Desc3; gText_Field_Search_Desc3)
                    {
                        ApplicationArea = All;
                        Caption = 'Description 3';
                        Multiline = true;
                    }
                    field(gText_Field_Search_Desc4; gText_Field_Search_Desc4)
                    {
                        ApplicationArea = All;
                        Caption = 'Description 4';
                        Multiline = true;
                    }
                    field(gText_Field_Search_Represent; gText_Field_Search_Represent)
                    {
                        ApplicationArea = All;
                        Caption = 'Người lập';
                    }
                }
            }
        }

        trigger OnOpenPage()
        var
            lRec_AHSReportTitle: Record "AHS Report Title";
            lText_ObjID: Text;
            lText_1: Text;
            lText_2: Text;
            lText_3: Text;
            lText_4: Text;
            lText_5: Text;
        begin
            gText_Crlf := gCU_TH.CRLFSeparator();
            if gDate_Field_Search_F = 0D then begin
                gDate_Field_Search_F := Today;
                gDate_Field_Search_T := CalcDate('<CM>', gDate_Field_Search_F);
                gInt_Field_SearchYear := Date2DMY(gDate_Field_Search_T, 3);
                gInt_Field_SearchMonth := Date2DMY(gDate_Field_Search_T, 2);
                gDate_AccumulatedF := DMY2Date(1, 1, gInt_Field_SearchYear);
                gDate_AccumulatedT := gDate_Field_Search_T;
                // gDate_Next := CalcDate('<+1D>', gDate_Field_Search_T);
                // gInt_NextYear := Date2DMY(gDate_Next, 3);
                // gInt_NextMonth := Date2DMY(gDate_Next, 2);
            end else begin
                gInt_Field_SearchYear := Date2DMY(gDate_Field_Search_T, 3);
                gInt_Field_SearchMonth := Date2DMY(gDate_Field_Search_T, 2);
                gDate_AccumulatedF := DMY2Date(1, 1, gInt_Field_SearchYear);
                gDate_AccumulatedT := gDate_Field_Search_T;
            end;

            if gText_Field_Search_Desc1 = '' then
                gText_Field_Search_Desc1 := ' - Tháng giáp tết nguyên đán nhìn chung tình hình thị trường có dấu hiệu tăng giá với một số mặt hàng';

            if gText_Field_Search_Desc2 = '' then begin
                lText_1 := ' - So với cùng kỳ các năm trước tình hình thu mua sắn củ gặp nhiều khó khăn.';
                lText_2 := 'Người dân các cùng ở xa vào vụ hái Đot nên ảnh hưởng đến công tác thu hoạch sắn củ, chủ yêu là thu mua một vùng.';
                lText_3 := 'Giá dầu ra tinh bột thị trường Trung';
                lText_4 := ' - Với tình hình thu mua sắn cũ gặp nhiều khó khăn, ban lãnh đạo AHS đã chủ động cho thu mua sắn lát để đảm bảo sản xuất';
                lText_5 := ' - Trong tháng để phù hợp với tình hình sản xuất kinh doanh có phát sinh mua thêm tinh bột sắn ngoài và bột ướt';
                gText_Field_Search_Desc2 := StrSubstNo('%1%2%3%4%5%6%7', lText_1, lText_2, lText_3
                                                                    , gText_Crlf, lText_4
                                                                    , gText_Crlf, lText_5);
            end;

            if gText_Field_Search_Desc3 = '' then begin
                lText_1 := ' - Thực hiện mua hàng theo yêu cầu của các Phòng, Ban và các Nhà máy sản xuất';
                lText_2 := ' - Đáp ứng kịp thời phục vụ yêu cầu sản xuất';
                gText_Field_Search_Desc3 := StrSubstNo('%1%2%3', lText_1, gText_Crlf, lText_2);
            end;

            if gText_Field_Search_Desc4 = '' then begin
                lText_1 := ' - Tiếp tục thu mua sắn củ tươi theo kế hoạch để đáp ứng nhu cầu sản xuất';
                lText_2 := ' - Bám thị trường và xem xét giá sắn lát để đẩy mạnh thu mua kịp thời đảm bảo phục vụ sản xuất tinh bột';
                lText_3 := ' - Xem xét và cân đối có thể sẽ tiếp tục mua ngoài vào tinh bột sắn và bột ướt';
                lText_4 := ' - Thực hiện mua hàng vật tư tiêu hao, sửa chữa và dự phòng theo yêu cầu của các Bộ phận để đảm bảo phục vụ sản xuất.';
                gText_Field_Search_Desc4 := StrSubstNo('%1%2%3%4%5%6%7', lText_1
                                                                    , gText_Crlf, lText_2
                                                                    , gText_Crlf, lText_3
                                                                    , gText_Crlf, lText_4);

                lText_ObjID := gCU_AHSGP.GetObjectID(CurrReport.ObjectId(false));
                lRec_AHSReportTitle.SetRange("Object ID", lText_ObjID);
                if lRec_AHSReportTitle.FindSet() then
                    repeat
                        case lRec_AHSReportTitle.Title of
                            'T01':
                                gText_Field_Search_Represent := lRec_AHSReportTitle."Title Description";
                        end;
                    until lRec_AHSReportTitle.Next() < 1;
            end;
        end;
    }

    trigger OnPreReport()
    begin
        gText_Field_TitleRpt := 'BÁO CÁO CÔNG TÁC MUA HÀNG';
        if gDate_Field_Search_F = 0D then Error('Please Enter Posting Date From');
    end;

    var
        gQue_PIL: Query "AHS Purch. Inv. Line Query";
        gQue_PIL_1: Query "AHS Purch. Inv. Line Query";
        gDate_AccumulatedF: Date;
        gDate_AccumulatedT: Date;
        gDate_Field_Search_F: Date;
        gDate_Field_Search_T: Date;
        gText_Field_Item: Text;
        gText_Field_ItemDesc: Text;
        gText_Field_Search_Desc1: Text;
        gText_Field_Search_Desc2: Text;
        gText_Field_Search_Desc3: Text;
        gText_Field_Search_Desc4: Text;
        gText_Field_Search_Represent: Text;
        gText_Field_TitleRpt: Text;
        gText_Field_UOM: Text;
        gText_Crlf: Text;
        // gInt_NextMonth: Integer;
        // gInt_NextYear: Integer;
        gInt_Field_SearchMonth: Integer;
        gInt_Field_SearchYear: Integer;
        gDec_Field_Accumulated: Decimal;
        gDec_Field_Actual: Decimal;
        gDec_Field_Grow: Decimal;
        gDec_Field_MonthPlanning: Decimal;
        gDec_Field_NextMonthPlanning: Decimal;
        gDec_Field_YearPlanning: Decimal;
        // gDate_Next: Date;
        gCU_AHSGP: Codeunit "AHS General Process";
        gCU_TH: Codeunit "Type Helper";
}