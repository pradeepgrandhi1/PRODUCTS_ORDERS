sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/demo/orders/test/integration/pages/ordersList",
	"com/demo/orders/test/integration/pages/ordersObjectPage",
	"com/demo/orders/test/integration/pages/orderItemsObjectPage"
], function (JourneyRunner, ordersList, ordersObjectPage, orderItemsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/demo/orders') + '/test/flp.html#app-preview',
        pages: {
			onTheordersList: ordersList,
			onTheordersObjectPage: ordersObjectPage,
			onTheorderItemsObjectPage: orderItemsObjectPage
        },
        async: true
    });

    return runner;
});

