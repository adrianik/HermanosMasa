codeunit 50102 "Reverse BOM Mgt"
{
    procedure LoadReverseBOM(var Header: Record "Reverse Prod Header")
    var
        BOMLine: Record ReverseProductionBOMLine;
        NewLine: Record "ReverseProdLine";
    begin
        // BORRAR LÍNEAS EXISTENTES
        NewLine.Reset();
        NewLine.SetRange("Header No.", Header."No.");
        NewLine.DeleteAll();

        // INSERTAR LÍNEAS
        BOMLine.Reset();
        BOMLine.SetRange("BOM No.", Header."BOM No.");
        if BOMLine.FindSet() then
            repeat
                NewLine.Init();
                NewLine."Header No." := Header."No.";
                NewLine."Line No." := 0; // <<<<<< fuerza AutoIncrement
                NewLine."Item No." := BOMLine."Item No.";
                NewLine.Description := BOMLine.Description;
                NewLine."Unit of Measure Code" := BOMLine."Unit of Measure Code";
                NewLine.Quantity := BOMLine."Quantity per" * Header.Quantity;
                NewLine.Insert(true);
            until BOMLine.Next() = 0;
    end;
}