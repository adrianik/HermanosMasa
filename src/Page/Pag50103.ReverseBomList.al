page 50130 "Reverse BOM List"
{
    PageType = List;
    SourceTable = ReverseProdBOMHeader;
    Caption = 'Listas de Materiales Descomposición';
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.") { ApplicationArea = All; }
                field("Item No."; Rec."Item No.") { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(OpenCard)
            {
                Caption = 'Editar';
                Image = EditLines;

                trigger OnAction()
                var
                    Rec2: Record "ReverseProdBOMHeader";
                begin
                    Rec2 := Rec;
                    PAGE.Run(PAGE::"Reverse BOM Card", Rec2);
                end;
            }
        }
    }
}
