page 50101 "Reverse Prod. Line List"
{

    PageType = ListPart;
    SourceTable = "ReverseProdLine";
    Caption = 'Líneas Producción Inversa';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }


                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Editable = false;
                }




                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }

                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

}
