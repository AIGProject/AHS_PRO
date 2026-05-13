pageextension 52093 "AHS Transfer Orders Ext" extends "Transfer Orders"
{
    actions
    {
        modify("PostAndPrint")
        {
            Visible = false;
        }
        modify(Post)
        {
            trigger OnBeforeAction()
            begin
                if not ValidateData() then Error('AHS Sales Order can''t be empty');
            end;
        }
        modify("PreviewPosting")
        {
            trigger OnBeforeAction()
            begin
                if not ValidateData() then Error('AHS Sales Order can''t be empty');
            end;
        }
        modify("Re&lease")
        {
            trigger OnBeforeAction()
            begin
                if not ValidateData() then Error('AHS Sales Order can''t be empty');
            end;
        }
    }

    local procedure ValidateData(): Boolean
    var
        lRec_TFL: Record "Transfer Line";
        lText_Location: Text;
    begin
        lText_Location := 'WH-AHSHDD';
        if (Rec."Transfer-from Code" = lText_Location) or (Rec."Transfer-to Code" = lText_Location) then begin
            lRec_TFL.SetRange("Document No.", Rec."No.");
            lRec_TFL.SetRange("AHS Sales Order", '');
            if not lRec_TFL.IsEmpty then exit(false);
        end;

        exit(true);
    end;

    //Global
    var
}