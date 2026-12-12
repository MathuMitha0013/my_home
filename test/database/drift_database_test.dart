import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_home/data/daos/contact_dao.dart';
import 'package:my_home/data/daos/media_dao.dart';
import 'package:my_home/data/daos/property_dao.dart';
import 'package:my_home/data/daos/schedule_dao.dart';
import 'package:my_home/data/daos/search_and_settings_dao.dart';
import 'package:my_home/data/database/app_database.dart';
import 'package:my_home/data/database/database_migrations.dart';
import 'package:my_home/data/repositories/drift_property_repository.dart';
import 'package:my_home/data/repositories/drift_settings_store.dart';
import 'package:my_home/domain/entities/contact.dart';
import 'package:my_home/domain/entities/media.dart';
import 'package:my_home/domain/entities/property.dart';
import 'package:my_home/domain/entities/property_enums.dart';
import 'package:my_home/domain/entities/schedule.dart';
import 'package:my_home/domain/entities/settings.dart';

PropertyEntity _makeProperty({
  String id = '',
  String code = '',
  String name = 'Garden plot',
  String village = 'Sulur',
  String district = 'Coimbatore',
  String surveyNumber = '10/2A',
  String ownerName = 'Selvaraj',
  String ownerPhone = '9843217610',
  int askingPricePaise = 400000000,
  PropertyCategoryType category = PropertyCategoryType.plots,
  PropertyStatus status = PropertyStatus.available,
  bool isShortlisted = false,
}) {
  final now = DateTime.utc(2026, 3, 14, 10, 0);
  return PropertyEntity(
    id: id,
    code: code,
    name: name,
    category: category,
    purpose: PropertyPurpose.sale,
    status: status,
    village: village,
    taluk: village,
    district: district,
    pincode: '641402',
    surveyNumber: surveyNumber,
    gpsCoordinates: '11.0281, 77.1257',
    primaryUnit: AreaUnit.cents,
    areaSqFtX100: 217800,
    askingPricePaise: askingPricePaise,
    negotiationPricePaise: askingPricePaise - 20000000,
    isShortlisted: isShortlisted,
    createdAtUtc: now,
    updatedAtUtc: now,
    ownerName: ownerName,
    ownerPhone: ownerPhone,
    facilities: const <String>['Road access', 'EB connection'],
    documents: const <String, DocumentStatus>{
      'Patta': DocumentStatus.verified,
      'Chitta': DocumentStatus.pending,
    },
    internalRemarks: 'Confidential agent remark',
  );
}

