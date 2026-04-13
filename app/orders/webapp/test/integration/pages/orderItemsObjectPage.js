sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'com.demo.orders',
            componentId: 'orderItemsObjectPage',
            contextPath: '/orders/items'
        },
        CustomPageDefinitions
    );
});