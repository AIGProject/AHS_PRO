pageextension 52091 "AHS Transfer Order Subform Ext" extends "Transfer Order Subform"
{
    layout
    {
        addafter("NWV Vietnamese Description")
        {
            field("AHS Sales Order"; Rec."AHS Sales Order")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Sales Order field.', Comment = '%';

                trigger OnLookup(var Text: Text): Boolean
                var
                    lRec_SL: Record "Sales Line";
                begin
                    lRec_SL.Reset();
                    lRec_SL.SetRange("Document Type", "Sales Document Type"::Order);
                    lRec_SL.SetRange("No.", Rec."Item No.");
                    lRec_SL.SetFilter("Outstanding Quantity", '<> 0');
                    if Page.RunModal(Page::"Sales Lines", lRec_SL) = Action::LookupOK then begin
                        Rec."AHS Sales Order" := lRec_SL."Document No.";
                        Rec."AHS Sales Order Line" := lRec_SL."Line No.";
                    end;
                end;

                trigger OnValidate()
                begin
                    GetTransportInfo();
                end;
            }
            field("AHS Sales Order Line"; Rec."AHS Sales Order Line")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Sales Order Line field.', Comment = '%';

                trigger OnValidate()
                begin
                    GetTransportInfo();
                end;
            }
        }
    }

    local procedure GetTransportInfo()
    var
        lRec_SL: Record "Sales Line";
    begin
        if (Rec."AHS Sales Order" <> '') and (Rec."AHS Sales Order Line" <> 0) then begin
            if not lRec_SL.Get("Sales Document Type"::Order, Rec."AHS Sales Order", Rec."AHS Sales Order Line") then
                Error('Invalid SO.');
        end;
    end;

    //Global
    var
}