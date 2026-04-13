sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/products/products/test/integration/pages/productsList",
	"com/products/products/test/integration/pages/productsObjectPage"
], function (JourneyRunner, productsList, productsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/products/products') + '/test/flp.html#app-preview',
        pages: {
			onTheproductsList: productsList,
			onTheproductsObjectPage: productsObjectPage
        },
        async: true
    });

    return runner;
});

