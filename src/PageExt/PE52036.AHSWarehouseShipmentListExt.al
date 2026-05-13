pageextension 52036 "AHS WH Shipment List Ext" extends "Warehouse Shipment List"
{
    actions
    {
        modify("Post and Print")
        {
            Visible = false;
        }

        modify("Post Shipment")
        {
            trigger OnBeforeAction()
            begin
                if not ValidateData() then Error('Please fill in all transport information fields.');
            end;
        }
    }

    local procedure ValidateData(): Boolean
    var
        lRec_WSL: Record "Warehouse Shipment Line";
    begin
        lRec_WSL.SetRange("No.", Rec."No.");
        if lRec_WSL.FindSet() then
            repeat
                if (Rec."AHS Driver" = '') or (Rec."AHS Driver Phone No" = '') or (Rec."AHS Number Plate" = '')
                    or (Rec."AHS Trailer License Plate" = '') then begin
                    exit(false);
                end;
            until lRec_WSL.Next() < 1;
        exit(true);
    end;

    //Global
    var
}