page 50132 "Reverse BOM Line List"
{
    PageType = ListPart;
    SourceTable = "ReverseProductionBOMLine";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.") { ApplicationArea = All; }

                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("Quantity per"; Rec."Quantity per")
                {
                    ApplicationArea = All;
                }


                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }

            }
        }
    }
}
