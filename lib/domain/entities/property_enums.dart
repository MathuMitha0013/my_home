/// Domain enums matching `MASTER_SPEC.md` §6 and design batches 1–3.
enum PropertyStatus {
  available,
  reserved,
  sold,
  rented,
  onHold,
  withdrawn,
}

enum PropertyPurpose {
  sale,
  rent,
  lease,
}

enum PropertyCategoryType {
  land,
  plots,
  houses,
  apartments,
  rentals,
  commercial,
  custom,
}

enum AreaUnit {
  cents,
  acres,
  sqft,
  grounds,
  sqm,
}

enum PropertySortOrder {
  newest,
  oldest,
  priceLowToHigh,
  priceHighToLow,
  areaLargeToSmall,
  nameAscending,
}

enum PropertyFacing {
  east,
  west,
  north,
  south,
  northEast,
  northWest,
  southEast,
  southWest,
}

enum DocumentStatus {
  notAvailable,
  available,
  verified,
  pending,
  missing,
}
