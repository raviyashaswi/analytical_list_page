using EnergyAnalyticsService.ApartmentConsumptions from './EnergyAnalyticsService';

annotate ApartmentConsumptions with @(
  UI: {
  HeaderInfo                : {
    TypeName      : 'Apartment Consumption Report',
    TypeNamePlural: 'Apartment Consumption Reports',
    ImageUrl      : 'sap-icon://building',
    Title         : {
      $Type: 'UI.DataField',
      Value: ID
    },
    Description   : {
      $Type: 'UI.DataField',
      Value: apartmentNo
    },
  },


  HeaderFacets              : [
    {
      $Type : 'UI.ReferenceFacet',
      Label : 'Main Info',
      Target: '@UI.FieldGroup#HeaderDetails1'
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : 'Building Info',
      Target: '@UI.FieldGroup#HeaderDetails2'
    }
  ],

  Facets                    : [
    {
      $Type : 'UI.ReferenceFacet',
      Label : 'Consumption Details',
      Target: '@UI.FieldGroup#Main'
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : 'Consumption duplicate',
      Target: '@UI.LineItem#duplicateTable'
    }
  ],

  FieldGroup #HeaderDetails1: {Data: [
    {
      Value: kWh,
      Label: 'kWh'
    },
    {
      Value: apartmentNo,
      Label: 'Apartment No'
    },
    {
      Value: city,
      Label: 'City'
    }
  ]},

  FieldGroup #HeaderDetails2: {Data: [
    {
      Value: buildingType,
      Label: 'Building Type Code'
    },
    {
      Value: buildingTypeName,
      Label: 'Building Type Name'
    },
    {
      Value: floorArea,
      Label: 'Floor Area (m²)'
    },
    {
      Value: readingDate,
      Label: 'Reading Date'
    }
  ]},

  FieldGroup #Main          : {Data: [
    {Value: kWh}
  ]},


});

annotate ApartmentConsumptions with @(UI.LineItem #duplicateTable: [
  {
    $Type: 'UI.DataField',
    Value: ID
  },
  {
    $Type         : 'UI.DataFieldWithIntentBasedNavigation',
    Value         : apartmentNo,
    SemanticObject: 'Apartment',
    Action        : 'display'
  },
  {
    $Type: 'UI.DataField',
    Value: city
  },
  {
    $Type: 'UI.DataField',
    Value: buildingType
  },
  {
    $Type: 'UI.DataField',
    Value: buildingTypeName
  },
  {
    $Type: 'UI.DataField',
    Value: floorArea
  },
  {
    $Type: 'UI.DataField',
    Value: readingDate
  },
  {
    $Type: 'UI.DataField',
    Value: kWh
  }
]);

annotate ApartmentConsumptions with @(

  Aggregation.ApplySupported                  : {
    Transformations       : [
      'aggregate',
      'topcount',
      'bottomcount',
      'identity',
      'concat',
      'groupby',
      'filter',
      'search'
    ],


    GroupableProperties   : [
      ID,
      apartmentNo,
      city,
      buildingType,
      buildingTypeName,
      floorArea,
      readingDate
    ],

    AggregatableProperties: [
      {
        $Type   : 'Aggregation.AggregatablePropertyType',
        Property: kWh
      },
      {
        $Type   : 'Aggregation.AggregatablePropertyType',
        Property: floorArea
      }
    ]


  },

  Analytics.AggregatedProperty #totalkWh      : {
    $Type               : 'Analytics.AggregatedPropertyType',
    AggregatableProperty: kWh,
    AggregationMethod   : 'sum',
    Name                : 'totalkWh',
    ![@Common.Label]    : 'Total kWh'
  },
  Analytics.AggregatedProperty #totalFloorArea: {
    $Type               : 'Analytics.AggregatedPropertyType',
    AggregatableProperty: floorArea,
    AggregationMethod   : 'sum',
    Name                : 'totalFloorArea',
    ![@Common.Label]    : 'Total Floor Area'
  }

) {
  kWh @Aggregation.default: #SUM;
};


