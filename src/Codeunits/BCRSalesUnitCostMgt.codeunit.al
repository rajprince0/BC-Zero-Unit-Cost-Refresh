codeunit 60523 "BCR Sales Unit Cost Mgt."
{
    [EventSubscriber(ObjectType::Table, Database::"Reservation Entry", 'OnAfterInsertEvent', '', false, false)]
    local procedure ReservationOnAfterInsert(var Rec: Record "Reservation Entry"; RunTrigger: Boolean)
    begin
        RefreshFromReservation(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Reservation Entry", 'OnAfterModifyEvent', '', false, false)]
    local procedure ReservationOnAfterModify(var Rec: Record "Reservation Entry"; var xRec: Record "Reservation Entry"; RunTrigger: Boolean)
    begin
        RefreshFromReservation(Rec);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforePostSalesDoc', '', false, false)]
    local procedure BCRSalesPostOnBeforePostSalesDoc(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean)
    var
        SalesLine: Record "Sales Line";
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        if PreviewMode then
            exit;

        if SalesHeader."Document Type" <> SalesHeader."Document Type"::Order then
            exit;

        if not SalesReceivablesSetup.Get() then
            exit;

        if not SalesReceivablesSetup."BCR Refresh Cost on Posting" then
            exit;

        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetRange("Unit Cost (LCY)", 0);
        SalesLine.SetFilter(Quantity, '>0');

        if SalesLine.FindSet(true) then
            repeat
                if RefreshZeroUnitCost(SalesLine) then
                    SalesLine.Modify(false);
            until SalesLine.Next() = 0;
    end;

    local procedure RefreshFromReservation(var ReservationEntry: Record "Reservation Entry")
    var
        SalesLine: Record "Sales Line";
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        if ReservationEntry.IsTemporary() then
            exit;

        if ReservationEntry."Source Type" <> Database::"Sales Line" then
            exit;

        if ReservationEntry.Positive then
            exit;

        if ReservationEntry."Lot No." = '' then
            exit;

        if ReservationEntry."Quantity (Base)" = 0 then
            exit;

        if ReservationEntry."Source Subtype" <> SalesLine."Document Type"::Order.AsInteger() then
            exit;

        if not SalesReceivablesSetup.Get() then
            exit;

        if not SalesReceivablesSetup."BCR Refresh Cost on Lot" then
            exit;

        if not SalesLine.Get(SalesLine."Document Type"::Order, ReservationEntry."Source ID", ReservationEntry."Source Ref. No.") then
            exit;

        if RefreshZeroUnitCost(SalesLine) then
            SalesLine.Modify(false);
    end;

    local procedure RefreshZeroUnitCost(var SalesLine: Record "Sales Line"): Boolean
    var
        Item: Record Item;
        CostSalesLine: Record "Sales Line";
    begin
        if SalesLine.IsTemporary() then
            exit(false);

        if SalesLine."Document Type" <> SalesLine."Document Type"::Order then
            exit(false);

        if SalesLine.Type <> SalesLine.Type::Item then
            exit(false);

        if SalesLine."Unit Cost (LCY)" <> 0 then
            exit(false);

        if SalesLine.Quantity <= 0 then
            exit(false);

        if not Item.Get(SalesLine."No.") then
            exit(false);

        if Item.Type <> Item.Type::Inventory then
            exit(false);

        CostSalesLine := SalesLine;
        CostSalesLine.GetUnitCost();

        if CostSalesLine."Unit Cost (LCY)" <= 0 then
            exit(false);

        SalesLine."Unit Cost (LCY)" := CostSalesLine."Unit Cost (LCY)";

        SalesLine."Unit Cost" := CostSalesLine."Unit Cost";

        exit(true);
    end;
}
