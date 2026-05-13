report 52067 "AHS COA Form"
{
    ApplicationArea = All;
    Caption = 'AHS COA Form - R52067';
    // UsageCategory = ReportsAndAnalysis;
    // DefaultLayout = RDLC;
    // RDLCLayout = 'src/layout/R52067.AHSCOAFormMicroorganisms.rdl';
    DefaultRenderingLayout = "AHS COA Form - Without Microorganisms";
    DataAccessIntent = ReadOnly;

    dataset
    {
        dataitem(CompInfo; "Company Information")
        {
            DataItemTableView = sorting("Primary Key");

            column(CompanyName; Name) { }
            column(CompanyAddress; Address + "Address 2" <> '' ? ', ' + "Address 2" : '') { }
            column(CompanyPic; Picture) { }
            column(CompPicGroupHeader; "AHS Picutre Group Header") { }
            column(CompPicGroupFooter; "AHS Picutre Group Footer") { }
            column(TitleRpt; gText_Field_TitleRpt) { }
            column(Field_01; gText_Field_01) { }
            column(Field_02; gText_Field_02) { }
            column(Field_03; gText_Field_03) { }
            column(Field_04; gText_Field_04) { }

            dataitem(NWVQCOH; "NWVQC Order Header")
            {
                DataItemTableView = sorting("No.");

                column(ItemNo; "Item No.") { }
                column(Description; Description) { }
                column(LotNo; "Lot No.") { }
                column(Quantity; Quantity) { }
                column(ExpirationDate; gDate_Field_ExpirationDate) { }
                column(ManufacturingDate; gDate_Field_ManufacturingDate) { }

                dataitem(NWVQCOL; "NWVQC Order Line")
                {
                    DataItemLink = "Document No." = field("No.");
                    DataItemTableView = sorting("Document No.", "Line No.") where("QC Target Type" = const("NWVQC QC Target Type"::Standard));

                    column(QCTargetName; "QC Target Name") { }
                    column(RequestResult; "Request Result") { }
                    column(UOM; "Unit of Measure") { }
                    column(ActualValue; "Actual Numberic Value") { }
                }

                trigger OnAfterGetRecord()
                var
                    lRec_LNI: Record "Lot No. Information";
                begin
                    Clear(gDate_Field_ExpirationDate);
                    lRec_LNI.SetRange("Item No.", NWVQCOH."Item No.");
                    lRec_LNI.SetRange("Lot No.", NWVQCOH."Lot No.");
                    if lRec_LNI.FindFirst() then begin
                        gDate_Field_ExpirationDate := lRec_LNI."NWVQC Expiration Date";
                        gDate_Field_ManufacturingDate := lRec_LNI."NWVQC Manufacturing Date";
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    if gText_Search_DocNo <> '' then begin
                        SetRange("No.", gText_Search_DocNo);
                    end else
                        CurrReport.Break();
                end;
            }
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Filter)
                {
                    field(gText_Search_DocNo; gText_Search_DocNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Document No';
                        NotBlank = true;
                        ShowMandatory = true;
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            gText_Field_TitleRpt := 'CERTIFICATE OF ANALYSIS';
        end;
    }

    rendering
    {
        layout("AHS COA Form - Without Microorganisms")
        {
            Type = RDLC;
            LayoutFile = './src/layout/R52067_AHSCOAFormWithoutMicroorganisms.rdl';
        }
        layout("AHS COA Form - Microorganisms")
        {
            Type = RDLC;
            LayoutFile = './src/layout/R52067_AHSCOAFormMicroorganisms.rdl';
        }
    }

    trigger OnPreReport()
    var
        lText_ObjID: Text;
        lListText_Title: List of [Text];
        lInt_Cnt: Integer;
        lText_Title: Text;
        lRec_AHSReportTitle: Record "AHS Report Title";
    begin
        lText_ObjID := gCU_AHSGP.GetObjectID(CurrReport.ObjectId(false));

        lRec_AHSReportTitle.SetRange("Object ID", lText_ObjID);
        if lRec_AHSReportTitle.FindSet() then
            repeat
                case lRec_AHSReportTitle.Title of
                    'T01':
                        gText_Field_01 := lRec_AHSReportTitle."Title Description";
                    'T02':
                        gText_Field_02 := lRec_AHSReportTitle."Title Description";
                    'T03':
                        gText_Field_03 := lRec_AHSReportTitle."Title Description";
                    'T04':
                        gText_Field_04 := lRec_AHSReportTitle."Title Description";
                end;
            until lRec_AHSReportTitle.Next() < 1;
    end;

    procedure SetParameters(ipText_DocNo: Text)
    var
    begin
        gText_Search_DocNo := ipText_DocNo;
    end;

    var
        gText_Search_DocNo: Text;
        gText_Field_TitleRpt: Text;
        gDate_Field_ExpirationDate: Date;
        gDate_Field_ManufacturingDate: Date;
        gText_Field_01: Text;
        gText_Field_02: Text;
        gText_Field_03: Text;
        gText_Field_04: Text;
        gCU_AHSGP: Codeunit "AHS General Process";
}
