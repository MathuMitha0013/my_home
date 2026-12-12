import 'package:my_home/data/daos/contact_dao.dart';
import 'package:my_home/data/daos/media_dao.dart';
import 'package:my_home/data/daos/property_dao.dart';
import 'package:my_home/data/daos/schedule_dao.dart';
import 'package:my_home/data/daos/search_and_settings_dao.dart';
import 'package:my_home/data/database/app_database.dart';
import 'package:my_home/domain/entities/schedule.dart';
import 'package:my_home/domain/entities/settings.dart';
import 'test_seed.dart';

/// Opens an isolated in-memory [AppDatabase] for unit/widget tests and
/// optionally populates it with [TestSeed] fixtures.
Future<AppDatabase> createTestDatabase({
  bool seeded = true,
  DateTime? anchorToday,
}) async {
  final db = AppDatabase.inMemory();
  if (!seeded) {
    // Ensure schema & system categories are initialized immediately.
    await db.select(db.propertyCategories).get();
    return db;
  }

  final propDao = PropertyDao(db);
  final contactDao = ContactDao(db);
  final mediaDao = MediaDao(db);
  final scheduleDao = ScheduleDao(db);
  final searchDao = SearchAndSettingsDao(db);

  // Seed properties in reverse chronological order or directly.
  for (final prop in TestSeed.initialProperties) {
    await propDao.savePropertyGraph(prop);
    final mediaItems = TestSeed.buildMediaForProperty(prop);
    await mediaDao.addMediaItems(prop.id, mediaItems);
  }

  // Replace auto-linked owners from properties with exact Batch 5 owner fixtures.
  await db.delete(db.propertyOwnerLinks).go();
  await db.delete(db.propertyOwners).go();
  for (final owner in TestSeed.initialOwners) {
    await contactDao.saveOwner(owner);
  }
  for (final customer in TestSeed.initialCustomers) {
    await contactDao.saveCustomer(customer);
  }

  final today = scheduleDateOnly(anchorToday ?? DateTime.now());
  for (final rem in TestSeed.buildSeedReminders(today)) {
    await scheduleDao.saveReminder(rem);
  }
  // Keep a single canonical set of site visits linked to property IDs by code.
  await db.delete(db.propertyVisits).go();
  final propIdByCode = <String, String>{
    for (final p in TestSeed.initialProperties) p.code: p.id,
  };
  for (final visit in TestSeed.buildSeedVisits(today)) {
    await scheduleDao.saveVisit(
      visit.copyWith(propertyId: propIdByCode[visit.propertyCode]),
    );
  }
  for (final brk in TestSeed.buildSeedBrokerages(today)) {
    await scheduleDao.saveBrokerage(brk);
  }

  // Add recent searches in order so most recent appears first.
  for (final term in TestSeed.initialRecentSearches.reversed) {
    await searchDao.addRecentSearch(term);
  }

  // Seed default custom category fixture for settings/category form tests.
  await searchDao.saveCustomCategory(
    const CustomCategoryDefinition(
      id: 'cat-farmhouse',
      name: 'Farm houses',
      fields: <CustomFieldDefinition>[
        CustomFieldDefinition(id: 'f-trees', name: 'Fruit trees'),
        CustomFieldDefinition(
          id: 'f-fencing',
          name: 'Compound wall',
          type: CustomFieldType.yesNo,
        ),
        CustomFieldDefinition(
          id: 'f-well',
          name: 'Open well',
          type: CustomFieldType.yesNo,
        ),
      ],
    ),
  );

  // Seed demo agent name for seeded test fixtures only (fresh installs stay blank).
  await db.into(db.appSettings).insertOnConflictUpdate(
        AppSettingsCompanion.insert(
          settingKey: 'agent_name',
          settingValue: TestSeed.agentName,
          updatedAtUtc: DateTime.now().toUtc(),
        ),
      );

  return db;
}
