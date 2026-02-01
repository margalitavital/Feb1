sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"contracts/test/integration/pages/PurchaseContractsList",
	"contracts/test/integration/pages/PurchaseContractsObjectPage"
], function (JourneyRunner, PurchaseContractsList, PurchaseContractsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('contracts') + '/test/flpSandbox.html#contracts-tile',
        pages: {
			onThePurchaseContractsList: PurchaseContractsList,
			onThePurchaseContractsObjectPage: PurchaseContractsObjectPage
        },
        async: true
    });

    return runner;
});

