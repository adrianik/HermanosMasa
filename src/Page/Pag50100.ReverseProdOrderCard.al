page 50100 "Reverse Prod. Order Card"
{
    PageType = Card;
    Caption = 'Orden de Producción Inversa';
    SourceTable = "Reverse Prod Header";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }

                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }

                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }

                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }

                field("BOM No."; Rec."BOM No.")
                {
                    ApplicationArea = All;
                }
            }

            group("Productos resultantes")
            {
                Caption = 'Productos resultantes';

                part(Lines; "Reverse Prod. Line List")
                {
                    ApplicationArea = All;
                    SubPageLink = "Header No." = FIELD("No.");
                }//--
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(LoadBOM)
            {
                Caption = 'Cargar BOM Inversa';
                Image = Refresh;

                trigger OnAction()
                var
                    BOMMgt: Codeunit "Reverse BOM Mgt";
                begin
                    BOMMgt.LoadReverseBOM(Rec);
                    CurrPage.Update();
                end;
            }

            action(Post)
            {
                Caption = 'Registrar';
                Image = Post;

                trigger OnAction()
                var
                    PostCU: Codeunit "Reverse Prod. Posting";
                begin
                    PostCU.Run(Rec);
                    Message('Proceso registrado correctamente.');
                end;
            }
        }
    }
}