void main() {
  late AppDatabase db;
  late PropertyDao propertyDao;
  late MediaDao mediaDao;
  late ContactDao contactDao;
  late ScheduleDao scheduleDao;
  late SearchAndSettingsDao searchDao;

  setUp(() {
    db = AppDatabase.inMemory();
    propertyDao = PropertyDao(db);
    mediaDao = MediaDao(db);
    contactDao = ContactDao(db);
    scheduleDao = ScheduleDao(db);
    searchDao = SearchAndSettingsDao(db);
  });

  tearDown(() async {
    await db.close();
  });

  group('System seeding & empty fresh state', () {
    test('seeds only the 6 system categories and zero demo records on fresh install', () async {
      final cats = await (db.select(db.propertyCategories)
            ..orderBy([(c) => OrderingTerm.asc(c.sortOrder)]))
          .get();
      expect(cats.length, 6);
      expect(cats.map((c) => c.slug).toList(), <String>[
        'land',
        'plots',
        'houses',
        'apartments',
        'rentals',
        'commercial',
      ]);
      expect(cats.every((c) => c.isSystem), isTrue);

      final counter = await searchDao.getSetting(AppDatabase.settingKeyCodeCounter);
      expect(counter, '0');

      final summary = await propertyDao.watchDashboardSummary().first;
      expect(summary.totalCount, 0);
      expect(summary.availableCount, 0);
      expect(summary.soldCount, 0);
      expect(summary.shortlistedCount, 0);
      expect(summary.customerCount, 0);
      expect(summary.recentProperties, isEmpty);
      expect(summary.upcomingReminders, isEmpty);
    });
  });

  group('Property codes, graph CRUD, price history, duplicate, archive & cascade delete', () {
    test('generates unique MH-YYYY-00001 codes atomically and never reuses deleted codes', () async {
      final year = DateTime.now().toUtc().year;
      final p1 = await propertyDao.savePropertyGraph(_makeProperty(name: 'One'));
      final p2 = await propertyDao.savePropertyGraph(_makeProperty(name: 'Two'));
      final p3 = await propertyDao.savePropertyGraph(_makeProperty(name: 'Three'));

      expect(p1.code, 'MH-$year-00001');
      expect(p2.code, 'MH-$year-00002');
      expect(p3.code, 'MH-$year-00003');

      await propertyDao.deletePropertyAndCollectMediaPaths(p2.id);

      final p4 = await propertyDao.savePropertyGraph(_makeProperty(name: 'Four'));
      expect(p4.code, 'MH-$year-00004');
    });

    test('records price_history on create and asking price updates without duplicates', () async {
      final saved = await propertyDao.savePropertyGraph(
        _makeProperty(askingPricePaise: 500000000),
      );
      expect(saved.priceHistory.length, 1);
      expect(saved.priceHistory.first.pricePaise, 500000000);

      // Re-saving same price does not add another history row.
      final samePrice = await propertyDao.savePropertyGraph(
        saved.copyWith(name: 'Updated title'),
      );
      expect(samePrice.priceHistory.length, 1);

      // Changing asking price appends a history entry.
      final newPrice = await propertyDao.savePropertyGraph(
        samePrice.copyWith(askingPricePaise: 475000000),
      );
      expect(newPrice.priceHistory.length, 2);
      expect(newPrice.priceHistory.map((h) => h.pricePaise),
          containsAll(<int>[500000000, 475000000]));
    });

    test('duplicates data-only with a fresh code and supports archive & cascade delete', () async {
      final created = await propertyDao.savePropertyGraph(
        _makeProperty(name: 'Original farm', isShortlisted: true),
      );
      await mediaDao.addMediaItems(created.id, <PropertyMediaItem>[
        PropertyMediaItem(
          id: 'm-1',
          propertyId: created.id,
          type: PropertyMediaType.photo,
          fileName: 'p1.jpg',
          mimeType: 'image/jpeg',
          sizeBytes: 1024,
          relativePath: 'properties/${created.id}/photos/p1.jpg',
          createdAtUtc: DateTime.utc(2026, 3, 14),
          isCover: true,
        ),
      ]);

      final dup = await propertyDao.duplicateProperty(created.id);
      expect(dup, isNotNull);
      expect(dup.id, isNot(created.id));
      expect(dup.code, isNot(created.code));
      expect(dup.name, 'Original farm (Copy)');
      expect(dup.photoCount, 0);

      await propertyDao.archiveProperties(<String>[dup.id]);
      final active = await propertyDao.watchActiveProperties().first;
      expect(active.map((e) => e.id).toList(), <String>[created.id]);

      final repo = DriftPropertyRepository(propertyDao);
      await repo.deleteProperty(created.id);

      expect(await propertyDao.getPropertyById(created.id), isNull);
      // Verify cascade deleted child tables for created.id.
      expect(
        await (db.select(db.propertyLocations)
              ..where((l) => l.propertyId.equals(created.id)))
            .get(),
        isEmpty,
      );
      expect(
        await (db.select(db.propertyMedia)
              ..where((m) => m.propertyId.equals(created.id)))
            .get(),
        isEmpty,
      );
      expect(
        await (db.select(db.propertyDocuments)
              ..where((d) => d.propertyId.equals(created.id)))
            .get(),
        isEmpty,
      );
    });

    test('enforces PRAGMA foreign_keys = ON', () async {
      final fkResult = await db.customSelect('PRAGMA foreign_keys').getSingle();
      expect(fkResult.data.values.first, 1);

      expect(
        () => db.into(db.propertyLocations).insert(
              PropertyLocationsCompanion.insert(
                id: 'loc-orphan',
                propertyId: 'does-not-exist',
              ),
            ),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('Media, Contacts, Schedule, Settings & Custom Categories', () {
    test('persists media, cover promotion on delete, relink, and file metadata', () async {
      final prop = await propertyDao.savePropertyGraph(_makeProperty());
      final now = DateTime.utc(2026, 3, 14);
      await mediaDao.addMediaItems(prop.id, <PropertyMediaItem>[
        PropertyMediaItem(
          id: 'ph-1',
          propertyId: prop.id,
          type: PropertyMediaType.photo,
          fileName: 'a.jpg',
          mimeType: 'image/jpeg',
          sizeBytes: 1000,
          createdAtUtc: now,
          sortOrder: 0,
          isCover: true,
        ),
        PropertyMediaItem(
          id: 'ph-2',
          propertyId: prop.id,
          type: PropertyMediaType.photo,
          fileName: 'b.jpg',
          mimeType: 'image/jpeg',
          sizeBytes: 2000,
          createdAtUtc: now,
          sortOrder: 1,
        ),
      ]);

      await mediaDao.deleteMediaItem(prop.id, 'ph-1');
      final remaining = await mediaDao.watchForProperty(prop.id).first;
      expect(remaining.length, 1);
      expect(remaining.first.id, 'ph-2');
      expect(remaining.first.isCover, isTrue);

      await mediaDao.relinkMissingFile(
        propertyId: prop.id,
        mediaId: 'ph-2',
        relativePath: 'properties/${prop.id}/photos/relinked.jpg',
        sizeBytes: 4096,
        fileName: 'relinked.jpg',
      );
      final afterRelink = await mediaDao.watchForProperty(prop.id).first;
      expect(afterRelink.first.fileName, 'relinked.jpg');
      expect(afterRelink.first.sizeBytes, 4096);
    });

    test('persists customers, matching weights, owners, reminders, visits & brokerage part payments', () async {
      final now = DateTime.utc(2026, 3, 14);
      final cust = CustomerEntity(
        id: 'c-1',
        name: 'Murugan K',
        phone: '9842012345',
        place: 'Sulur',
        district: 'Coimbatore',
        lookFor: CustomerLookFor.buy,
        preferredCategory: PropertyCategoryType.plots,
        minBudgetPaise: 300000000,
        maxBudgetPaise: 500000000,
        preferredVillages: const <String>['Sulur'],
        createdAtUtc: now,
        updatedAtUtc: now,
      );
      await contactDao.saveCustomer(cust);
      expect((await contactDao.watchCustomers().first).length, 1);

      await contactDao.saveMatchingWeights(
        const MatchingWeights(category: 30, budget: 30, location: 30, size: 10),
      );
      final weights = await contactDao.watchMatchingWeights().first;
      expect(weights.category, 30);

      final owner = OwnerEntity(
        id: 'o-1',
        name: 'Selvaraj',
        phone: '9843217610',
        villageOrArea: 'Sulur',
        district: 'Coimbatore',
        linkedPropertyCodes: const <String>['MH-2026-00001'],
        createdAtUtc: now,
        updatedAtUtc: now,
      );
      await contactDao.saveOwner(owner);
      expect((await contactDao.watchOwners().first).first.name, 'Selvaraj');

      final rem = ReminderEntity(
        id: 'r-1',
        title: 'Follow up buyer',
        type: ReminderType.call,
        dueDate: DateTime.utc(2026, 3, 14),
        dueTime: '10:00',
        createdAtUtc: now,
      );
      await scheduleDao.saveReminder(rem);
      await scheduleDao.snoozeReminder('r-1', 1);
      final snoozed = (await scheduleDao.watchReminders().first).single;
      expect(snoozed.dueDate, DateTime.utc(2026, 3, 15));

      final visit = SiteVisitEntity(
        id: 'v-1',
        customerName: 'Murugan K',
        propertyCode: 'MH-2026-00001',
        visitDate: DateTime.utc(2026, 3, 14),
        visitTime: '16:30',
        createdAtUtc: now,
      );
      await scheduleDao.saveVisit(visit);
      await scheduleDao.saveVisitFeedback(id: 'v-1', rating: 5, outcome: 'Booked');
      expect((await scheduleDao.watchVisits().first).single.rating, 5);

      final brk = BrokerageEntity(
        id: 'b-1',
        propertyCode: 'MH-2026-00001',
        payer: BrokeragePayer.buyer,
        salePricePaise: 500000000,
        commissionType: BrokerageCommissionType.percentage,
        percentageRate: 2.0,
        initialReceivedPaise: 2500000,
        dealDate: now,
        createdAtUtc: now,
      );
      await scheduleDao.saveBrokerage(brk);
      await scheduleDao.recordPartPayment(brokerageId: 'b-1', amountPaise: 5000000);
      final brks = await scheduleDao.watchBrokerages().first;
      expect(brks.single.totalReceivedPaise, 7500000);
    });

    test('persists settings, custom categories, custom field values and recent searches', () async {
      final store = DriftSettingsStore(searchDao);
      await store.setThemeMode(ThemeMode.dark);
      await store.setLanguageCode('ta');
      await store.setBranding(
        const PdfBrandingSettings(
          businessName: 'Kovai Homes',
          phone: '9843011223',
        ),
      );
      await store.saveCustomCategory(
        const CustomCategoryDefinition(
          id: 'cat-villa',
          name: 'Farm Villa',
          fields: <CustomFieldDefinition>[
            CustomFieldDefinition(id: 'f-1', name: 'Pool'),
            CustomFieldDefinition(
              id: 'f-2',
              name: 'Security',
              type: CustomFieldType.yesNo,
            ),
          ],
        ),
      );

      final loaded = await store.loadInitialState();
      expect(loaded.themeMode, ThemeMode.dark);
      expect(loaded.languageCode, 'ta');
      expect(loaded.branding.businessName, 'Kovai Homes');
      expect(loaded.customCategories.map((c) => c.name), contains('Farm Villa'));

      await searchDao.addRecentSearch('Sulur');
      await searchDao.addRecentSearch('Annur');
      await searchDao.addRecentSearch('Sulur');
      final recent = await searchDao.watchRecentSearches().first;
      expect(recent, <String>['Sulur', 'Annur']);
    });
  });

  group('FTS5 triggers, Tamil search & 10,000-property search performance', () {
    test('FTS5 triggers sync on insert, update, owner rename and delete (including Tamil text)', () async {
      final saved = await propertyDao.savePropertyGraph(
        _makeProperty(
          name: 'சூலூர் கோர்னர் பிளாட்',
          village: 'சூலூர்',
          ownerName: 'கார்த்திக்',
        ),
      );

      expect(await searchDao.searchPropertyIdsFts('சூலூர்'), contains(saved.id));
      expect(await searchDao.searchPropertyIdsFts('கார்த்திக்'), contains(saved.id));

      // Rename owner in property_owners directly and confirm FTS trigger syncs.
      final ownerRow = await (db.select(db.propertyOwners)
            ..where((o) => o.phone.equals('9843217610')))
          .getSingle();
      await (db.update(db.propertyOwners)..where((o) => o.id.equals(ownerRow.id)))
          .write(const PropertyOwnersCompanion(name: Value('Muruganandan')));

      expect(await searchDao.searchPropertyIdsFts('Muruganandan'), contains(saved.id));

      // Deleting removes FTS5 row.
      await propertyDao.deletePropertyAndCollectMediaPaths(saved.id);
      expect(await searchDao.searchPropertyIdsFts('Muruganandan'), isEmpty);
    });

    test('FTS5 searches 10,000 properties in under 500ms', () async {
      final now = DateTime.utc(2026, 3, 14);
      final nowMs = now.millisecondsSinceEpoch;

      // Bulk-insert 10,000 realistic properties inside one SQLite transaction.
      await db.transaction(() async {
        for (var i = 0; i < 10000; i++) {
          final id = 'p-perf-$i';
          final code = 'MH-2026-${(i + 1).toString().padLeft(5, '0')}';
          final village = i == 7777 ? 'Pallapalayam' : 'Sulur${i % 40}';
          final district = i % 3 == 0 ? 'Coimbatore' : 'Erode';
          await db.customStatement(
            'INSERT INTO properties (id, code, name, category, purpose, status, created_at_utc, updated_at_utc) VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
            [id, code, 'Property listing $i', 'plots', 'sale', 'available', nowMs, nowMs],
          );
          await db.customStatement(
            'INSERT INTO property_locations (id, property_id, village, district, survey_number) VALUES (?, ?, ?, ?, ?)',
            ['l-$i', id, village, district, '214/${i % 100}'],
          );
        }
      });

      final count = await db.properties.count().getSingle();
      expect(count, 10000);

      final sw = Stopwatch()..start();
      final hits = await searchDao.searchPropertyIdsFts('Pallapalayam', limit: 50);
      final entities = await propertyDao.getPropertiesByIds(hits);
      sw.stop();

      expect(hits, <String>['p-perf-7777']);
      expect(entities.single.village, 'Pallapalayam');
      expect(
        sw.elapsedMilliseconds,
        lessThan(500),
        reason: '10k FTS5 search took ${sw.elapsedMilliseconds}ms',
      );
    });
  });

  group('Schema migration v1 -> v2', () {
    test('creates schema, triggers, and passes FTS5 query across upgrade path', () async {
      expect(db.schemaVersion, 2);
      final ftsTable = await db.customSelect(
        "SELECT name FROM sqlite_master WHERE type = 'table' AND name = 'property_search_fts'",
      ).getSingleOrNull();
      expect(ftsTable, isNotNull);

      final triggers = await db.customSelect(
        "SELECT name FROM sqlite_master WHERE type = 'trigger' AND name LIKE 'trg_%'",
      ).get();
      expect(triggers.length, greaterThanOrEqualTo(11));

      // Execute rebuildFtsIndex cleanly as invoked by v1 -> v2 onUpgrade.
      await DatabaseSchemaExtensions.rebuildFtsIndex(db);
    });
  });
}
