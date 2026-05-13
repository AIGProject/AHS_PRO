report 52021 "AHS Inv Iss Note Posted Multi"
{
    Caption = 'AHS Inv. Iss. Note Posted (Multi) - R52021';
    // UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/R52021_AHSInventIssNotePostedMulti.rdl';
    DataAccessIntent = ReadOnly;

    dataset
    {
        dataitem(SSH; "Sales Shipment Header")
        {
            DataItemTableView = sorting("No.");

            dataitem(SSL; "Sales Shipment Line")
            {
                DataItemLink = "Document No." = field("No.");
                DataItemTableView = sorting("Line No.") where(Quantity = filter('<> 0'));

                dataitem(ILE; "Item Ledger Entry")
                {
                    DataItemTableView = sorting("Entry No.") where("Entry Type" = filter('Sale'), "Document Type" = filter('Sales Shipment'));
                    DataItemLink = "Document No." = field("Document No."), "Document Line No." = field("Line No.");
                    DataItemLinkReference = SSL;

                    trigger OnAfterGetRecord()
                    var
                        lRec_LNI: Record "Lot No. Information";
                        lRec_Loc: Record Location;
                    begin
                        AHSIINTmp.Reset();
                        // AHSIINTmp.SetRange("PO_No", SSH."NWV AHS PO No.");
                        AHSIINTmp.SetRange("Item_No", ILE."Item No.");
                        AHSIINTmp.SetRange("Lot_No", ILE."Lot No.");
                        AHSIINTmp.SetRange(UOM, ILE."Unit of Measure Code");
                        if AHSIINTmp.FindFirst() then begin
                            AHSIINTmp.Quantity += ILE.Quantity;
                            AHSIINTmp."Quantity CTN" := SSL."AHS Packing Qty";

                            // tPONum := AHSIINTmp."PO_Number";
                            // if not tPONum.Contains(SSH."NWV AHS PO No.") then begin
                            //     tPONum += ', ' + SSH."NWV AHS PO No.";
                            // end;
                            // AHSIINTmp."PO_Number" := tPONum;

                            AHSIINTmp.Modify();
                        end else begin
                            AHSIINTmp.Init();
                            AHSIINTmp.SO_Number := SSH."Order No.";
                            // AHSIINTmp.PO_No := SSH."NWV AHS PO No.";
                            AHSIINTmp.PO_No := gRec_SH."NWV AHS Sales Contract";
                            AHSIINTmp.Item_No := ILE."Item No.";
                            AHSIINTmp.Lot_No := ILE."Lot No.";
                            AHSIINTmp.UOM := ILE."Unit of Measure Code";
                            AHSIINTmp."Item_Name" := ILE.Description;
                            AHSIINTmp.Quantity := ILE.Quantity;
                            AHSIINTmp."Quantity CTN" := SSL."AHS Packing Qty";
                            AHSIINTmp."Cust_Name" := SSH."NWV Sell-to Vietnamese Name";
                            AHSIINTmp."Driver" := SSL."AHS Driver";
                            AHSIINTmp."Plate_No" := SSL."AHS Number Plate";
                            AHSIINTmp."Ship_To_Address" := SSH."Ship-to Address" + ' ' + SSH."Ship-to Address 2";
                            AHSIINTmp."Contact" := SSH."Ship-to Contact";
                            // AHSIINTmp."Container_No" := SSH."NWV AHS Container No";
                            AHSIINTmp."Ship_To_Phone" := SSH."Ship-to Phone No.";
                            if tfPSS = '' then tfPSS := ILE."Document No.";
                            // AHSIINTmp."PO_Number" := SSH."NWV AHS PO No.";
                            AHSIINTmp."PO_Number" := gRec_SH."NWV AHS Sales Contract";
                            // AHSIINTmp."Seal_No" := SSH."NWV AHS Seal No.";

                            lRec_LNI.Reset();
                            lRec_LNI.SetRange("Lot No.", ILE."Lot No.");
                            lRec_LNI.SetRange("Item No.", ILE."Item No.");
                            if lRec_LNI.FindFirst() then begin
                                AHSIINTmp."Manufacturing Date" := lRec_LNI."NWVQC Manufacturing Date";
                            end;

                            AHSIINTmp."Location Code" := ILE."Location Code";

                            lRec_Loc.Reset();
                            if lRec_Loc.Get(ILE."Location Code") then AHSIINTmp."Location Name" := lRec_Loc.Name;

                            AHSIINTmp.Insert();
                        end;
                    end;
                }
            }

            trigger OnAfterGetRecord()
            begin
                Clear(gRec_SH);
                if SSH."Order No." <> '' then
                    gRec_SH.Get("Sales Document Type"::Order, SSH."Order No.");
            end;

            trigger OnPreDataItem()
            begin
                if (tsDocNo <> '') and (dsFD <> 0D) then begin
                    SSH.SetRange("No.", tsDocNo);
                    SSH.SetRange("Posting Date", dsFD);
                end else
                    CurrReport.Break();
            end;
        }

        dataitem(CompInfo; "Company Information")
        {
            DataItemTableView = sorting("Primary Key");

            column(CompanyName; Name) { }
            column(CompanyAddress; Address) { }
            column(CompanyAddress2; "Address 2") { }
            column(CompanyPhone; "Phone No.") { }
            column(CompanyTeleFax; "Telex No.") { }
            column(VatRegNo; "VAT Registration No.") { }

            column(CompanyPic; Picture) { }

            dataitem(AHSIINTmp; "AHS Inv Iss Note Tmp")
            {
                DataItemTableView = sorting(PO_No, Item_No, Lot_No);
                // UseTemporary = true;

                column(CustName; Cust_Name) { }
                column(SO_Number; SO_Number) { }
                column(Driver; Driver) { }
                column(PlateNo; Plate_No) { }
                column(ShipToAddr; Ship_To_Address) { }
                column(Contact; Contact) { }
                column(ContainerNo; Container_No) { }
                column(ShipToPhone; Ship_To_Phone) { }
                column(Notes; Notes) { }
                column(SealNo; Seal_No) { }
                column(ItemNo; Item_No) { }
                column(ItemName; Item_Name) { }
                column(UOM; UOM) { }
                column(Qty; -Quantity) { }
                column(QuantityCTN; "Quantity CTN") { }
                column(ManufacturingDate; "Manufacturing Date") { }
                column(PostingDate; dsFD) { }
                column(PSS; tfPSS) { }
                column(PONum; tfPONum) { }
                column(LocationCode; "Location Code") { }
                column(LocationName; "Location Name") { }
                column(NguoiNhan_Parm; tsNguoiNhan) { }
                column(NguoiLap_Parm; tsNguoiLap) { }
                column(ThuKho_Parm; tsThuKho) { }
                column(KhoVan_Parm; tsKhoVan) { }

                trigger OnAfterGetRecord()
                begin
                    tfPONum := AHSIINTmp.PO_Number;
                    tfPONum := tfPONum.Replace('PO:', '');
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
                    field(tsDocNo; tsDocNo)
                    {
                        ApplicationArea = All;
                        Caption = 'PSS No.';
                        ShowMandatory = true;
                    }

                    field(dsFD; dsFD)
                    {
                        ApplicationArea = All;
                        Caption = 'Posting Date';
                        ShowMandatory = true;
                    }
                }

                group("Infomation")
                {
                    field(tsNguoiNhan; tsNguoiNhan)
                    {
                        ApplicationArea = All;
                        Caption = 'Người Nhận';
                    }
                    field(tsNguoiLap; tsNguoiLap)
                    {
                        ApplicationArea = All;
                        Caption = 'Người Lập';
                    }
                    field(tsThuKho; tsThuKho)
                    {
                        ApplicationArea = All;
                        Caption = 'Thủ Kho';
                    }
                    field(tsKhoVan; tsKhoVan)
                    {
                        ApplicationArea = All;
                        Caption = 'Kho Vận';
                    }
                }
            }
        }

        // trigger OnOpenPage()
        // begin
        //     dsFD := Today();
        // end;
    }

    procedure SetParameters(ivtParm: Text; ivdParm: Date)
    begin
        tsDocNo := ivtParm;
        dsFD := ivdParm;
    end;

    var
        tsDocNo: Text[20];
        tsNguoiNhan: Text[50];
        tsNguoiLap: Text[50];
        tsThuKho: Text[50];
        tsKhoVan: Text[50];
        dsFD: Date;
        tfInv, tfLot, tfPSS : Text;
        tfSONum: Text;
        tfPONum: Text;
        cuAHSGP: Codeunit "AHS General Process";
        iEntryNo: Integer;
        gRec_SH: Record "Sales Header";
}