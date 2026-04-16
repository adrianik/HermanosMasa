codeunit 50100 Eventos
{

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"ProdOrder-Explode BOM", 'OnAfterInsertProdOrderLine', '', false, false)]
    // local procedure AddCoProducts(var ProdOrderLine: Record "Prod. Order Line"; ProdBOMLine: Record "Production BOM Line")
    // var
    //     NewLine: Record "Prod. Order Line";
    //     MaxLineNo: Integer;
    // begin
    //     if ProdBOMLine.Type <> ProdBOMLine.Type::"Co-Product" then
    //         exit;

    //     MaxLineNo := ProdOrderLine."Line No." + 10000;

    //     NewLine.Init();
    //     NewLine."Prod. Order No." := ProdOrderLine."Prod. Order No.";
    //     NewLine.Status := ProdOrderLine.Status;
    //     NewLine."Line No." := MaxLineNo;
    //     NewLine.Type := NewLine.Type::Item;
    //     NewLine."Item No." := ProdBOMLine."No.";
    //     NewLine."Quantity" := ProdOrderLine.Quantity * ProdBOMLine."Quantity per";
    //     NewLine.Insert();
    // end;




    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Prod. Order Post", 'OnAfterPostOutput', '', false, false)]
    // local procedure AfterPostingOutput(ProdOrderNo: Code[20])
    // var
    //     Alloc: Codeunit "Joint Cost Allocator";
    // begin
    //     Alloc.AllocateJointCost(ProdOrderNo);
    // end;


}
