import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'database_migrations.dart';
import 'tables/crm_and_schedule_tables.dart';
import 'tables/property_tables.dart';

part 'app_database.g.dart';

/// Main encrypted-capable offline SQLite database for MY HOME (`MASTER_SPEC.md` §5).
@DriftDatabase(
  tables: [
    PropertyCategories,
    Properties,
    PropertyLocations,
    PropertyMeasurements,
    PropertyPrices,
    PropertyOwners,
    PropertyOwnerLinks,
    PropertyMedia,
    PropertyDocuments,
    PropertyFeatures,
    CustomFields,
    CustomFieldValues,
    PriceHistory,
    PropertyNotes,
    Customers,
    CustomerRequirements,
    CustomerPropertyLinks,
    PropertyVisits,
    Reminders,
    BrokerageRecords,
    BrokeragePayments,
    AppSettings,
    RecentSearches,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openDefault());

  /// Creates an isolated in-memory database for Stage 3 / CI unit & widget tests.
  factory AppDatabase.inMemory({bool logStatements = false}) {
    return AppDatabase(
      DatabaseConnection(
        NativeDatabase.memory(logStatements: logStatements),
        closeStreamsSynchronously: true,
      ),
    );
  }

  static QueryExecutor _openDefault() {
    return driftDatabase(
      name: 'my_home',
      native: const DriftNativeOptions(shareAcrossIsolates: false),
    );
  }

  @override
  int get schemaVersion => 2;

  static const String settingKeyCodeCounter = 'property_code_counter';
  static const String settingKeyMatchingWeights = 'matching_weights';

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await DatabaseSchemaExtensions.applyIndexesAndFts(this);
          await _seedSystemDefaults();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(recentSearches);
            await m.createTable(brokeragePayments);
            await DatabaseSchemaExtensions.applyIndexesAndFts(this);
            await DatabaseSchemaExtensions.rebuildFtsIndex(this);
            await _seedSystemDefaults();
          }
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON;');
        },
      );

  /// Seeds only the 6 system categories and default settings (`MASTER_SPEC.md` §4 & §20).
  ///
  /// Never seeds fake demo properties, customers, or owners.
  Future<void> _seedSystemDefaults() async {
    final now = DateTime.now().toUtc();
    const systemCats = <({
      String id,
      String slug,
      String en,
      String ta,
      int order,
    })>[
      (id: 'sys-cat-land', slug: 'land', en: 'Land', ta: 'நிலம்', order: 1),
      (id: 'sys-cat-plots', slug: 'plots', en: 'Plots', ta: 'மனைகள்', order: 2),
      (
        id: 'sys-cat-houses',
        slug: 'houses',
        en: 'Independent houses',
        ta: 'தனி வீடுகள்',
        order: 3,
      ),
      (
        id: 'sys-cat-apartments',
        slug: 'apartments',
        en: 'Apartments',
        ta: 'அடுக்குமாடி குடியிருப்புகள்',
        order: 4,
      ),
      (
        id: 'sys-cat-rentals',
        slug: 'rentals',
        en: 'Rental houses',
        ta: 'வாடகை வீடுகள்',
        order: 5,
      ),
      (
        id: 'sys-cat-commercial',
        slug: 'commercial',
        en: 'Commercial',
        ta: 'வணிகம்',
        order: 6,
      ),
    ];

    for (final c in systemCats) {
      await into(propertyCategories).insert(
        PropertyCategoriesCompanion.insert(
          id: c.id,
          nameEn: c.en,
          nameTa: Value(c.ta),
          slug: c.slug,
          isSystem: const Value(true),
          sortOrder: Value(c.order),
          createdAtUtc: now,
        ),
        mode: InsertMode.insertOrIgnore,
      );
    }

    await into(appSettings).insert(
      AppSettingsCompanion.insert(
        settingKey: settingKeyCodeCounter,
        settingValue: '0',
        updatedAtUtc: now,
      ),
      mode: InsertMode.insertOrIgnore,
    );

    await into(appSettings).insert(
      AppSettingsCompanion.insert(
        settingKey: settingKeyMatchingWeights,
        settingValue: jsonEncode(<String, int>{
          'category': 30,
          'budget': 30,
          'location': 25,
          'size': 15,
        }),
        updatedAtUtc: now,
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }

  /// Resolves the live main SQLite file path (`null` for in-memory test DBs).
  Future<String?> resolveMainDatabasePath() async {
    final rows = await customSelect('PRAGMA database_list').get();
    for (final row in rows) {
      final name = row.data['name']?.toString();
      final filePath = row.data['file']?.toString();
      if (name == 'main' && filePath != null && filePath.trim().isNotEmpty) {
        return filePath;
      }
    }
    return null;
  }

  /// Creates a transactionally consistent snapshot via `VACUUM INTO` (`MASTER_SPEC.md` §18).
  Future<File?> exportVacuumSnapshot(File targetFile) async {
    final dbPath = await resolveMainDatabasePath();
    if (dbPath == null) return null;
    if (await targetFile.exists()) {
      await targetFile.delete();
    }
    await targetFile.parent.create(recursive: true);
    final escaped = targetFile.path.replaceAll("'", "''");
    await customStatement("VACUUM INTO '$escaped'");
    return targetFile;
  }

  /// Validates a staged SQLite backup file with `PRAGMA integrity_check` before swap.
  static Future<bool> verifySqliteIntegrity(File candidateFile) async {
    if (!await candidateFile.exists()) return false;
    final prevWarn = driftRuntimeOptions.dontWarnAboutMultipleDatabases;
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    final probe = AppDatabase(NativeDatabase(candidateFile));
    try {
      final rows = await probe.customSelect('PRAGMA integrity_check').get();
      if (rows.isEmpty) return false;
      final first = rows.first.data.values.first?.toString().toLowerCase();
      return first == 'ok';
    } catch (_) {
      return false;
    } finally {
      await probe.close();
      driftRuntimeOptions.dontWarnAboutMultipleDatabases = prevWarn;
    }
  }
}
