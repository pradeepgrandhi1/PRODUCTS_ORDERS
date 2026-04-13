using orderMgmtService as service from '../../srv/orders-srv';
annotate service.orders with @(
    UI.SelectionFields : [
        customerName,
        storeName,
    ]
);

annotate service.orders with {
    customerName @Common.Label : 'customerName'
};

annotate service.orders with {
    storeName @Common.Label : 'storeName'
};

