report 52001 "AHS Bien Ban Giao Hang"
{
    ApplicationArea = All;
    Caption = 'AHS Biên Bản Giao Hàng - R52001';
    // UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/R52001_AHSBienBanGiaoHang.rdl';
    DataAccessIntent = ReadOnly;
    Permissions = tabledata Employee = R;

    dataset
    {
        dataitem(CompInfo; "Company Information")
        {
            DataItemTableView = sorting("Primary Key");

            column(CompanyName; Name) { }
            column(CompanyAddress; Address) { }
            column(CompanyPhone; "Phone No.") { }
            column(CompanyTeleFax; "Telex No.") { }
            column(VatRegNo; "VAT Registration No.") { }

            column(CompanyPic; Picture) { }
            column(TitleRpt; gText_Field_TitleRpt) { }
            column(Text_Field_RepresentTitle; gText_Field_RepresentTitle) { }
            column(Text_Field_RepresentTel; gText_Field_RepresentTel) { }
            column(Text_Field_RepresentName; gText_Field_RepresentName) { }

            dataitem(SSL; "Sales Shipment Line")
            {
                DataItemTableView = sorting("Document No.", "Line No.") where(Type = filter("Sales Line Type"::Item));

                column(AHSDriver; "AHS Driver") { }
                column(AHSDriverPhoneNo; "AHS Driver Phone No") { }
                column(AHSNumberPlate; "AHS Number Plate") { }
                column(ContainerNo; "NWV AHS Container No") { }
                column(SealNo; "NWV AHS Seal No.") { }
                column(AHSTrailerLicensePlate; "AHS Trailer License Plate") { }
                column(DocumentNo; "Document No.") { }
                column(OrderNo; "Order No.") { }
                column(No; "No.") { }
                column(Description; Description) { }
                column(AHSPackingCode; "AHS Packing Code") { }
                column(AHSPackingQty; "AHS Packing Qty") { }
                column(UOM; "Unit of Measure") { }
                column(Quantity; Quantity) { }

                dataitem(SSH; "Sales Shipment Header")
                {
                    DataItemLink = "No." = field("Document No.");
                    DataItemTableView = sorting("No.");

                    column(SelltoCustomerName; gText_Field_SellToCustomerName) { }
                    // column(SelltoAddress; "Sell-to Address") { }
                    column(ShiptoAddress; gText_Field_ShipToAddress) { }
                    column(ShiptoPhoneNo; gText_Field_SellToPhoneNo) { }
                    column(PostingDate; "Posting Date") { }

                    trigger OnAfterGetRecord()
                    var
                        lRec_SH: Record "Sales Header";
                        lRec_POL: Record "NWV AHS Port Of Loading";
                    begin
                        gText_Field_SellToCustomerName := "Sell-to Customer Name";
                        gText_Field_ShipToAddress := "Ship-to Address";
                        gText_Field_SellToPhoneNo := "Ship-to Phone No.";

                        lRec_SH.Reset();
                        lRec_SH.SetRange("No.", "Order No.");
                        if lRec_SH.FindFirst() then begin
                            if lRec_SH."AHS Receipt Partner" <> '' then begin
                                gText_Field_ShipToAddress := '';
                                if lRec_POL.Get(lRec_SH."AHS Receipt Partner") then begin
                                    gText_Field_SellToCustomerName := lRec_POL.Description;
                                    gText_Field_SellToPhoneNo := lRec_SH."AHS Receipt Contact Partner";
                                end;
                            end;
                        end;
                    end;
                }

                trigger OnPreDataItem()
                begin
                    SSL.SetFilter("Document No.", gText_Search_DocNo);
                end;
            }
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
                        Enabled = false;
                        // ShowMandatory = true;
                    }
                }
                group("Information")
                {
                    field(gText_Field_Search_Represent; gText_Field_Search_Represent)
                    {
                        ApplicationArea = All;
                        Caption = 'Người Đại Diện';
                        TableRelation = Employee."No." where("AHS Report Info" = const(true));

                        trigger OnValidate()
                        var
                            lRec_Employee: Record Employee;
                        begin
                            gText_Field_RepresentName := '';
                            gText_Field_RepresentTitle := '';
                            gText_Field_RepresentTel := '';
                            if gText_Field_Search_Represent <> '' then begin
                                if lRec_Employee.Get(gText_Field_Search_Represent) then begin
                                    gText_Field_RepresentName := lRec_Employee."Search Name";
                                    gText_Field_RepresentTitle := lRec_Employee."Job Title";
                                    gText_Field_RepresentTel := lRec_Employee."Phone No.";
                                end;
                            end;
                        end;
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            gText_Field_TitleRpt := 'BIÊN BẢN GIAO HÀNG';
        end;
    }

    procedure SetParameters(ipText_Doc: Text)
    begin
        gText_Search_DocNo := ipText_Doc;
    end;

    var
        gText_Field_ShipToAddress: Text;
        gText_Field_SellToCustomerName: Text;
        gText_Field_SellToPhoneNo: Text;
        gText_Search_DocNo: Text;
        gText_Field_Search_Represent: Text;
        gText_Field_RepresentName: Text;
        gText_Field_RepresentTitle: Text;
        gText_Field_RepresentTel: Text;
        gText_Field_TitleRpt: Text;
        gCU_AHSGP: Codeunit "AHS General Process";
}
