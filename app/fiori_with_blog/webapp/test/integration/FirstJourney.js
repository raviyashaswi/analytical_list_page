sap.ui.define([
    "sap/ui/test/opaQunit",
    "./pages/JourneyRunner"
], function (opaTest, runner) {
    "use strict";

    function journey() {
        QUnit.module("First journey");

        opaTest("Start application", function (Given, When, Then) {
            Given.iStartMyApp();

            Then.onTheApartmentConsumptionsList.iSeeThisPage();
            Then.onTheApartmentConsumptionsList.onFilterBar().iCheckFilterField("ID");
            Then.onTheApartmentConsumptionsList.onFilterBar().iCheckFilterField("apartmentNo");
            Then.onTheApartmentConsumptionsList.onFilterBar().iCheckFilterField("city");
            Then.onTheApartmentConsumptionsList.onTable().iCheckColumns(7, {"ID":{"header":"ID"},"apartmentNo":{"header":"apartmentNo"},"city":{"header":"city"},"buildingType":{"header":"buildingType"},"buildingTypeName":{"header":"buildingTypeName"},"floorArea":{"header":"floorArea"},"readingDate":{"header":"readingDate"}});

        });


        opaTest("Navigate to ObjectPage", function (Given, When, Then) {
            // Note: this test will fail if the ListReport page doesn't show any data
            
            When.onTheApartmentConsumptionsList.onFilterBar().iExecuteSearch();
            
            Then.onTheApartmentConsumptionsList.onTable().iCheckRows();

            When.onTheApartmentConsumptionsList.onTable().iPressRow(0);
            Then.onTheApartmentConsumptionsObjectPage.iSeeThisPage();

        });

        opaTest("Teardown", function (Given, When, Then) { 
            // Cleanup
            Given.iTearDownMyApp();
        });
    }

    runner.run([journey]);
});