codeunit 50103 "Reverse Prod. Posting"
{
    procedure Run(var Header: Record "Reverse Prod Header")
    var
        Line: Record "ReverseProdLine";
        ItemJnlLine: Record "Item Journal Line";
        NextLineNo: Integer;
    begin
        //-----------------------------------------------------------------------
        // 1. CONSUMO DEL CANAL  → Diario CONSUMO / GENERICO
        //-----------------------------------------------------------------------
        ItemJnlLine.Reset();
        ItemJnlLine.SetRange("Journal Template Name", 'CONSUMO');
        ItemJnlLine.SetRange("Journal Batch Name", 'GENERICO');
        ItemJnlLine.DeleteAll();

        NextLineNo := 10000;

        ItemJnlLine.Init();
        ItemJnlLine.Validate("Journal Template Name", 'CONSUMO');
        ItemJnlLine.Validate("Journal Batch Name", 'GENERICO');
        ItemJnlLine."Line No." := NextLineNo;

        // *** OBLIGATORIOS ***
        ItemJnlLine.Validate("Document No.", Header."No.");
        ItemJnlLine.Validate("Source Code", 'CONSUMJNL');  // ← CLAVE
        ItemJnlLine.Validate("Entry Type", ItemJnlLine."Entry Type"::Consumption);

        // *** ARTÍCULO Y CANTIDAD ***
        ItemJnlLine.Validate("Item No.", Header."Item No.");
        ItemJnlLine.Validate(Quantity, -Header.Quantity);

        // *** FECHA ***
        ItemJnlLine.Validate("Posting Date", Header."Posting Date");

        ItemJnlLine.Insert(true);


        //-----------------------------------------------------------------------
        // 2. SALIDA DE LAS PIEZAS  → Diario SALIDA / GENERICO
        //-----------------------------------------------------------------------
        ItemJnlLine.Reset();
        ItemJnlLine.SetRange("Journal Template Name", 'SALIDA');
        ItemJnlLine.SetRange("Journal Batch Name", 'GENERICO');
        ItemJnlLine.DeleteAll();

        NextLineNo := 10000;

        Line.SetRange("Header No.", Header."No.");
        if Line.FindSet() then
            repeat
                ItemJnlLine.Init();
                ItemJnlLine.Validate("Journal Template Name", 'SALIDA');
                ItemJnlLine.Validate("Journal Batch Name", 'GENERICO');
                ItemJnlLine."Line No." := NextLineNo;
                NextLineNo += 10000;

                // *** OBLIGATORIOS ***
                ItemJnlLine.Validate("Document No.", Header."No.");
                ItemJnlLine.Validate("Source Code", 'REGINVDCON'); // ← CLAVE
                ItemJnlLine.Validate("Entry Type", ItemJnlLine."Entry Type"::Output);

                // *** ARTÍCULO Y CANTIDAD ***
                ItemJnlLine.Validate("Item No.", Line."Item No.");
                ItemJnlLine.Validate(Quantity, Line.Quantity);

                // *** FECHA ***
                ItemJnlLine.Validate("Posting Date", Header."Posting Date");

                ItemJnlLine.Insert(true);
            until Line.Next() = 0;
    end;
}