annotate ApartmentConsumptions with @(
  UI.Chart              : {
    $Type              : 'UI.ChartDefinitionType',
    Title              : 'Consumption by Apartment',
    ChartType          : #Column,


    Dimensions         : [apartmentNo],

    DimensionAttributes: [{
      $Type    : 'UI.ChartDimensionAttributeType',
      Dimension: apartmentNo,
      Role     : #Category
    }],

    DynamicMeasures    : [
      ![@Analytics.AggregatedProperty#totalkWh],
      ![@Analytics.AggregatedProperty#totalFloorArea]
    ],

    MeasureAttributes  : [
      {
        $Type         : 'UI.ChartMeasureAttributeType',
        DynamicMeasure: ![@Analytics.AggregatedProperty#totalkWh],
        Role          : #Axis1
      },
      {
        $Type         : 'UI.ChartMeasureAttributeType',
        DynamicMeasure: ![@Analytics.AggregatedProperty#totalFloorArea],
        Role          : #Axis1
      }
    ]


  },

  UI.PresentationVariant: {
    $Type         : 'UI.PresentationVariantType',
    Visualizations: ['@UI.Chart']
  }
);


annotate ApartmentConsumptions with @(
  UI.Chart #city                : {
    $Type          : 'UI.ChartDefinitionType',
    ChartType      : #Bar,
    Dimensions     : [city],
    DynamicMeasures: [ ![@Analytics.AggregatedProperty#totalkWh] ]
  },
  UI.PresentationVariant #pvCity: {
    $Type         : 'UI.PresentationVariantType',
    Visualizations: ['@UI.Chart#city']
  }
) {
  city @Common.ValueList #vlCity: {
    $Type                       : 'Common.ValueListType',
    CollectionPath              : 'ApartmentConsumptions',
    Parameters                  : [{
      $Type            : 'Common.ValueListParameterInOut',
      ValueListProperty: 'city',
      LocalDataProperty: city
    }],
    PresentationVariantQualifier: 'pvCity'
  }
};

// ---- APARTMENT ----
annotate ApartmentConsumptions with @(
  UI.Chart #apartmentNo              : {
    $Type          : 'UI.ChartDefinitionType',
    ChartType      : #Bar,
    Dimensions     : [apartmentNo],
    DynamicMeasures: [ ![@Analytics.AggregatedProperty#totalkWh] ]
  },
  UI.PresentationVariant #pvApartment: {
    $Type         : 'UI.PresentationVariantType',
    Visualizations: ['@UI.Chart#apartmentNo']
  }
) {
  apartmentNo @Common.ValueList #vlApartment: {
    $Type                       : 'Common.ValueListType',
    CollectionPath              : 'ApartmentConsumptions',
    Parameters                  : [{
      $Type            : 'Common.ValueListParameterInOut',
      ValueListProperty: 'apartmentNo',
      LocalDataProperty: apartmentNo
    }],
    PresentationVariantQualifier: 'pvApartment'
  }
};

annotate ApartmentConsumptions with @(
  UI.Chart #floorArea                : {
    $Type          : 'UI.ChartDefinitionType',
    ChartType      : #Bar,
    Dimensions     : [floorArea],
    DynamicMeasures: [ ![@Analytics.AggregatedProperty#totalFloorArea] ]
  },

  UI.PresentationVariant #pvfloorArea: {
    $Type         : 'UI.PresentationVariantType',
    Visualizations: ['@UI.Chart#floorArea']
  }
) {
  floorArea @Common.ValueList #vlfloorArea: {
    $Type                       : 'Common.ValueListType',
    CollectionPath              : 'ApartmentConsumptions',
    Parameters                  : [{
      $Type            : 'Common.ValueListParameterInOut',
      ValueListProperty: 'floorArea',
      LocalDataProperty: floorArea
    }],
    PresentationVariantQualifier: 'pvfloorArea'
  }
};

// ---- DATE ----
annotate ApartmentConsumptions with @(
  UI.Chart #readingDate         : {
    $Type          : 'UI.ChartDefinitionType',
    ChartType      : #Line,
    Dimensions     : [readingDate],
    DynamicMeasures: [ ![@Analytics.AggregatedProperty#totalkWh] ]
  },
  UI.PresentationVariant #pvDate: {
    $Type         : 'UI.PresentationVariantType',
    Visualizations: ['@UI.Chart#readingDate']
  }
) {
  readingDate @Common.ValueList #vlDate: {
    $Type                       : 'Common.ValueListType',
    CollectionPath              : 'ApartmentConsumptions',
    Parameters                  : [{
      $Type            : 'Common.ValueListParameterInOut',
      ValueListProperty: 'readingDate',
      LocalDataProperty: readingDate
    }],
    PresentationVariantQualifier: 'pvDate'
  }
};


annotate ApartmentConsumptions {
  apartmentNo @(Common.ValueList: {
    $Type         : 'Common.ValueListType',
    CollectionPath: 'ApartmentConsumptions',

    Parameters    : [{
      $Type            : 'Common.ValueListParameterInOut',
      ValueListProperty: 'apartmentNo',
      LocalDataProperty: apartmentNo
    }]
  });
};

annotate ApartmentConsumptions with @(

  UI.SelectionFields: [
    apartmentNo,
    city,
    readingDate
  ],

  UI.LineItem       : [
    {
      $Type: 'UI.DataField',
      Value: ID
    },
    {
      $Type: 'UI.DataField',
      Value: apartmentNo
    },
    {
      $Type: 'UI.DataField',
      Value: city
    },
    {
      $Type: 'UI.DataField',
      Value: buildingType
    },
    {
      $Type: 'UI.DataField',
      Value: buildingTypeName
    },
    {
      $Type: 'UI.DataField',
      Value: floorArea
    },
    {
      $Type: 'UI.DataField',
      Value: readingDate
    }
  ]

);
