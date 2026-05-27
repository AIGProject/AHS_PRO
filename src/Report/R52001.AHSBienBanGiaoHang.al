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

            dataitem(SSH; "Sales Shipment Header")
            {
                DataItemTableView = sorting("No.");

                column(PostingDate; "Posting Date") { }
                column(PONo; gText_Field_PO) { }
                column(SelltoCustomerName; gText_Field_SellToCustomerName) { }
                column(ShiptoAddress; gText_Field_ShipToAddress) { }
                column(SelltoAddress; gText_Field_SellToAddress) { }
                column(Text_Field_Contact; gText_Field_Contact) { }

                dataitem(SSL; "Sales Shipment Line")
                {
                    DataItemLink = "Document No." = field("No.");
                    DataItemLinkReference = SSH;
                    DataItemTableView = sorting("Document No.", "Line No.") where(Type = filter("Sales Line Type"::Item));

                    column(Carrier; GetCarrierInfo("AHS Carrier")) { }
                    column(Driver; "AHS Driver") { }
                    column(DriverPhoneNo; "AHS Driver Phone No") { }
                    column(NumberPlate; "AHS Number Plate") { }
                    column(ContainerNo; "NWV AHS Container No") { }
                    column(SealNo; "NWV AHS Seal No.") { }
                    column(TrailerLicensePlate; "AHS Trailer License Plate") { }
                    column(DocumentNo; "Document No.") { }
                    column(OrderNo; "Order No.") { }
                    column(No; "No.") { }
                    column(Description; Description) { }
                    column(PackingCode; "AHS Packing Code") { }
                    column(PackingQty; "AHS Packing Qty") { }
                    column(UOM; "Unit of Measure") { }
                    column(Quantity; Quantity) { }
                }

                trigger OnAfterGetRecord()
                var
                    lRec_SH: Record "Sales Header";
                    lRec_POL: Record "NWV AHS Port Of Loading";
                    lRec_C: Record Customer;
                    lRec_CT: Record Contact;
                    lRec_EC: Record "NWV AHS End-Customer";
                begin
                    gText_Field_SellToCustomerName := "Sell-to Customer Name";
                    gText_Field_SellToAddress := "Sell-to Address";
                    gText_Field_ShipToAddress := "Ship-to Address";
                    gText_Field_Contact := '';
                    gText_Field_PO := '';

                    lRec_SH.Reset();
                    lRec_SH.SetRange("No.", "Order No.");
                    if lRec_SH.FindFirst() then begin
                        gText_Field_PO := lRec_SH."NWV AHS PO No.";

                        if lRec_SH."AHS Receipt Partner" <> '' then begin
                            gText_Field_SellToAddress := '';
                            gText_Field_ShipToAddress := '';
                            if lRec_POL.Get(lRec_SH."AHS Receipt Partner") then begin
                                gText_Field_SellToCustomerName := lRec_POL."AHS Description";
                                gText_Field_Contact := lRec_SH."AHS Receipt Contact Partner";
                            end;
                        end else begin
                            if lRec_SH."NWV AHS End-Customer No." <> '' then begin
                                lRec_EC.Reset();
                                if lRec_EC.Get(lRec_SH."NWV AHS End-Customer No.") then begin
                                    gText_Field_ShipToAddress := lRec_EC."Ship-to Address";
                                    gText_Field_Contact := gCU_AHSGP.ConcatString(lRec_EC."AHS Contact Name", lRec_EC."AHS Phone No", ' - ');
                                end;
                            end else begin
                                lRec_C.Reset();
                                if lRec_C.Get("Sell-to Customer No.") then begin
                                    lRec_CT.Reset();
                                    if lRec_CT.Get(lRec_C."Primary Contact No.") then
                                        gText_Field_Contact := gCU_AHSGP.ConcatString(lRec_CT."Name", lRec_CT."Phone No.", ' - ');
                                end;
                            end;
                        end;
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    SetFilter("No.", gText_Search_DocNo);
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

    procedure SetParameters(ipText_Doc: Text)
    begin
        gText_Search_DocNo := ipText_Doc;
    end;

    var
        gText_Field_Contact: Text;
        gText_Field_PO: Text;
        gText_Field_SellToAddress: Text;
        gText_Field_ShipToAddress: Text;
        gText_Field_SellToCustomerName: Text;
        // gText_Field_SellToPhoneNo: Text;
        gText_Search_DocNo: Text;
        gText_Field_Search_Represent: Text;
        gText_Field_RepresentName: Text;
        gText_Field_RepresentTitle: Text;
        gText_Field_RepresentTel: Text;
        gText_Field_TitleRpt: Text;
        gCU_AHSGP: Codeunit "AHS General Process";
}
