sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"ui5ofarp/test/integration/pages/ApartmentConsumptionsList",
	"ui5ofarp/test/integration/pages/ApartmentConsumptionsObjectPage"
], function (JourneyRunner, ApartmentConsumptionsList, ApartmentConsumptionsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('ui5ofarp') + '/test/flp.html#app-preview',
        pages: {
			onTheApartmentConsumptionsList: ApartmentConsumptionsList,
			onTheApartmentConsumptionsObjectPage: ApartmentConsumptionsObjectPage
        },
        async: true
    });

    return runner;
});

