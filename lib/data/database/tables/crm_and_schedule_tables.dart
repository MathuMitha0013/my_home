import 'package:drift/drift.dart';

import 'property_tables.dart';

/// Customers / buyers / tenants table (`MASTER_SPEC.md` §5 & §10).
class Customers extends Table {
  @override
  String get tableName => 'customers';

  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get phone => text().withDefault(const Constant(''))();
  TextColumn get email => text().withDefault(const Constant(''))();
  TextColumn get place => text().withDefault(const Constant(''))();
  TextColumn get district => text().withDefault(const Constant(''))();
  TextColumn get lookFor => text().withDefault(const Constant('buy'))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  TextColumn get lastContactLabel => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAtUtc => dateTime()();
  DateTimeColumn get updatedAtUtc => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// 1:1 customer search & matching requirements table.
class CustomerRequirements extends Table {
  @override
  String get tableName => 'customer_requirements';

  TextColumn get id => text()();
  TextColumn get customerId => text()
      .unique()
      .references(Customers, #id, onDelete: KeyAction.cascade)();
  TextColumn get preferredCategory => text().withDefault(const Constant('land'))();
  IntColumn get minBudgetPaise => integer().withDefault(const Constant(0))();
  IntColumn get maxBudgetPaise => integer().withDefault(const Constant(0))();
  TextColumn get preferredVillagesJson =>
      text().withDefault(const Constant('[]'))();
  IntColumn get minAreaSqFtX100 => integer().withDefault(const Constant(0))();
  IntColumn get maxAreaSqFtX100 => integer().withDefault(const Constant(0))();
  TextColumn get preferredFacing => text().nullable()();
  BoolColumn get bankLoanRequired =>
      boolean().withDefault(const Constant(false))();
  TextColumn get additionalRequirements =>
      text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Customer interest links to specific properties (`interested`, `shortlisted`, `visited`, `rejected`).
class CustomerPropertyLinks extends Table {
  @override
  String get tableName => 'customer_property_links';

  TextColumn get id => text()();
  TextColumn get customerId =>
      text().references(Customers, #id, onDelete: KeyAction.cascade)();
  TextColumn get propertyId =>
      text().references(Properties, #id, onDelete: KeyAction.cascade)();
  TextColumn get interest => text().withDefault(const Constant('interested'))();
  DateTimeColumn get updatedAtUtc => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
        {customerId, propertyId},
      ];
}

/// Site visits table (`MASTER_SPEC.md` §5 & §16).
class PropertyVisits extends Table {
  @override
  String get tableName => 'property_visits';

  TextColumn get id => text()();
  TextColumn get propertyId => text()
      .nullable()
      .references(Properties, #id, onDelete: KeyAction.setNull)();
  TextColumn get propertyCode => text().withDefault(const Constant(''))();
  TextColumn get customerId => text()
      .nullable()
      .references(Customers, #id, onDelete: KeyAction.setNull)();
  TextColumn get customerName => text()();
  DateTimeColumn get visitDateUtc => dateTime()();
  TextColumn get visitTime => text().withDefault(const Constant('10:00'))();
  IntColumn get rating => integer().withDefault(const Constant(0))();
  TextColumn get outcome => text().nullable()();
  TextColumn get comments => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAtUtc => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Follow-up & payment reminders table (`MASTER_SPEC.md` §5 & §16).
class Reminders extends Table {
  @override
  String get tableName => 'reminders';

  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get reminderType => text()();
  DateTimeColumn get dueDateUtc => dateTime()();
  TextColumn get dueTime => text().nullable()();
  TextColumn get propertyId => text()
      .nullable()
      .references(Properties, #id, onDelete: KeyAction.setNull)();
  TextColumn get propertyCode => text().nullable()();
  TextColumn get customerId => text()
      .nullable()
      .references(Customers, #id, onDelete: KeyAction.setNull)();
  TextColumn get repeatMode => text().withDefault(const Constant('none'))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  BoolColumn get isDone => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAtUtc => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Brokerage deals table (`MASTER_SPEC.md` §5 & §17).
class BrokerageRecords extends Table {
  @override
  String get tableName => 'brokerage_records';

  TextColumn get id => text()();
  TextColumn get propertyId => text()
      .nullable()
      .references(Properties, #id, onDelete: KeyAction.setNull)();
  TextColumn get propertyCode => text()();
  TextColumn get payer => text().withDefault(const Constant('buyer'))();
  IntColumn get salePricePaise => integer().withDefault(const Constant(0))();
  TextColumn get commissionType =>
      text().withDefault(const Constant('percentage'))();
  RealColumn get percentageRate => real().withDefault(const Constant(0))();
  IntColumn get fixedAmountPaise => integer().withDefault(const Constant(0))();
  IntColumn get initialReceivedPaise =>
      integer().withDefault(const Constant(0))();
  TextColumn get paymentStatus => text().withDefault(const Constant('pending'))();
  DateTimeColumn get dealDateUtc => dateTime()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAtUtc => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Multiple part-payments per brokerage record (`MASTER_SPEC.md` §5 & §17).
class BrokeragePayments extends Table {
  @override
  String get tableName => 'brokerage_payments';

  TextColumn get id => text()();
  TextColumn get brokerageId => text()
      .references(BrokerageRecords, #id, onDelete: KeyAction.cascade)();
  IntColumn get amountPaise => integer()();
  DateTimeColumn get paidDateUtc => dateTime()();
  TextColumn get note => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAtUtc => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Key-value persistent app configuration, code counters, weights, and branding.
class AppSettings extends Table {
  @override
  String get tableName => 'app_settings';

  TextColumn get settingKey => text()();
  TextColumn get settingValue => text()();
  DateTimeColumn get updatedAtUtc => dateTime()();

  @override
  Set<Column> get primaryKey => {settingKey};
}

/// Recent search history persisted locally (`MASTER_SPEC.md` §11).
class RecentSearches extends Table {
  @override
  String get tableName => 'recent_searches';

  TextColumn get id => text()();
  TextColumn get queryText => text().unique()();
  DateTimeColumn get searchedAtUtc => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
