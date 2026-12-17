pageextension 60547 "BCR Sales Setup" extends "Sales & Receivables Setup"
{
    layout
    {
        addlast(General)
        {
            field("BCR Refresh Cost on Lot"; Rec."BCR Refresh Cost on Lot") { ApplicationArea = All; }
            field("BCR Refresh Cost on Posting"; Rec."BCR Refresh Cost on Posting") { ApplicationArea = All; }
        }
    }
}
