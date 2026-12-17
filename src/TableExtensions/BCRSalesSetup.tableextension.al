tableextension 60537 "BCR Sales Setup" extends "Sales & Receivables Setup"
{
    fields
    {
        field(60503; "BCR Refresh Cost on Lot"; Boolean)
        {
            Caption = 'Refresh Zero Unit Cost on Lot Assignment';
            DataClassification = CustomerContent;
            InitValue = false;
        }
        field(60504; "BCR Refresh Cost on Posting"; Boolean)
        {
            Caption = 'Refresh Zero Unit Cost Before Posting';
            DataClassification = CustomerContent;
            InitValue = false;
        }
    }
}
