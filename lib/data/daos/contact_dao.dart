import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/contact.dart';
import '../../domain/entities/property_enums.dart';
import '../database/app_database.dart';

/// Drift Data Access Object for customers, owners, and matching weights.
class ContactDao {
  ContactDao(this.db);

  final AppDatabase db;
  static const Uuid _uuid = Uuid();

  static T _enumByName<T extends Enum>(
    List<T> values,
    String? raw,
    T fallback,
  ) {
    if (raw == null || raw.isEmpty) return fallback;
    for (final v in values) {
      if (v.name == raw) return v;
    }
    return fallback;
  }

  Future<List<CustomerEntity>> _hydrateCustomers(List<Customer> rows) async {
    if (rows.isEmpty) return const <CustomerEntity>[];
    final ids = rows.map((r) => r.id).toList();
    final reqs = await (db.select(db.customerRequirements)
          ..where((cr) => cr.customerId.isIn(ids)))
        .get();
    final reqByCustomer = {for (final r in reqs) r.customerId: r};

    return rows.map((c) {
      final req = reqByCustomer[c.id];
      final rawVillages = req?.preferredVillagesJson ?? '[]';
      final decodedVillages = (jsonDecode(rawVillages) as List<dynamic>)
          .map((e) => e.toString())
          .toList();

      return CustomerEntity(
        id: c.id,
        name: c.name,
        phone: c.phone,
        place: c.place,
        district: c.district,
        lookFor: _enumByName(
          CustomerLookFor.values,
          c.lookFor,
          CustomerLookFor.buy,
        ),
        preferredCategory: _enumByName(
          PropertyCategoryType.values,
          req?.preferredCategory,
          PropertyCategoryType.land,
        ),
        minBudgetPaise: req?.minBudgetPaise ?? 0,
        maxBudgetPaise: req?.maxBudgetPaise ?? 0,
        preferredVillages: decodedVillages,
        minAreaSqFtX100: req?.minAreaSqFtX100 ?? 0,
        maxAreaSqFtX100: req?.maxAreaSqFtX100 ?? 0,
        lastContactLabel: c.lastContactLabel,
        notes: c.notes,
        createdAtUtc: c.createdAtUtc,
        updatedAtUtc: c.updatedAtUtc,
      );
    }).toList();
  }

  Stream<List<CustomerEntity>> watchCustomers() {
    final q = db.select(db.customers)
      ..orderBy([(c) => OrderingTerm.desc(c.updatedAtUtc)]);
    return q.watch().asyncMap(_hydrateCustomers);
  }

  Stream<CustomerEntity?> watchCustomerById(String id) {
    final q = db.select(db.customers)..where((c) => c.id.equals(id));
    return q.watchSingleOrNull().asyncMap((row) async {
      if (row == null) return null;
      final list = await _hydrateCustomers([row]);
      return list.isEmpty ? null : list.first;
    });
  }

