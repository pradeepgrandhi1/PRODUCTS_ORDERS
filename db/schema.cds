namespace products.db;

using { cuid,managed } from '@sap/cds/common';

entity products : cuid {
    name: String(50);
    description: String(100);
    price: Decimal(10, 2);
    discount: Integer;
    stock: Integer;
    image: LargeBinary @Core.MediaType: 'image/jpeg';
}

entity orders : cuid,managed {
    customerName: String(40) @mandatory;
    customerMobile: String(10);
    storeName: String(20);
    netPrice: Decimal(10, 2) @mandatory;
    items: Composition of many orderItems on items.order = $self
}

entity orderItems : cuid {
    order: Association to orders;
    product: Association to products;
    quantity: Integer @mandatory;
    unitPrice: Decimal(10,2) @mandatory;
    discount: Integer @mandatory @assert.format : '^([0-5]?[0-9]|60)$';
    totalPrice: Decimal(10, 2) @mandatory;    
}