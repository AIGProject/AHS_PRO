page 52025 "AHS Statistic Group"
{
    Caption = 'AHS Statistic Group - P52025';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "AHS Statistic Group";
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            repeater(ListView)
            {
                field("Statistic Group"; Rec."Statistic Group")
                {
                    ToolTip = 'Specifies the value of the Statistic Group field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field(Signer; Rec.Signer)
                {
                    ToolTip = 'Specifies the value of the Signer field.', Comment = '%';
                }
                field(Position; Rec.Position)
                {
                    ToolTip = 'Specifies the value of the Position field.', Comment = '%';
                }
                field(Responsible; Rec.Responsible)
                {
                    ToolTip = 'Specifies the value of the Responsible field.', Comment = '%';
                }
                field(Address; Rec.Address)
                {
                    ToolTip = 'Specifies the value of the Address field.', Comment = '%';
                }
                field(Phone; Rec.Phone)
                {
                    ToolTip = 'Specifies the value of the Phone field.', Comment = '%';
                }
                field(Fax; Rec.Fax)
                {
                    ToolTip = 'Specifies the value of the Fax field.', Comment = '%';
                }
            }
        }
    }

    procedure GetValueFromFilter(ivtSeparators: Text): Text
    var
        lRec_Look: Record "AHS Statistic Group";
        lRecRef: RecordRef;
        lCU_AHSGP: Codeunit "AHS General Process";
        lList: List of [Text];
        lInt_Cnt: Integer;
        lText_Sel: Text;
    begin
        CurrPage.SetSelectionFilter(lRec_Look);
        lRecRef.GetTable(lRec_Look);
        lList := lCU_AHSGP.GetValueFromFilter(lRecRef, lRec_Look.FieldNo("Statistic Group"));
        // lList := lCU_AHSGP.GetValueFromFilter(lRecRef, iviFieldID);
        for lInt_Cnt := 1 to lList.Count do begin
            lText_Sel += Format(lList.Get(lInt_Cnt) + ivtSeparators);
        end;
        lText_Sel := lText_Sel.Remove(StrLen(lText_Sel), 1);
        exit(lText_Sel);
    end;
}