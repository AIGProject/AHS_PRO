table 52006 "AHS Customizations"
{
    DataClassification = ToBeClassified;
    Caption = 'AHS Customizations';
    DataPerCompany = true;

    fields
    {
        field(5; "Entry No"; Integer)
        {
            Caption = 'Entry No';
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }
        field(10; "Object Type"; Option)
        {
            Caption = 'Option Type';
            OptionMembers = "None","Report","Page";
            OptionCaption = 'None,Report,Page';
        }
        field(15; "Object ID"; Text[150])
        {
            Caption = 'Object ID';
            DataClassification = ToBeClassified;
            // TableRelation = if ("Object Type" = const(Report)) AllObjWithCaption."Object ID" where("Object Type" = const(Report)) else
            // AllObjWithCaption."Object ID" where("Object Type" = const(Page));

            trigger OnValidate()
            var
                recAOWC: Record AllObjWithCaption;
                iObjID: Integer;
                optObjType: Option "TableData","Table",,"Report",,"Codeunit","XMLport","MenuSuite","Page","Query","System","FieldNumber",,,"PageExtension","TableExtension","Enum","EnumExtension","Profile","ProfileExtension","PermissionSet","PermissionSetExtension","ReportExtension";
            begin
                if Rec."Object Type" = Rec."Object Type"::None then begin
                    Rec."Object Name" := '';
                end else begin
                    if Rec."Object ID" = '' then begin
                        Rec."Object Name" := '';
                    end else begin
                        Evaluate(iObjID, Rec."Object ID");

                        case Rec."Object Type" of
                            Rec."Object Type"::Page:
                                begin
                                    recAOWC.SetRange("Object Type", optObjType::Page);
                                end;
                            Rec."Object Type"::Report:
                                begin
                                    recAOWC.SetRange("Object Type", optObjType::Report);
                                end;
                        end;

                        recAOWC.SetRange("Object ID", iObjID);
                        if recAOWC.FindFirst() then begin
                            if (recAOWC."Object ID" > 49999) and (recAOWC."Object ID" < 60000) then
                                Rec."Object Name" := recAOWC."Object Name"
                            else
                                Error('Object ID %1 is out of allowed range.', Rec."Object ID");
                        end;
                    end;
                end;
            end;
        }
        field(20; "Object Name"; Text[100])
        {
            Caption = 'Object Name';
            DataClassification = ToBeClassified;
        }
        field(25; "Object Caption"; Text[250])
        {
            Caption = 'Object Caption';
            DataClassification = ToBeClassified;
        }
        field(30; Description; Text[250])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(35; "Department"; Enum "AHS Department")
        {
            Caption = 'Department';
            DataClassification = ToBeClassified;
        }
        field(40; "Owner"; Text[50])
        {
            Caption = 'Owner';
            DataClassification = ToBeClassified;
        }
        field(45; "Where Used"; Text[500])
        {
            Caption = 'Where Used';
            DataClassification = ToBeClassified;
        }
        // field(50; FromDate; Date)
        // {
        //     Caption = 'From Date';
        //     DataClassification = ToBeClassified;
        // }
        // field(55; ToDate; Date)
        // {
        //     Caption = 'To Date';
        //     DataClassification = ToBeClassified;
        // }
        // field(60; "Text Filter 1"; Text[250])
        // {
        //     Caption = 'Text Filter 1';
        //     DataClassification = ToBeClassified;
        // }
        // field(65; "Text Filter 2"; Text[250])
        // {
        //     Caption = 'Text Filter 2';
        //     DataClassification = ToBeClassified;
        // }
        field(70; Active; Boolean)
        {
            Caption = 'Active';
            DataClassification = ToBeClassified;
        }
        // field(75; "Integer Filter 1"; Integer)
        // {
        //     Caption = 'Integer Filter 1';
        //     DataClassification = ToBeClassified;
        // }
        // field(50; User; Text[2000])
        // {
        //     Caption = 'User';
        //     DataClassification = ToBeClassified;
        // }
        // field(60; Location; Text[250])
        // {
        //     Caption = 'Location';
        //     DataClassification = ToBeClassified;
        // }
        // field(70; "Customer No"; Text[250])
        // {
        //     Caption = 'Customer No';
        //     DataClassification = ToBeClassified;
        // }
        // field(80; FromDate; Date)
        // {
        //     Caption = 'From Date';
        //     DataClassification = ToBeClassified;
        // }
        // field(90; ToDate; Date)
        // {
        //     Caption = 'To Date';
        //     DataClassification = ToBeClassified;
        // }
        // field(100; Active; Boolean)
        // {
        //     Caption = 'Active';
        //     DataClassification = ToBeClassified;
        // }
        // field(110; "Text Filter 1"; Text[2000])
        // {
        //     Caption = 'Text Filter 1';
        //     DataClassification = ToBeClassified;
        // }
        // field(120; "Text Filter 2"; Text[2000])
        // {
        //     Caption = 'Text Filter 2';
        //     DataClassification = ToBeClassified;
        // }
        // field(125; "Allow"; Boolean)
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(130; "Sales Group"; Enum "AHS Sales Group")
        // {
        //     Caption = 'Sales Group';
        //     DataClassification = ToBeClassified;
        // }
    }

    keys
    {
        key(PK; "Entry No")
        {
            Clustered = true;
        }
        key(Key1; "DePartment")
        {

        }
    }
}