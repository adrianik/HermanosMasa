table 50102 ReverseProdBOMHeader

{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No."; Code[20]) { }
        field(2; "Item No."; Code[20]) { TableRelation = Item; }
        field(3; Description; Text[100])
        {
            trigger OnValidate()
            var
                Item: Record Item;
            begin
                if Item.Get("Item No.") then
                    Description := Item.Description;
            end;
        }
    }

    keys
    {
        key(PK; "No.") { Clustered = true; }
    }
}

