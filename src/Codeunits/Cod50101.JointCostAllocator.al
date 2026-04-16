codeunit 50101 "Joint Cost Allocator"
{

    // procedure AllocateJointCost(ProdOrderNo: Code[20])
    // var
    //     ILE: Record "Item Ledger Entry";
    //     Buffer: Record "Joint CoProduct Buffer";
    //     TotalCost: Decimal;
    //     SumWeights: Decimal;
    //     Coef: Decimal;
    // begin
    //     // 1. Coste total consumido (canal)
    //     ILE.Reset();
    //     ILE.SetRange("Order No.", ProdOrderNo);
    //     ILE.SetRange("Entry Type", ILE."Entry Type"::Consumption);

    //     if ILE.FindSet() then
    //         repeat
    //             TotalCost += Abs(ILE."Cost Amount (Actual)");
    //         until ILE.Next() = 0;

    //     // 2. Coproductos registrados
    //     ILE.Reset();
    //     ILE.SetRange("Order No.", ProdOrderNo);
    //     ILE.SetRange("Entry Type", ILE."Entry Type"::Output);


    //     if ILE.FindSet() then
    //         repeat
    //             Buffer.Init();
    //             Buffer."Product No." := ILE."Item No.";
    //             Buffer."Qty Produced" := ILE.Quantity;

    //             Coef := GetValueCoefficient(ILE."Item No.");
    //             Buffer."Value Coef." := ILE.Quantity * Coef;
    //             Buffer.Insert();

    //             SumWeights += Buffer."Value Coef.";
    //         until ILE.Next() = 0;

    //     // 3. Reparto de coste mediante método C
    //     if Buffer.FindSet() then
    //         repeat
    //             Buffer."Assigned Cost" := (Buffer."Value Coef." / SumWeights) * TotalCost;
    //             Buffer.Modify();
    //         until Buffer.Next() = 0;

    //     // 4. Generar Value Entries correctivos (stub)
    //     PostCostCorrections(ProdOrderNo);
    // end;


    // local procedure GetValueCoefficient(ItemNo: Code[20]): Decimal
    // begin
    //     case ItemNo of
    //         '1002':
    //             exit(1.5);
    //         '1004':
    //             exit(1.1);
    //         '1003':
    //             exit(2.0);
    //         '1005':
    //             exit(0.8);
    //     end;

    //     exit(1);
    // end;


    // local procedure PostCostCorrections(ProdOrderNo: Code[20])
    // begin
    //     // Implementación opcional según necesidad
    // end;


}
