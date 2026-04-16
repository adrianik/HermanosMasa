table 50103 ReverseProductionBOMLine
{

    DataClassification = ToBeClassified;

    fields
    {
        field(1; "BOM No."; Code[20])
        {
            TableRelation = ReverseProdBOMHeader;
        }

        field(2; "Line No."; Integer)
        {
            AutoIncrement = true;
        }
        field(3; "Item No."; Code[20])
        {
            TableRelation = Item;


            trigger OnValidate()
            var
                Item: Record Item;
            begin
                if Item.Get("Item No.") then begin
                    Description := Item.Description;
                    "Unit of Measure Code" := Item."Base Unit of Measure";
                end;
            end;

        }

        field(4; "Quantity per"; Decimal) { }


        field(5; Description; Text[100])
        {

        }

        field(6; "Unit of Measure Code"; Code[10])
        {
            TableRelation = "Unit of Measure";
        }




    }

    keys
    {
        key(PK; "BOM No.", "Line No.") { Clustered = true; }
    }

}
