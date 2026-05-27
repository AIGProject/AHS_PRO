page 52029 "AHS Customization List"
{
    Caption = 'AHS Customization List - P52029';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "AHS Customizations";
    InsertAllowed = false;
    SourceTableView = sorting(Department);

    layout
    {
        area(content)
        {
            repeater(ListView)
            {
                field(Object_Type; Rec."Object Type")
                {
                    ApplicationArea = all;
                    Editable = false;

                    trigger OnValidate()
                    begin
                        Rec."Object ID" := '';
                    end;
                }
                field(Object_ID; Rec."Object ID")
                {
                    ApplicationArea = all;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        pageAOWC: Page "All Objects with Caption";
                        recAOWC: Record "AllObjWithCaption";
                        recRef: RecordRef;
                        lst: List of [Text];
                        iCnt: Integer;
                        tSel: Text;
                    begin
                        recAOWC.Reset();
                        recAOWC.SetRange("Object ID", 50000, 59999);

                        case Rec."Object Type" of
                            Rec."Object Type"::Report:
                                recAOWC.SetRange("Object Type", recAOWC."Object Type"::Report);
                            Rec."Object Type"::Page:
                                recAOWC.SetRange("Object Type", recAOWC."Object Type"::Page);
                            else
                                exit(false);
                        end;

                        pageAOWC.SetTableView(recAOWC);
                        pageAOWC.LookupMode(true);

                        if pageAOWC.RunModal() = Action::LookupOK then begin
                            //pageDVList.GetRecord(pageAOWC);
                            Text := pageAOWC.GetValueFromFilter('|');
                            exit(true);
                        end else begin
                            exit(false);
                        end;
                    end;
                }
                field("Object Name"; Rec."Object Name")
                {
                    ToolTip = 'Specifies the value of the Object Name field.', Comment = '%';
                    Editable = false;
                }
                field("Object Caption"; Rec."Object Caption")
                {
                    ToolTip = 'Specifies the value of the Object Caption field.', Comment = '%';
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field(Department; Rec.Department)
                {
                    ToolTip = 'Specifies the value of the Department field.', Comment = '%';
                }
                field(Owner; Rec.Owner)
                {
                    ToolTip = 'Specifies the value of the Owner field.', Comment = '%';
                }
                field("Where Used"; Rec."Where Used")
                {
                    ToolTip = 'Specifies the value of the Where Used field.', Comment = '%';
                }
                // field("Text Filter 1"; Rec."Text Filter 1")
                // {
                //     ToolTip = 'Specifies the value of the Text Filter 1 field.', Comment = '%';
                //     CaptionClass = '52007,MyCaption,Document No';
                // }
                // field("Integer Filter 1"; Rec."Integer Filter 1")
                // {
                //     ToolTip = 'Specifies the value of the Integer Filter 1 field.', Comment = '%';
                //     CaptionClass = '52007,MyCaption,Type';
                // }
                // field(FromDate; Rec.FromDate)
                // {
                //     ToolTip = 'Specifies the value of the From Date field.', Comment = '%';
                // }
                // field(ToDate; Rec.ToDate)
                // {
                //     ToolTip = 'Specifies the value of the To Date field.', Comment = '%';
                // }
                field(Active; Rec.Active)
                {
                    ToolTip = 'Specifies the value of the Active field.', Comment = '%';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Get Data")
            {
                ApplicationArea = all;
                Image = GetLines;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = gBool_Editable;

                trigger OnAction()
                var
                    lRec_AOWC: Record "AllObjWithCaption";
                    lRec_AHSC: Record "AHS Customizations";
                    lOpt_ObjType: Option "None","Report","Page";
                    lInt_EntryNo: Integer;
                    lEnum_AHSDept: Enum "AHS Department";
                begin
                    lRec_AHSC.LockTable();

                    if lRec_AHSC.FindLast() then lInt_EntryNo := lRec_AHSC."Entry No";

                    lRec_AOWC.Reset();
                    // lRec_AOWC.SetFilter("Object Type", '%1|%2', lRec_AOWC."Object Type"::Page, lRec_AOWC."Object Type"::Report);
                    lRec_AOWC.SetRange("Object Type", lRec_AOWC."Object Type"::Report);
                    lRec_AOWC.SetRange("Object ID", 50000, 59999);
                    if lRec_AOWC.FindSet() then
                        repeat
                            lOpt_ObjType := lOpt_ObjType::Report;

                            lRec_AHSC.Reset();
                            lRec_AHSC.SetRange("Object ID", StrSubstNo('%1', lRec_AOWC."Object ID"));
                            // case lRec_AOWC."Object Type" of
                            //     lRec_AOWC."Object Type"::Page:
                            //         begin
                            //             lOpt_ObjType := lOpt_ObjType::Page;
                            //         end;
                            //     lRec_AOWC."Object Type"::Report:
                            //         begin
                            //             lOpt_ObjType := lOpt_ObjType::Report;
                            //         end;
                            // end;
                            lRec_AHSC.SetRange("Object Type", lOpt_ObjType);
                            if lRec_AHSC.IsEmpty then begin
                                lInt_EntryNo += 1;

                                lRec_AHSC.Init();
                                lRec_AHSC."Entry No" := lInt_EntryNo;
                                lRec_AHSC."Object Type" := lOpt_ObjType;
                                lRec_AHSC."Object ID" := StrSubstNo('%1', lRec_AOWC."Object ID");
                                lRec_AHSC."Object Name" := lRec_AOWC."Object Name";
                                lRec_AHSC."Object Caption" := lRec_AOWC."Object Caption";
                                lRec_AHSC.Active := true;
                                lRec_AHSC.Insert();
                            end;
                        until lRec_AOWC.Next() < 1;

                    Commit();
                end;
            }
            // action("Run Object")
            // {
            //     ApplicationArea = all;
            //     Image = ExecuteBatch;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;
            //     // Visible = gBool_Editable;

            //     trigger OnAction()
            //     var
            //         lRec_PH: Record "Purchase Header";
            //         lRec_SH: Record "Sales Header";
            //         lRpt_AHSTO: Report "AHS Transfer Order";
            //         lOpt_ObjType: Option "None","Report","Page";
            //         lInt_ObjectID: Integer;
            //     begin
            //         case Rec."Object Type" of
            //             lOpt_ObjType::Report:
            //                 begin
            //                     case Rec."Object ID" of
            //                         '51001':
            //                             begin
            //                                 Evaluate(lInt_ObjectID, Rec."Object ID");
            //                                 lRec_SH.Reset();
            //                                 lRec_SH.SetRange("No.", Rec."Text Filter 1");
            //                                 if lRec_SH.FindFirst() then
            //                                     Report.Run(lInt_ObjectID, true, false, lRec_SH);
            //                             end;
            //                         '51002', '51003':
            //                             begin
            //                                 Evaluate(lInt_ObjectID, Rec."Object ID");
            //                                 lRec_PH.Reset();
            //                                 lRec_PH.SetRange("No.", Rec."Text Filter 1");
            //                                 if lRec_PH.FindFirst() then
            //                                     Report.Run(lInt_ObjectID, true, false, lRec_PH);
            //                             end;
            //                         '51004':
            //                             begin
            //                                 lRpt_AHSTO.SetParameters(Rec."Text Filter 1", Rec."Integer Filter 1");
            //                                 lRpt_AHSTO.RunModal();
            //                             end;
            //                         else
            //                             Message('There is nothing to process.');

            //                     end;


            //                 end;

            //         // lOpt_ObjType::Page:
            //         //     begin
            //         //         Rec.SetRange("Object Type", lOpt_ObjType::Page);
            //         //     end;
            //         end;
            //     end;
            // }
        }
    }

    trigger OnDeleteRecord(): Boolean
    begin
        if not gBool_Editable then Error('Can''t delete record. You don''t have permission.');

        exit(true);
    end;

    trigger OnOpenPage()
    var
        lText_UserID: Text;
    begin
        gBool_Editable := true;
        lText_UserID := UserId;
        if not (lText_UserID in ['ACP_IT']) then begin
            gBool_Editable := false;

            Rec.Reset();
            Rec.FilterGroup(2);
            Rec.SetRange("Active", true);
            Rec.FilterGroup(0);
        end;
    end;

    // trigger OnAfterGetCurrRecord()
    // var
    //     cuAHSGP: Codeunit "AHS General Process 2";
    //     tID: Text;
    //     dic: Dictionary of [Boolean, List of [Integer]];
    //     bHavePerm: Boolean;
    //     tUSerID: Text;
    //     lstRec: List of [Integer];
    // begin
    //     tUSerID := UserId;
    //     if not (tUSerID in ['AHS_IT']) then begin
    //         tID := cuAHSGP.GetObjectID(CurrPage.ObjectId(false));
    //         dic := cuAHSGP.GetPermission('Page', tID, tUSerID);
    //         dic.Keys().Get(1, bHavePerm);
    //         if not bHavePerm then Error('You don''t have permission');
    //     end;
    // end;

    var
        gText_Filter: Text;
        gBool_Editable: Boolean;
}