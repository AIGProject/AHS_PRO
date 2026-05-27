report 52022 "AHS Phieu Xuat Kho"
{
    Caption = 'AHS Phiếu Xuất Kho - R52022';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/R52022_AHSPhieuXuatKho.rdl';
    DataAccessIntent = ReadOnly;

    dataset
    {
        dataitem(Int; Integer)
        {
            DataItemTableView = sorting(Number);

            column(Number; Number) { }
            column(Text_Field_Copy; gText_Field_Copy) { }
            column(Text_Field_TitleComp; gText_Field_TitleComp) { }
            column(Text_Field_TitleRpt; gText_Field_TitleRpt) { }
            column(Text_Field_CompAddress; gText_Field_CompAddress) { }

            dataitem(SSH; "Sales Shipment Header")
            {
                DataItemTableView = sorting("No.");

                column(DocNo; "No.") { }
                column(SelltoCustomerName; "Sell-to Customer Name") { }
                column(Opt_Field_Search_SourceWH; Format(gOpt_Field_Search_SourceWH)) { }
                column(Text_Field_Search_Reason; gText_Field_Search_Reason) { }
                column(Text_Field_02; gText_Field_02) { }
                column(Text_Field_RepresentName; gText_Field_RepresentName) { }

                dataitem(SSL; "Sales Shipment Line")
                {
                    DataItemLink = "Document No." = field("No.");
                    DataItemLinkReference = SSH;
                    DataItemTableView = sorting("Document No.", "Line No.") where(Type = filter("Sales Line Type"::Item));

                    column(Carrier; GetCarrierInfo("AHS Carrier")) { }
                    column(Driver; "AHS Driver") { }
                    column(DriverPhoneNo; "AHS Driver Phone No") { }
                    column(NumberPlate; "AHS Number Plate") { }
                    column(No; "No.") { }
                    column(UOM; "Unit of Measure Code") { }
                    column(ActualQty; "Quantity") { }
                    column(Dec_Field_Qty; gDec_Field_Qty) { }
                    column(Description; gText_Field_Desc) { }
                    column(ContainerNo; gText_Field_ContainerNo) { }

                    trigger OnAfterGetRecord()
                    var
                        lRec_SL: Record "Sales Line";
                    begin
                        gDec_Field_Qty := 0;
                        lRec_SL.Reset();
                        lRec_SL.SetRange("Document Type", "Sales Document Type"::Order);
                        lRec_SL.SetRange("Document No.", "Order No.");
                        lRec_SL.SetRange("Line No.", "Line No.");
                        if lRec_SL.FindFirst() then gDec_Field_Qty := lRec_SL.Quantity;

                        gText_Field_ContainerNo := gCU_AHSGP.ConcatString("NWV AHS Container No", "AHS Trailer License Plate", '/');
                        if "AHS Packing Code" <> '' then
                            gText_Field_Desc := StrSubstNo('%1%2Đóng gói: %3', Description, gText_Crlf, "AHS Packing Code")
                        else
                            gText_Field_Desc := Description;
                    end;
                }

                trigger OnPreDataItem()
                begin
                    SetRange("No.", gText_Search_DocNo);
                end;
            }

            trigger OnAfterGetRecord()
            var
                lText_CopyName: Text;
            begin
                case Number of
                    1:
                        lText_CopyName := 'Kế toán';
                    2:
                        lText_CopyName := 'Thủ kho';
                    else
                        lText_CopyName := 'Lái xe';
                end;

                gText_Field_Copy := StrSubstNo('Liên %1: %2', Number, lText_CopyName);
            end;

            trigger OnPreDataItem()
            begin
                if gInt_Copy = 0 then SetRange(Number, 1, 3) else SetRange(Number, gInt_Copy, 3)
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
                    field(gText_Search_DocNo; gText_Search_DocNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Document No.';
                        Editable = false;
                    }
                }

                group("Infomation")
                {
                    field(gOpt_Search_Copy; gOpt_Search_Copy)
                    {
                        ApplicationArea = All;
                        Caption = 'Liên';

                        trigger OnValidate()
                        begin
                            case gOpt_Search_Copy of
                                gOpt_Search_Copy::"1":
                                    gInt_Copy := 1;
                                gOpt_Search_Copy::"2":
                                    gInt_Copy := 2;
                                gOpt_Search_Copy::"3":
                                    gInt_Copy := 3;
                                else
                                    gInt_Copy := 0;
                            end;
                        end;
                    }
                    field(gText_Field_Search_Reason; gText_Field_Search_Reason)
                    {
                        ApplicationArea = All;
                        Caption = 'Lý do xuất';
                    }
                    field(gOpt_Field_Search_SourceWH; gOpt_Field_Search_SourceWH)
                    {
                        ApplicationArea = All;
                        Caption = 'Xuất tại kho';
                    }
                    field(gText_Field_Search_Represent; gText_Field_Search_Represent)
                    {
                        ApplicationArea = All;
                        Caption = 'Người lập';
                        TableRelation = Employee."No." where("AHS Report Info" = const(true));

                        trigger OnValidate()
                        var
                            lRec_Employee: Record Employee;
                        begin
                            gText_Field_RepresentName := '';
                            if gText_Field_Search_Represent <> '' then begin
                                if lRec_Employee.Get(gText_Field_Search_Represent) then begin
                                    gText_Field_RepresentName := lRec_Employee."Search Name";
                                end;
                            end;
                        end;
                    }
                }
            }
        }

        trigger OnOpenPage()
        var
            lText_ObjID: Text;
            lRec_AHSReportTitle: Record "AHS Report Title";
            lRec_CI: Record "Company Information";
        begin
            gText_Crlf := gCU_TH.CRLFSeparator();
            gText_Field_TitleRpt := 'PHIẾU XUẤT KHO';
            gText_Field_Search_Reason := 'Xuất kho bán hàng';

            lText_ObjID := gCU_AHSGP.GetObjectID(CurrReport.ObjectId(false));
            lRec_AHSReportTitle.SetRange("Object ID", lText_ObjID);
            if lRec_AHSReportTitle.FindSet() then
                repeat
                    case lRec_AHSReportTitle.Title of
                        // 'T01':
                        //     gText_Field_01 := lRec_AHSReportTitle."Title Description";
                        'T02':
                            gText_Field_02 := lRec_AHSReportTitle."Title Description";
                    end;
                until lRec_AHSReportTitle.Next() < 1;

            if lRec_CI.FindFirst() then begin
                gText_Field_TitleComp := lRec_CI.Name;
                gText_Field_CompAddress := lRec_CI.Address;
            end;
        end;
    }

    local procedure GetCarrierInfo(ipText_Code: Text): Text
    var
        lRec_Carrier: Record "AHS Carrier";
    begin
        if ipText_Code <> '' then begin
            if lRec_Carrier.Get(ipText_Code) then
                exit(lRec_Carrier.Description);
        end;

        exit('');
    end;

    procedure SetParameters(ipText_DocNo: Text)
    begin
        gText_Search_DocNo := ipText_DocNo;
    end;

    var
        gOpt_Search_Copy: Option " ","1","2","3";
        gText_Search_DocNo: Text;
        gOpt_Field_Search_SourceWH: Option "Kho Glucose","Kho Tinh Bột Sắn","Kho Bã Sấy";
        gText_Field_Search_Reason: Text;
        gText_Field_Search_Represent: Text;
        gText_Field_TitleRpt: Text;
        gText_Field_TitleComp: Text;
        gText_Field_RepresentName: Text;
        gText_Field_CompAddress: Text;
        gText_Field_ContainerNo: Text;
        gText_Field_Desc: Text;
        // gText_Field_01: Text;
        gText_Field_02: Text;
        // gText_Field_03: Text;
        gText_Field_Copy: Text;
        gText_Crlf: Text[2];
        gInt_Copy: Integer;
        gDec_Field_Qty: Decimal;
        gCU_AHSGP: Codeunit "AHS General Process";
        gCU_TH: Codeunit "Type Helper";
}