pageextension 52035 "AHS Warehouse Shipment Ext" extends "Warehouse Shipment"
{
    layout
    {
        addafter("NWVQC Skip QC")
        {
            field("AHS Skip Transport Information"; Rec."AHS Skip Transport Information")
            {
                ApplicationArea = All;
                ToolTip = 'If enabled, the system will skip the validation of transport information fields when posting the shipment.', Comment = '%';
            }
            field("AHS Source No."; Rec."AHS Source No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Source No. field.', Comment = '%';
            }
            field("AHS Customer Name"; Rec."AHS Customer Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Customer Name field.', Comment = '%';
                DrillDown = false;
            }
            field("AHS End Customer Name"; Rec."AHS End Customer Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS End Customer Name field.', Comment = '%';
                DrillDown = false;
            }
        }
        addlast(Shipping)
        {
            field("AHS Driver"; Rec."AHS Driver")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    if Rec."AHS Driver" <> xRec."AHS Driver" then UpdateTransportInfo(Rec.FieldNo("AHS Driver"));
                end;
            }
            field("AHS Driver Phone No"; Rec."AHS Driver Phone No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AHS Driver Phone No field.', Comment = '%';

                trigger OnValidate()
                begin
                    if Rec."AHS Driver Phone No" <> xRec."AHS Driver Phone No" then UpdateTransportInfo(Rec.FieldNo("AHS Driver Phone No"));
                end;
            }
            field("AHS Number Plate"; Rec."AHS Number Plate")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    if Rec."AHS Number Plate" <> xRec."AHS Number Plate" then UpdateTransportInfo(Rec.FieldNo("AHS Number Plate"));
                end;
            }
            field("AHS Trailer License Plate"; Rec."AHS Trailer License Plate")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    if Rec."AHS Trailer License Plate" <> xRec."AHS Trailer License Plate" then UpdateTransportInfo(Rec.FieldNo("AHS Trailer License Plate"));
                end;
            }
            field("AHS Bag Seal Number"; Rec."AHS Bag Seal Number")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    if Rec."AHS Bag Seal Number" <> xRec."AHS Bag Seal Number" then UpdateTransportInfo(Rec.FieldNo("AHS Bag Seal Number"));
                end;
            }
            field("AHS Seal Flexibag"; Rec."AHS Seal Flexibag")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    if Rec."AHS Seal Flexibag" <> xRec."AHS Seal Flexibag" then UpdateTransportInfo(Rec.FieldNo("AHS Seal Flexibag"));
                end;
            }
        }
    }

    actions
    {
        modify("Post and &Print")
        {
            Visible = false;
        }

        modify("P&ost Shipment")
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
        if Rec."AHS Skip Transport Information" then
            exit(true);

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

    local procedure UpdateTransportInfo(ipFieldNo: Integer)
    var
        lRec_WSL: Record "Warehouse Shipment Line";
    // lText_Message: Text[250];
    begin
        // lText_Message := 'Do you want to update the ';
        // case ipFieldNo of
        //     Rec.FieldNo("AHS Driver"):
        //         lText_Message += 'Driver';
        //     Rec.FieldNo("AHS Driver Phone No"):
        //         lText_Message += 'Driver Phone No';
        //     Rec.FieldNo("AHS Number Plate"):
        //         lText_Message += 'Number Plate';
        //     Rec.FieldNo("AHS Trailer License Plate"):
        //         lText_Message += 'Trailer License Plate';
        //     Rec.FieldNo("AHS Bag Seal Number"):
        //         lText_Message += 'Bag Seal Number';
        //     Rec.FieldNo("AHS Seal Flexibag"):
        //         lText_Message += 'Seal Flexibag';
        // end;
        // lText_Message += ' for all lines?';

        // if Confirm(lText_Message, false) then begin
        //     lRec_WSL.SetRange("No.", Rec."No.");
        //     if lRec_WSL.FindFirst() then begin
        //         case ipFieldNo of
        //             Rec.FieldNo("AHS Driver"):
        //                 lRec_WSL.ModifyAll("AHS Driver", Rec."AHS Driver");
        //             Rec.FieldNo("AHS Driver Phone No"):
        //                 lRec_WSL.ModifyAll("AHS Driver Phone No", Rec."AHS Driver Phone No");
        //             Rec.FieldNo("AHS Number Plate"):
        //                 lRec_WSL.ModifyAll("AHS Number Plate", Rec."AHS Number Plate");
        //             Rec.FieldNo("AHS Trailer License Plate"):
        //                 lRec_WSL.ModifyAll("AHS Trailer License Plate", Rec."AHS Trailer License Plate");
        //             Rec.FieldNo("AHS Bag Seal Number"):
        //                 lRec_WSL.ModifyAll("AHS Bag Seal Number", Rec."AHS Bag Seal Number");
        //             Rec.FieldNo("AHS Seal Flexibag"):
        //                 lRec_WSL.ModifyAll("AHS Seal Flexibag", Rec."AHS Seal Flexibag");
        //         end;
        //     end;
        // end;

        lRec_WSL.SetRange("No.", Rec."No.");
        if lRec_WSL.FindFirst() then begin
            case ipFieldNo of
                Rec.FieldNo("AHS Driver"):
                    lRec_WSL.ModifyAll("AHS Driver", Rec."AHS Driver");
                Rec.FieldNo("AHS Driver Phone No"):
                    lRec_WSL.ModifyAll("AHS Driver Phone No", Rec."AHS Driver Phone No");
                Rec.FieldNo("AHS Number Plate"):
                    lRec_WSL.ModifyAll("AHS Number Plate", Rec."AHS Number Plate");
                Rec.FieldNo("AHS Trailer License Plate"):
                    lRec_WSL.ModifyAll("AHS Trailer License Plate", Rec."AHS Trailer License Plate");
                Rec.FieldNo("AHS Bag Seal Number"):
                    lRec_WSL.ModifyAll("AHS Bag Seal Number", Rec."AHS Bag Seal Number");
                Rec.FieldNo("AHS Seal Flexibag"):
                    lRec_WSL.ModifyAll("AHS Seal Flexibag", Rec."AHS Seal Flexibag");
            end;
        end;
    end;

    //Global
    var
}