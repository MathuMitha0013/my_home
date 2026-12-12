import 'package:drift/drift.dart';

/// User-defined and system property categories (`MASTER_SPEC.md` §5).
class PropertyCategories extends Table {
  @override
  String get tableName => 'property_categories';

  TextColumn get id => text()();
  TextColumn get nameEn => text()();
  TextColumn get nameTa => text().withDefault(const Constant(''))();
  TextColumn get slug => text().unique()();
  BoolColumn get isSystem => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAtUtc => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Core property listing table (`MASTER_SPEC.md` §4 & §5).
class Properties extends Table {
  @override
  String get tableName => 'properties';

  TextColumn get id => text()();
  TextColumn get code => text().unique()();
  TextColumn get name => text()();
  TextColumn get category => text()();
  TextColumn get customCategoryId => text()
      .nullable()
      .references(PropertyCategories, #id, onDelete: KeyAction.setNull)();
  TextColumn get purpose => text()();
  TextColumn get status => text()();
  TextColumn get description => text().withDefault(const Constant(''))();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
  BoolColumn get isShortlisted =>
      boolean().withDefault(const Constant(false))();
  IntColumn get photoCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get archivedAt => dateTime().nullable()();
  DateTimeColumn get createdAtUtc => dateTime()();
  DateTimeColumn get updatedAtUtc => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// 1:1 property location table (`property_id` UNIQUE FK -> `properties.id`).
class PropertyLocations extends Table {
  @override
  String get tableName => 'property_locations';

  TextColumn get id => text()();
  TextColumn get propertyId => text()
      .unique()
      .references(Properties, #id, onDelete: KeyAction.cascade)();
  TextColumn get stateName => text().withDefault(const Constant('Tamil Nadu'))();
  TextColumn get district => text().withDefault(const Constant(''))();
  TextColumn get taluk => text().withDefault(const Constant(''))();
  TextColumn get city => text().withDefault(const Constant(''))();
  TextColumn get village => text().withDefault(const Constant(''))();
  TextColumn get streetArea => text().withDefault(const Constant(''))();
  TextColumn get pincode => text().withDefault(const Constant(''))();
  TextColumn get landmark => text().withDefault(const Constant(''))();
  TextColumn get surveyNumber => text().withDefault(const Constant(''))();
  TextColumn get gpsCoordinates => text().withDefault(const Constant(''))();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  TextColumn get mapLink => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}

/// 1:1 property measurements & structural attributes table.
class PropertyMeasurements extends Table {
  @override
  String get tableName => 'property_measurements';

  TextColumn get id => text()();
  TextColumn get propertyId => text()
      .unique()
      .references(Properties, #id, onDelete: KeyAction.cascade)();
  TextColumn get primaryUnit => text()();
  IntColumn get areaSqFtX100 => integer().withDefault(const Constant(0))();
  IntColumn get builtUpSqFtX100 => integer().nullable()();
  IntColumn get carpetSqFtX100 => integer().nullable()();
  IntColumn get udsSqFtX100 => integer().nullable()();
  RealColumn get landAreaCents => real().withDefault(const Constant(0))();
  RealColumn get frontageFt => real().nullable()();
  TextColumn get dimensions => text().withDefault(const Constant(''))();
  TextColumn get facing => text().nullable()();
  TextColumn get roadWidthFt => text().withDefault(const Constant(''))();
  TextColumn get roadAccess => text().withDefault(const Constant(''))();
  TextColumn get landShape => text().withDefault(const Constant(''))();
  TextColumn get bedrooms => text().withDefault(const Constant(''))();
  TextColumn get bathrooms => text().withDefault(const Constant(''))();
  TextColumn get bhk => text().withDefault(const Constant(''))();
  TextColumn get floors => text().withDefault(const Constant(''))();
  TextColumn get floorNumber => text().withDefault(const Constant(''))();
  TextColumn get totalFloors => text().withDefault(const Constant(''))();
  TextColumn get buildingAgeYears => text().withDefault(const Constant(''))();
  TextColumn get parking => text().withDefault(const Constant(''))();
  TextColumn get furnishing => text().withDefault(const Constant(''))();
  TextColumn get preferredTenant => text().withDefault(const Constant(''))();
  TextColumn get commercialType => text().withDefault(const Constant(''))();
  TextColumn get projectName => text().withDefault(const Constant(''))();
  TextColumn get plotNumber => text().withDefault(const Constant(''))();
  TextColumn get layoutName => text().withDefault(const Constant(''))();
  TextColumn get flatNumber => text().withDefault(const Constant(''))();
  TextColumn get builderName => text().withDefault(const Constant(''))();
  TextColumn get reraNumber => text().withDefault(const Constant(''))();
  TextColumn get leaseDuration => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}

/// 1:1 property pricing table storing all money amounts as integer paise.
class PropertyPrices extends Table {
  @override
  String get tableName => 'property_prices';

  TextColumn get id => text()();
  TextColumn get propertyId => text()
      .unique()
      .references(Properties, #id, onDelete: KeyAction.cascade)();
  IntColumn get askingPricePaise => integer().withDefault(const Constant(0))();
  IntColumn get negotiationPricePaise =>
      integer().withDefault(const Constant(0))();
  IntColumn get guidelineValuePaise =>
      integer().withDefault(const Constant(0))();
  IntColumn get marketValuePaise => integer().withDefault(const Constant(0))();
  IntColumn get advancePaise => integer().withDefault(const Constant(0))();
  IntColumn get maintenancePaise => integer().withDefault(const Constant(0))();
  IntColumn get securityDepositPaise =>
      integer().withDefault(const Constant(0))();
  IntColumn get expectedRentPaise => integer().withDefault(const Constant(0))();
  RealColumn get brokeragePercent => real().withDefault(const Constant(0))();
  BoolColumn get bankLoanAvailable =>
      boolean().withDefault(const Constant(false))();
  TextColumn get bankName => text().withDefault(const Constant(''))();
  TextColumn get loanNotes => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Property owners directory (`MASTER_SPEC.md` §5 & §10).
class PropertyOwners extends Table {
  @override
  String get tableName => 'property_owners';

  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get phone => text().withDefault(const Constant(''))();
  TextColumn get whatsapp => text().withDefault(const Constant(''))();
  TextColumn get alternatePhone => text().withDefault(const Constant(''))();
  TextColumn get address => text().withDefault(const Constant(''))();
  TextColumn get villageOrArea => text().withDefault(const Constant(''))();
  TextColumn get district => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAtUtc => dateTime()();
  DateTimeColumn get updatedAtUtc => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// M:N join table linking properties and owners.
class PropertyOwnerLinks extends Table {
  @override
  String get tableName => 'property_owner_links';

  TextColumn get id => text()();
  TextColumn get propertyId =>
      text().references(Properties, #id, onDelete: KeyAction.cascade)();
  TextColumn get ownerId =>
      text().references(PropertyOwners, #id, onDelete: KeyAction.cascade)();
  BoolColumn get isPrimary => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
        {propertyId, ownerId},
      ];
}

/// Relative file metadata for property photos, videos, and PDF documents.
class PropertyMedia extends Table {
  @override
  String get tableName => 'property_media';

  TextColumn get id => text()();
  TextColumn get propertyId =>
      text().references(Properties, #id, onDelete: KeyAction.cascade)();
  TextColumn get mediaType => text()();
  TextColumn get relativePath => text()();
  TextColumn get thumbnailPath => text().withDefault(const Constant(''))();
  TextColumn get fileName => text()();
  TextColumn get mimeType => text()();
  TextColumn get documentTypeLabel => text().withDefault(const Constant(''))();
  TextColumn get caption => text().withDefault(const Constant(''))();
  IntColumn get sizeBytes => integer().withDefault(const Constant(0))();
  IntColumn get durationMs => integer().withDefault(const Constant(0))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  BoolColumn get isCover => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAtUtc => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Legal document verification checklist per property (`Patta`, `Chitta`, `EC`, etc.).
class PropertyDocuments extends Table {
  @override
  String get tableName => 'property_documents';

  TextColumn get id => text()();
  TextColumn get propertyId =>
      text().references(Properties, #id, onDelete: KeyAction.cascade)();
  TextColumn get docName => text()();
  TextColumn get status => text()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  TextColumn get legalVerificationStatus =>
      text().withDefault(const Constant('not_checked'))();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
        {propertyId, docName},
      ];
}

/// Amenities / utility features per property (`Electricity`, `Borewell`, etc.).
class PropertyFeatures extends Table {
  @override
  String get tableName => 'property_features';

  TextColumn get id => text()();
  TextColumn get propertyId =>
      text().references(Properties, #id, onDelete: KeyAction.cascade)();
  TextColumn get featureName => text()();
  TextColumn get featureValue => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
        {propertyId, featureName},
      ];
}

/// Schema definitions for custom category fields (`MASTER_SPEC.md` §5 & §7).
class CustomFields extends Table {
  @override
  String get tableName => 'custom_fields';

  TextColumn get id => text()();
  TextColumn get categoryId => text()
      .references(PropertyCategories, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  TextColumn get fieldType => text()();
  BoolColumn get isRequired => boolean().withDefault(const Constant(false))();
  TextColumn get optionsJson => text().withDefault(const Constant('[]'))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Values saved for custom fields on individual properties.
class CustomFieldValues extends Table {
  @override
  String get tableName => 'custom_field_values';

  TextColumn get id => text()();
  TextColumn get propertyId =>
      text().references(Properties, #id, onDelete: KeyAction.cascade)();
  TextColumn get fieldId =>
      text().references(CustomFields, #id, onDelete: KeyAction.cascade)();
  TextColumn get valueText => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
        {propertyId, fieldId},
      ];
}

/// Price & status audit trail recorded automatically on price/status updates.
class PriceHistory extends Table {
  @override
  String get tableName => 'price_history';

  TextColumn get id => text()();
  TextColumn get propertyId =>
      text().references(Properties, #id, onDelete: KeyAction.cascade)();
  IntColumn get pricePaise => integer()();
  TextColumn get statusSnapshot => text().withDefault(const Constant(''))();
  DateTimeColumn get recordedAtUtc => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Private and general notes attached to properties.
class PropertyNotes extends Table {
  @override
  String get tableName => 'property_notes';

  TextColumn get id => text()();
  TextColumn get propertyId =>
      text().references(Properties, #id, onDelete: KeyAction.cascade)();
  TextColumn get noteText => text().withDefault(const Constant(''))();
  BoolColumn get isPrivate => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAtUtc => dateTime()();
  DateTimeColumn get updatedAtUtc => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
