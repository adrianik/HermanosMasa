table 50100 "Reverse Prod Header"

{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; ID; Integer)
        {
            AutoIncrement = true;

        }
        field(2; "No."; Code[20])
        {
            DataClassification = CustomerContent;
        }

        field(3; "Item No."; Code[20])
        {
            TableRelation = Item;
        }

        field(4; Quantity; Decimal) { }
        field(5; "Posting Date"; Date) { }
        field(6; "BOM No."; Code[20])
        {
            TableRelation = ReverseProdBOMHeader;
        }
    }

    keys
    {
        key(PK; "ID") { Clustered = true; }
    }
}

