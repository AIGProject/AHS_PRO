table 52002 "AHS Report Title"
{
    Caption = 'AHS Report Title';

    fields
    {
        field(5; "Entry No"; Integer) { AutoIncrement = true; }
        field(10; "Object ID"; Text[150])
        {
            Caption = 'Object ID';
            DataClassification = ToBeClassified;
            // TableRelation = if ("Object Type" = const(Report)) AllObjWithCaption."Object ID" where("Object Type" = const(Report)) else
            // AllObjWithCaption."Object ID" where("Object Type" = const(Page));
            TableRelation = AllObjWithCaption."Object ID" where("Object Type" = const(Report));

            trigger OnValidate()
            var
                lRec_AOWC: Record AllObjWithCaption;
                lInt_ObjID: Integer;
                lOpt_ObjType: Option "TableData","Table",,"Report",,"Codeunit","XMLport","MenuSuite","Page","Query","System","FieldNumber",,,"PageExtension","TableExtension","Enum","EnumExtension","Profile","ProfileExtension","PermissionSet","PermissionSetExtension","ReportExtension";
            begin
                if Rec."Object ID" = '' then begin
                    Rec."Object Name" := '';
                end else begin
                    Evaluate(lInt_ObjID, Rec."Object ID");
                    lRec_AOWC.SetRange("Object Type", lOpt_ObjType::Report);
                    lRec_AOWC.SetRange("Object ID", lInt_ObjID);
                    if lRec_AOWC.FindFirst() then Rec."Object Name" := lRec_AOWC."Object Name";
                end;
            end;

        }
        field(15; "Object Name"; Text[100]) { }
        field(20; "Title"; Code[30]) { }
        field(25; "Title Description"; Text[100]) { }
        field(30; "English Title"; Code[30]) { }
        field(35; "English Title Description"; Text[100]) { }
        field(40; "Notes"; Text[100]) { }
    }
    keys
    {
        key(PK; "Entry No")
        {
            Clustered = true;
        }
    }
}
