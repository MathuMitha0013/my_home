import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/settings.dart';
import '../database/app_database.dart';

/// Drift DAO for FTS5 property search, recent search history, settings, and custom categories.
class SearchAndSettingsDao {
  SearchAndSettingsDao(this.db);

  final AppDatabase db;
  static const Uuid _uuid = Uuid();

  /// Builds a safe FTS5 prefix MATCH expression (`"term1"* AND "term2"*`).
  static String buildFtsQuery(String rawQuery) {
    final cleaned = rawQuery
        .replaceAll(RegExp(r'[^\p{L}\p{N}]+', unicode: true), ' ')
        .trim();
    if (cleaned.isEmpty) return '';
    final tokens = cleaned.split(RegExp(r'\s+')).where((t) => t.isNotEmpty);
    return tokens.map((t) => '"${t.replaceAll('"', '')}"*').join(' AND ');
  }

  /// Queries `property_search_fts` returning ranked matching property IDs.
  Future<List<String>> searchPropertyIdsFts(
    String rawQuery, {
    int limit = 200,
    int offset = 0,
  }) async {
    final matchExpr = buildFtsQuery(rawQuery);
    if (matchExpr.isEmpty) return const <String>[];

    final rows = await db.customSelect(
      '''
      SELECT property_id
      FROM property_search_fts
      WHERE property_search_fts MATCH ?
      ORDER BY bm25(property_search_fts)
      LIMIT ? OFFSET ?
      ''',
      variables: [
        Variable.withString(matchExpr),
        Variable.withInt(limit),
        Variable.withInt(offset),
      ],
    ).get();

    return rows.map((r) => r.read<String>('property_id')).toList();
  }

  Stream<List<String>> watchRecentSearches({int limit = 6}) {
    final q = db.select(db.recentSearches)
      ..orderBy([(r) => OrderingTerm.desc(r.searchedAtUtc)])
      ..limit(limit);
    return q.watch().map((rows) => rows.map((r) => r.queryText).toList());
  }

  Future<void> addRecentSearch(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;
    await db.transaction(() async {
      await (db.delete(db.recentSearches)
            ..where((r) => r.queryText.lower().equals(trimmed.toLowerCase())))
          .go();
      final latest = await (db.select(db.recentSearches)
            ..orderBy([(r) => OrderingTerm.desc(r.searchedAtUtc)])
            ..limit(1))
          .getSingleOrNull();
      final nowSec = DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000;
      final latestSec = latest == null
          ? -1
          : latest.searchedAtUtc.millisecondsSinceEpoch ~/ 1000;
      final tsSec = nowSec <= latestSec ? latestSec + 1 : nowSec;
      final ts = DateTime.fromMillisecondsSinceEpoch(tsSec * 1000, isUtc: true);
      await db.into(db.recentSearches).insert(
            RecentSearchesCompanion.insert(
              id: _uuid.v4(),
              queryText: trimmed,
              searchedAtUtc: ts,
            ),
          );
    });
  }

  Future<void> removeRecentSearch(String query) async {
    await (db.delete(db.recentSearches)
          ..where((r) => r.queryText.equals(query)))
        .go();
  }

  Future<void> clearRecentSearches() async {
    await db.delete(db.recentSearches).go();
  }

  Future<String?> getSetting(String key) async {
    final row = await (db.select(db.appSettings)
          ..where((s) => s.settingKey.equals(key)))
        .getSingleOrNull();
    return row?.settingValue;
  }

  Future<void> setSetting(String key, String value) async {
    await db.into(db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion.insert(
            settingKey: key,
            settingValue: value,
            updatedAtUtc: DateTime.now().toUtc(),
          ),
        );
  }

  Future<void> deleteSetting(String key) async {
    await (db.delete(db.appSettings)..where((s) => s.settingKey.equals(key)))
        .go();
  }

  Future<Map<String, String>> loadAllSettings() async {
    final rows = await db.select(db.appSettings).get();
    return <String, String>{for (final r in rows) r.settingKey: r.settingValue};
  }

  Future<List<CustomCategoryDefinition>> loadCustomCategories() async {
    final cats = await (db.select(db.propertyCategories)
          ..where((c) => c.isSystem.equals(false))
          ..orderBy([(c) => OrderingTerm.asc(c.sortOrder)]))
        .get();
    if (cats.isEmpty) return const <CustomCategoryDefinition>[];

    final catIds = cats.map((c) => c.id).toList();
    final fields = await (db.select(db.customFields)
          ..where((f) => f.categoryId.isIn(catIds))
          ..orderBy([(f) => OrderingTerm.asc(f.sortOrder)]))
        .get();
    final fieldsByCat = <String, List<CustomFieldDefinition>>{};
    for (final f in fields) {
      final type = CustomFieldType.values.firstWhere(
        (t) => t.name == f.fieldType,
        orElse: () => CustomFieldType.text,
      );
      fieldsByCat.putIfAbsent(f.categoryId, () => <CustomFieldDefinition>[]).add(
            CustomFieldDefinition(
              id: f.id,
              name: f.name,
              type: type,
              required: f.isRequired,
            ),
          );
    }

    return cats
        .map(
          (c) => CustomCategoryDefinition(
            id: c.id,
            name: c.nameEn,
            fields: fieldsByCat[c.id] ?? const <CustomFieldDefinition>[],
          ),
        )
        .toList();
  }

  Future<void> saveCustomCategory(CustomCategoryDefinition category) {
    return db.transaction(() async {
      final slug = category.name
          .trim()
          .toLowerCase()
          .replaceAll(RegExp(r'[^a-z0-9]+'), '-');
      await db.into(db.propertyCategories).insertOnConflictUpdate(
            PropertyCategoriesCompanion.insert(
              id: category.id,
              nameEn: category.name.trim(),
              slug: '$slug-${category.id.hashCode & 0xfff}',
              isSystem: const Value(false),
              createdAtUtc: DateTime.now().toUtc(),
            ),
          );
      await (db.delete(db.customFields)
            ..where((f) => f.categoryId.equals(category.id)))
          .go();
      for (var i = 0; i < category.fields.length; i++) {
        final f = category.fields[i];
        await db.into(db.customFields).insert(
              CustomFieldsCompanion.insert(
                id: f.id,
                categoryId: category.id,
                name: f.name.trim(),
                fieldType: f.type.name,
                isRequired: Value(f.required),
                sortOrder: Value(i),
              ),
            );
      }
    });
  }

  Future<void> deleteCustomCategory(String categoryId) async {
    await (db.delete(db.propertyCategories)
          ..where((c) => c.id.equals(categoryId) & c.isSystem.equals(false)))
        .go();
  }
}