  Future<CustomerEntity?> getCustomerById(String id) async {
    final row = await (db.select(db.customers)..where((c) => c.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return null;
    final list = await _hydrateCustomers([row]);
    return list.isEmpty ? null : list.first;
  }

  Future<CustomerEntity> saveCustomer(CustomerEntity customer) {
    return db.transaction(() async {
      final now = DateTime.now().toUtc();
      final existing = customer.id.isEmpty
          ? null
          : await (db.select(db.customers)
                ..where((c) => c.id.equals(customer.id)))
              .getSingleOrNull();
      final id = customer.id.isEmpty ? _uuid.v4() : customer.id;
      final createdAt = existing?.createdAtUtc ?? customer.createdAtUtc;
      final updatedAt = (existing == null && customer.id.isNotEmpty)
          ? customer.updatedAtUtc
          : now;

      await db.into(db.customers).insertOnConflictUpdate(
            CustomersCompanion.insert(
              id: id,
              name: customer.name,
              phone: Value(customer.phone),
              place: Value(customer.place),
              district: Value(customer.district),
              lookFor: Value(customer.lookFor.name),
              notes: Value(customer.notes),
              lastContactLabel: Value(customer.lastContactLabel),
              createdAtUtc: createdAt,
              updatedAtUtc: updatedAt,
            ),
          );

      final existingReq = await (db.select(db.customerRequirements)
            ..where((r) => r.customerId.equals(id)))
          .getSingleOrNull();
      await db.into(db.customerRequirements).insertOnConflictUpdate(
            CustomerRequirementsCompanion.insert(
              id: existingReq?.id ?? _uuid.v4(),
              customerId: id,
              preferredCategory: Value(customer.preferredCategory.name),
              minBudgetPaise: Value(customer.minBudgetPaise),
              maxBudgetPaise: Value(customer.maxBudgetPaise),
              preferredVillagesJson:
                  Value(jsonEncode(customer.preferredVillages)),
              minAreaSqFtX100: Value(customer.minAreaSqFtX100),
              maxAreaSqFtX100: Value(customer.maxAreaSqFtX100),
            ),
          );

      return (await getCustomerById(id))!;
    });
  }

  Future<List<OwnerEntity>> _hydrateOwners(List<PropertyOwner> rows) async {
    if (rows.isEmpty) return const <OwnerEntity>[];
    final ids = rows.map((r) => r.id).toList();
    final links = await (db.select(db.propertyOwnerLinks)
          ..where((l) => l.ownerId.isIn(ids)))
        .get();
    final propIds = links.map((l) => l.propertyId).toSet().toList();
    final props = propIds.isEmpty
        ? const <Property>[]
        : await (db.select(db.properties)
              ..where((p) => p.id.isIn(propIds) & p.archivedAt.isNull()))
            .get();
    final codeByProp = {for (final p in props) p.id: p.code};

    final codesByOwner = <String, List<String>>{};
    for (final link in links) {
      final code = codeByProp[link.propertyId];
      if (code != null) {
        codesByOwner.putIfAbsent(link.ownerId, () => <String>[]).add(code);
      }
    }

    return rows.map((o) {
      return OwnerEntity(
        id: o.id,
        name: o.name,
        phone: o.phone,
        alternatePhone: o.alternatePhone,
        villageOrArea: o.villageOrArea,
        district: o.district,
        linkedPropertyCodes: codesByOwner[o.id] ?? const <String>[],
        notes: o.notes,
        createdAtUtc: o.createdAtUtc,
        updatedAtUtc: o.updatedAtUtc,
      );
    }).toList();
  }

  Stream<List<OwnerEntity>> watchOwners() {
    final q = db.select(db.propertyOwners)
      ..orderBy([(o) => OrderingTerm.desc(o.updatedAtUtc)]);
    return q.watch().asyncMap(_hydrateOwners);
  }

  Stream<OwnerEntity?> watchOwnerById(String id) {
    final q = db.select(db.propertyOwners)..where((o) => o.id.equals(id));
    return q.watchSingleOrNull().asyncMap((row) async {
      if (row == null) return null;
      final list = await _hydrateOwners([row]);
      return list.isEmpty ? null : list.first;
    });
  }

  Future<OwnerEntity?> getOwnerById(String id) async {
    final row = await (db.select(db.propertyOwners)
          ..where((o) => o.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return null;
    final list = await _hydrateOwners([row]);
    return list.isEmpty ? null : list.first;
  }

  Future<OwnerEntity> saveOwner(OwnerEntity owner) {
    return db.transaction(() async {
      final now = DateTime.now().toUtc();
      final existing = owner.id.isEmpty
          ? null
          : await (db.select(db.propertyOwners)
                ..where((o) => o.id.equals(owner.id)))
              .getSingleOrNull();
      final id = owner.id.isEmpty ? _uuid.v4() : owner.id;
      final createdAt = existing?.createdAtUtc ?? owner.createdAtUtc;

      await db.into(db.propertyOwners).insertOnConflictUpdate(
            PropertyOwnersCompanion.insert(
              id: id,
              name: owner.name,
              phone: Value(owner.phone),
              alternatePhone: Value(owner.alternatePhone),
              villageOrArea: Value(owner.villageOrArea),
              district: Value(owner.district),
              notes: Value(owner.notes),
              createdAtUtc: createdAt,
              updatedAtUtc: now,
            ),
          );

      // Sync linked properties by code when provided
      if (owner.linkedPropertyCodes.isNotEmpty) {
        final props = await (db.select(db.properties)
              ..where((p) => p.code.isIn(owner.linkedPropertyCodes)))
            .get();
        for (final prop in props) {
          await db.into(db.propertyOwnerLinks).insert(
                PropertyOwnerLinksCompanion.insert(
                  id: _uuid.v4(),
                  propertyId: prop.id,
                  ownerId: id,
                  isPrimary: const Value(true),
                ),
                mode: InsertMode.insertOrIgnore,
              );
        }
      }

      return (await getOwnerById(id))!;
    });
  }

  Stream<MatchingWeights> watchMatchingWeights() {
    final q = db.select(db.appSettings)
      ..where((s) => s.settingKey.equals(AppDatabase.settingKeyMatchingWeights));
    return q.watchSingleOrNull().map((row) {
      if (row == null) return MatchingWeights.defaults;
      try {
        final map = jsonDecode(row.settingValue) as Map<String, dynamic>;
        return MatchingWeights(
          category: map['category'] as int? ?? 30,
          budget: map['budget'] as int? ?? 30,
          location: map['location'] as int? ?? 25,
          size: map['size'] as int? ?? 15,
        );
      } catch (_) {
        return MatchingWeights.defaults;
      }
    });
  }

  Future<void> saveMatchingWeights(MatchingWeights weights) async {
    await db.into(db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion.insert(
            settingKey: AppDatabase.settingKeyMatchingWeights,
            settingValue: jsonEncode(<String, int>{
              'category': weights.category,
              'budget': weights.budget,
              'location': weights.location,
              'size': weights.size,
            }),
            updatedAtUtc: DateTime.now().toUtc(),
          ),
        );
  }
}
