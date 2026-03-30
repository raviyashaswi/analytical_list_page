sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"fioriwithblog/test/integration/pages/ApartmentConsumptionsList",
	"fioriwithblog/test/integration/pages/ApartmentConsumptionsObjectPage"
], function (JourneyRunner, ApartmentConsumptionsList, ApartmentConsumptionsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('fioriwithblog') + '/test/flp.html#app-preview',
        pages: {
			onTheApartmentConsumptionsList: ApartmentConsumptionsList,
			onTheApartmentConsumptionsObjectPage: ApartmentConsumptionsObjectPage
        },
        async: true
    });

    return runner;
});

