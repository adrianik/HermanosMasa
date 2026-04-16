page 50102 "Reverse Prod. Orders"
{
    PageType = List;
    Caption = 'Órdenes Producción Inversa';
    SourceTable = "Reverse Prod Header";
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    DrillDown = true;
                    Lookup = true;

                    trigger OnDrillDown()
                    var
                        Rec2: Record "Reverse Prod Header";
                    begin
                        Rec2 := Rec;
                        PAGE.Run(PAGE::"Reverse Prod. Order Card", Rec2);
                    end;
                }

                field("Item No."; Rec."Item No.") { ApplicationArea = All; }
                field(Quantity; Rec.Quantity) { ApplicationArea = All; }
                field("Posting Date"; Rec."Posting Date") { ApplicationArea = All; }
                field("BOM No."; Rec."BOM No.") { ApplicationArea = All; }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(OpenCard)
            {
                Caption = 'Abrir tarjeta';
                Image = EditLines;

                trigger OnAction()
                var
                    Rec2: Record "Reverse Prod Header";
                begin
                    Rec2 := Rec;
                    PAGE.Run(PAGE::"Reverse Prod. Order Card", Rec2);
                end;
            }

            action(CreateNew)
            {
                Caption = 'Nueva orden';
                Image = New;

                trigger OnAction()
                var
                    RecNew: Record "Reverse Prod Header";
                begin
                    RecNew.Init();
                    RecNew.Insert(true);
                    PAGE.Run(PAGE::"Reverse Prod. Order Card", RecNew);
                end;
            }

            action(DeleteRecord)
            {
                Caption = 'Eliminar';
                Image = Delete;

                trigger OnAction()
                begin
                    if Confirm('¿Seguro que deseas eliminar esta orden de producción inversa?') then
                        Rec.Delete();
                end;
            }
        }
    }
}
