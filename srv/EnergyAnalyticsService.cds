using my.energy as my from '../db/schema';

service EnergyAnalyticsService {
  entity Apartments            as projection on my.Apartments;
  entity BuildingTypes         as projection on my.BuildingTypes;
  @odata.draft.bypass
  entity ApartmentConsumptions as projection on my.Consumption{
    key ID,
        @readonly apartment.apartmentNo,
        @readonly apartment.city,
        @readonly apartment.buildingType.code as buildingType,
        @readonly apartment.buildingType.name as buildingTypeName,
        @readonly apartment.floorArea as floorArea,
        readingDate,
        kWh
  };

}
