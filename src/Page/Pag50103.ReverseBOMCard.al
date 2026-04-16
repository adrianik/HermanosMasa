page 50131 "Reverse BOM Card"
{
    Caption = 'BOM Inversa';
    PageType = Card;
    SourceTable = "ReverseProdBOMHeader";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.") { ApplicationArea = All; }
                field("Item No."; Rec."Item No.") { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
            }

            group("Componentes")
            {
                part(Lines; "Reverse BOM Line List")
                {
                    ApplicationArea = All;
                    SubPageLink = "BOM No." = field("No.");
                }
            }
        }
    }
}
