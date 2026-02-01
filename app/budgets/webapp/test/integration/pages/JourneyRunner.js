sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"budgets/test/integration/pages/ContractBudgetsList",
	"budgets/test/integration/pages/ContractBudgetsObjectPage"
], function (JourneyRunner, ContractBudgetsList, ContractBudgetsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('budgets') + '/test/flpSandbox.html#budgets-tile',
        pages: {
			onTheContractBudgetsList: ContractBudgetsList,
			onTheContractBudgetsObjectPage: ContractBudgetsObjectPage
        },
        async: true
    });

    return runner;
});

