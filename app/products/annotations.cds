using MyService as service from '../../srv/products-srv';
annotate service.products with @(
    UI.SelectionFields : [
        name,
        description,
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : ID,
            Label : 'ID',
        },
        {
            $Type : 'UI.DataField',
            Value : name,
        },
        {
            $Type : 'UI.DataField',
            Value : description,
        },
        {
            $Type : 'UI.DataField',
            Value : stock,
            Label : 'stock',
        },
        {
            $Type : 'UI.DataField',
            Value : price,
            Label : 'price',
        },
        {
            $Type : 'UI.DataField',
            Value : discount,
            Label : 'discount',
        },
    ],
    UI.HeaderFacets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Basic data',
            ID : 'Basicdata',
            Target : '@UI.FieldGroup#Basicdata',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Stock Price',
            ID : 'StockPrice',
            Target : '@UI.FieldGroup#StockPrice',
        },
    ],
    UI.FieldGroup #Basicdata : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : ID,
                Label : 'ID',
            },
            {
                $Type : 'UI.DataField',
                Value : name,
            },
            {
                $Type : 'UI.DataField',
                Value : description,
            },
        ],
    },
    UI.FieldGroup #StockPrice : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : stock,
                Label : 'stock',
            },
            {
                $Type : 'UI.DataField',
                Value : price,
                Label : 'price',
            },
            {
                $Type : 'UI.DataField',
                Value : discount,
                Label : 'discount',
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Object details',
            ID : 'Objectdetails',
            Target : '@UI.FieldGroup#Objectdetails',
        },
    ],
    UI.FieldGroup #Objectdetails : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : ID,
                Label : 'ID',
            },
            {
                $Type : 'UI.DataField',
                Value : name,
            },
            {
                $Type : 'UI.DataField',
                Value : description,
            },
            {
                $Type : 'UI.DataField',
                Value : stock,
                Label : 'stock',
            },
            {
                $Type : 'UI.DataField',
                Value : price,
                Label : 'price',
            },
        ],
    },
    UI.HeaderInfo : {
        TypeName : 'product',
        TypeNamePlural : 'products',
        Title : {
            $Type : 'UI.DataField',
            Value : name,
        },

    },
);

annotate service.products with {
    name @Common.Label : 'name'
};

annotate service.products with {
    description @Common.Label : 'description'
};

