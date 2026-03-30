namespace my.energy;

@odata.draft.enabled 
entity Apartments {
  key ID          : UUID;
      apartmentNo : String(10);
      street      : String(60);
      city        : String(40);
      buildingType: Association to BuildingTypes;
      floorArea   : Decimal(6,1);     // m²
}

@odata.draft.enabled 
entity BuildingTypes {
  key code : String(3);     // e.g. APT, VIL, ROW
      name : localized String(30);
}
@odata.draft.enabled 
entity Consumption {
  key ID          : String;
      apartment   : Association to Apartments;
      readingDate : Date;
      kWh         : Decimal(9,2);
      year        : Integer;            // redundant but helpful for analytics
      month       : Integer;            // 1..12
}