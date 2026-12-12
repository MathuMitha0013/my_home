import 'package:drift/drift.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/property.dart';
import '../../domain/entities/property_enums.dart';
import '../database/app_database.dart';

/// Drift Data Access Object for normalized property graphs and dashboard counts.
class PropertyDao {
  PropertyDao(this.db);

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

  /// Generates the next monotonic `MH-YYYY-00001` property code inside a transaction.
  Future<String> generateNextCodeTx(DateTime nowUtc) async {
    final existing = await (db.select(db.appSettings)
          ..where((s) => s.settingKey.equals(AppDatabase.settingKeyCodeCounter)))
        .getSingleOrNull();
    final current = int.tryParse(existing?.settingValue ?? '0') ?? 0;
    final next = current + 1;
    await db.into(db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion.insert(
            settingKey: AppDatabase.settingKeyCodeCounter,
            settingValue: next.toString(),
            updatedAtUtc: nowUtc,
          ),
        );
    final seq = next.toString().padLeft(5, '0');
    return 'MH-${nowUtc.year}-$seq';
  }

  Future<List<PropertyEntity>> _hydrateProperties(
    List<Property> rows,
  ) async {
    if (rows.isEmpty) return const <PropertyEntity>[];
    final ids = rows.map((r) => r.id).toList();

    final locations = await (db.select(db.propertyLocations)
          ..where((l) => l.propertyId.isIn(ids)))
        .get();
    final measurements = await (db.select(db.propertyMeasurements)
          ..where((m) => m.propertyId.isIn(ids)))
        .get();
    final prices = await (db.select(db.propertyPrices)
          ..where((p) => p.propertyId.isIn(ids)))
        .get();
    final ownerLinks = await (db.select(db.propertyOwnerLinks)
          ..where((ol) => ol.propertyId.isIn(ids)))
        .get();
    final ownerIds = ownerLinks.map((l) => l.ownerId).toSet().toList();
    final owners = ownerIds.isEmpty
        ? const <PropertyOwner>[]
        : await (db.select(db.propertyOwners)
              ..where((o) => o.id.isIn(ownerIds)))
            .get();
    final docs = await (db.select(db.propertyDocuments)
          ..where((d) => d.propertyId.isIn(ids)))
        .get();
    final features = await (db.select(db.propertyFeatures)
          ..where((f) => f.propertyId.isIn(ids)))
        .get();
    final notes = await (db.select(db.propertyNotes)
          ..where((n) => n.propertyId.isIn(ids)))
        .get();
    final visits = await (db.select(db.propertyVisits)
          ..where((v) => v.propertyId.isIn(ids))
          ..orderBy([(v) => OrderingTerm.desc(v.visitDateUtc)]))
        .get();
    final histories = await (db.select(db.priceHistory)
          ..where((h) => h.propertyId.isIn(ids))
          ..orderBy([(h) => OrderingTerm.desc(h.recordedAtUtc)]))
        .get();
    final customFieldRows = await (db.select(db.customFieldValues)
          ..where((v) => v.propertyId.isIn(ids)))
        .get();
    final customCatIds = rows
        .map((r) => r.customCategoryId)
        .whereType<String>()
        .where((id) => id.isNotEmpty)
        .toSet()
        .toList();
    final customCats = customCatIds.isEmpty
        ? const <PropertyCategory>[]
        : await (db.select(db.propertyCategories)
              ..where((c) => c.id.isIn(customCatIds)))
            .get();

    final locByProp = {for (final l in locations) l.propertyId: l};
    final measByProp = {for (final m in measurements) m.propertyId: m};
    final priceByProp = {for (final p in prices) p.propertyId: p};
    final ownerById = {for (final o in owners) o.id: o};

    final ownerByProp = <String, PropertyOwner>{};
    for (final link in ownerLinks) {
      final owner = ownerById[link.ownerId];
      if (owner != null && (!ownerByProp.containsKey(link.propertyId) || link.isPrimary)) {
        ownerByProp[link.propertyId] = owner;
      }
    }

    final docsByProp = <String, Map<String, DocumentStatus>>{};
    for (final d in docs) {
      docsByProp.putIfAbsent(d.propertyId, () => <String, DocumentStatus>{})[d.docName] =
          _enumByName(DocumentStatus.values, d.status, DocumentStatus.pending);
    }

    final featsByProp = <String, List<String>>{};
    for (final f in features) {
      featsByProp.putIfAbsent(f.propertyId, () => <String>[]).add(f.featureName);
    }

    final remarksByProp = <String, String>{};
    final notesByProp = <String, List<PropertyNoteItem>>{};
    for (final n in notes) {
      if (n.isPrivate && n.noteText.isNotEmpty && !remarksByProp.containsKey(n.propertyId)) {
        remarksByProp[n.propertyId] = n.noteText;
      } else if (!n.isPrivate && n.noteText.isNotEmpty) {
        notesByProp.putIfAbsent(n.propertyId, () => <PropertyNoteItem>[]).add(
              PropertyNoteItem(
                id: n.id,
                text: n.noteText,
                dateLabel: DateFormat('dd MMM yyyy').format(n.createdAtUtc.toLocal()),
                isPrivate: false,
              ),
            );
      }
    }

    final customValuesByProp = <String, Map<String, String>>{};
    for (final v in customFieldRows) {
      customValuesByProp
          .putIfAbsent(v.propertyId, () => <String, String>{})[v.fieldId] = v.valueText;
    }
    final customCatNameById = {for (final c in customCats) c.id: c.nameEn};

    final visitsByProp = <String, List<PropertyVisitItem>>{};
    for (final v in visits) {
      final d = v.visitDateUtc.toLocal();
      final label = DateFormat('dd MMM yyyy').format(d);
      final fb = v.outcome?.isNotEmpty == true
          ? v.outcome!
          : (v.comments.isNotEmpty ? v.comments : 'Scheduled');
      visitsByProp.putIfAbsent(v.propertyId!, () => <PropertyVisitItem>[]).add(
            PropertyVisitItem(
              customerName: v.customerName,
              dateLabel: label,
              feedback: fb,
            ),
          );
    }

    final histByProp = <String, List<PropertyPriceHistoryItem>>{};
    for (final h in histories) {
      final d = h.recordedAtUtc.toLocal();
      histByProp.putIfAbsent(h.propertyId, () => <PropertyPriceHistoryItem>[]).add(
            PropertyPriceHistoryItem(
              dateLabel: DateFormat('dd MMM yyyy').format(d),
              pricePaise: h.pricePaise,
              statusSnapshot: h.statusSnapshot,
            ),
          );
    }

    return rows.map((r) {
      final l = locByProp[r.id];
      final m = measByProp[r.id];
      final pr = priceByProp[r.id];
      final owner = ownerByProp[r.id];

      return PropertyEntity(
        id: r.id,
        code: r.code,
        name: r.name,
        category: _enumByName(
          PropertyCategoryType.values,
          r.category,
          PropertyCategoryType.land,
        ),
        purpose: _enumByName(
          PropertyPurpose.values,
          r.purpose,
          PropertyPurpose.sale,
        ),
        status: _enumByName(
          PropertyStatus.values,
          r.status,
          PropertyStatus.available,
        ),
        village: l?.village ?? '',
        taluk: l?.taluk ?? '',
        district: l?.district ?? '',
        pincode: l?.pincode ?? '',
        surveyNumber: l?.surveyNumber ?? '',
        gpsCoordinates: l?.gpsCoordinates ?? '',
        primaryUnit: _enumByName(
          AreaUnit.values,
          m?.primaryUnit,
          AreaUnit.cents,
        ),
        areaSqFtX100: m?.areaSqFtX100 ?? 0,
        askingPricePaise: pr?.askingPricePaise ?? 0,
        negotiationPricePaise:
            (pr?.negotiationPricePaise ?? 0) == 0 ? null : pr!.negotiationPricePaise,
        isFavorite: r.isFavorite,
        isShortlisted: r.isShortlisted,
        isArchived: r.archivedAt != null,
        createdAtUtc: r.createdAtUtc,
        updatedAtUtc: r.updatedAtUtc,
        builtUpSqFtX100: m?.builtUpSqFtX100 ?? 0,
        carpetSqFtX100: m?.carpetSqFtX100 ?? 0,
        landAreaCents: m?.landAreaCents ?? 0,
        frontageFt: m?.frontageFt ?? 0,
        dimensions: m?.dimensions ?? '',
        facing: _enumByName(PropertyFacing.values, m?.facing, PropertyFacing.east),
        projectName: m?.projectName ?? '',
        bedrooms: m?.bedrooms ?? '',
        bathrooms: m?.bathrooms ?? '',
        floors: m?.floors ?? '',
        floor: m?.floorNumber ?? '',
        totalFloors: m?.totalFloors ?? '',
        buildingAgeYears: m?.buildingAgeYears ?? '',
        parking: m?.parking ?? '',
        furnishing: m?.furnishing ?? '',
        preferredTenant: m?.preferredTenant ?? '',
        commercialType: m?.commercialType ?? '',
        facilities: featsByProp[r.id] ?? const <String>[],
        documents: docsByProp[r.id] ?? const <String, DocumentStatus>{},
        brokeragePercent: pr?.brokeragePercent ?? 0,
        advancePaise: pr?.advancePaise ?? 0,
        maintenancePaise: pr?.maintenancePaise ?? 0,
        securityDepositPaise: pr?.securityDepositPaise ?? 0,
        expectedRentPaise: pr?.expectedRentPaise ?? 0,
        ownerName: owner?.name ?? '',
        ownerPhone: owner?.phone ?? '',
        ownerAltPhone: owner?.alternatePhone ?? '',
        internalRemarks: remarksByProp[r.id] ?? '',
        photoCount: r.photoCount,
        visits: visitsByProp[r.id] ?? const <PropertyVisitItem>[],
        priceHistory: histByProp[r.id] ?? const <PropertyPriceHistoryItem>[],
        customCategoryId: r.customCategoryId,
        customCategoryName:
            r.customCategoryId != null ? (customCatNameById[r.customCategoryId!] ?? '') : '',
        customFieldValues: customValuesByProp[r.id] ?? const <String, String>{},
        description: r.description,
        city: l?.city ?? '',
        streetArea: l?.streetArea ?? '',
        landmark: l?.landmark ?? '',
        mapLink: l?.mapLink ?? '',
        latitude: l?.latitude,
        longitude: l?.longitude,
        udsSqFtX100: m?.udsSqFtX100 ?? 0,
        roadWidthFt: m?.roadWidthFt ?? '',
        roadAccess: m?.roadAccess ?? '',
        landShape: m?.landShape ?? '',
        plotNumber: m?.plotNumber ?? '',
        layoutName: m?.layoutName ?? '',
        flatNumber: m?.flatNumber ?? '',
        builderName: m?.builderName ?? '',
        reraNumber: m?.reraNumber ?? '',
        leaseDuration: m?.leaseDuration ?? '',
        guidelineValuePaise: pr?.guidelineValuePaise ?? 0,
        marketValuePaise: pr?.marketValuePaise ?? 0,
        bankLoanAvailable: pr?.bankLoanAvailable ?? false,
        bankName: pr?.bankName ?? '',
        loanNotes: pr?.loanNotes ?? '',
        notes: notesByProp[r.id] ?? const <PropertyNoteItem>[],
      );
    }).toList();
  }

  Stream<List<PropertyEntity>> watchActiveProperties({
    PropertyCategoryType? category,
    PropertySortOrder sortOrder = PropertySortOrder.newest,
    bool archivedOnly = false,
  }) {
    final query = db.select(db.properties);
    if (archivedOnly) {
      query.where((p) => p.archivedAt.isNotNull());
    } else {
      query.where((p) => p.archivedAt.isNull());
    }
    if (category != null) {
      query.where((p) => p.category.equals(category.name));
    }
    query.orderBy([(p) => OrderingTerm.desc(p.createdAtUtc)]);

    return query.watch().asyncMap((rows) async {
      final hydrated = await _hydrateProperties(rows);
      if (hydrated.length > 1) {
        switch (sortOrder) {
          case PropertySortOrder.newest:
            hydrated.sort((a, b) => b.createdAtUtc.compareTo(a.createdAtUtc));
          case PropertySortOrder.oldest:
            hydrated.sort((a, b) => a.createdAtUtc.compareTo(b.createdAtUtc));
          case PropertySortOrder.priceLowToHigh:
            hydrated.sort(
              (a, b) => a.askingPricePaise.compareTo(b.askingPricePaise),
            );
          case PropertySortOrder.priceHighToLow:
            hydrated.sort(
              (a, b) => b.askingPricePaise.compareTo(a.askingPricePaise),
            );
          case PropertySortOrder.areaLargeToSmall:
            hydrated.sort(
              (a, b) =>
                  b.effectiveAreaSqFtX100.compareTo(a.effectiveAreaSqFtX100),
            );
          case PropertySortOrder.nameAscending:
            hydrated.sort(
              (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
            );
        }
      }
      return hydrated;
    });
  }

  Stream<PropertyEntity?> watchPropertyById(String id) {
    final q = db.select(db.properties)..where((p) => p.id.equals(id));
    return q.watchSingleOrNull().asyncMap((row) async {
      if (row == null) return null;
      final list = await _hydrateProperties([row]);
      return list.isEmpty ? null : list.first;
    });
  }

  Future<PropertyEntity?> getPropertyById(String id) async {
    final row = await (db.select(db.properties)..where((p) => p.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return null;
    final list = await _hydrateProperties([row]);
    return list.isEmpty ? null : list.first;
  }

  Future<List<PropertyEntity>> getPropertiesByIds(List<String> ids) async {
    if (ids.isEmpty) return const <PropertyEntity>[];
    final rows = await (db.select(db.properties)
          ..where((p) => p.id.isIn(ids) & p.archivedAt.isNull()))
        .get();
    return _hydrateProperties(rows);
  }

  Future<PropertyEntity> savePropertyGraph(PropertyEntity entity) {
    return db.transaction(() async {
      final now = DateTime.now().toUtc();
      final existing = entity.id.isEmpty
          ? null
          : await (db.select(db.properties)
                ..where((p) => p.id.equals(entity.id)))
              .getSingleOrNull();

      final propId = entity.id.isEmpty ? _uuid.v4() : entity.id;
      final code = entity.code.isEmpty
          ? await generateNextCodeTx(now)
          : entity.code;
      final createdAt = existing?.createdAtUtc ?? entity.createdAtUtc;

      await db.into(db.properties).insertOnConflictUpdate(
            PropertiesCompanion.insert(
              id: propId,
              code: code,
              name: entity.name,
              category: entity.category.name,
              customCategoryId: Value(entity.customCategoryId),
              purpose: entity.purpose.name,
              status: entity.status.name,
              description: Value(entity.description),
              isFavorite: Value(entity.isFavorite),
              isShortlisted: Value(entity.isShortlisted),
              photoCount: Value(entity.photoCount),
              archivedAt: Value(entity.isArchived ? now : null),
              createdAtUtc: createdAt,
              updatedAtUtc: now,
            ),
          );

      final existingLoc = await (db.select(db.propertyLocations)
            ..where((l) => l.propertyId.equals(propId)))
          .getSingleOrNull();
      await db.into(db.propertyLocations).insertOnConflictUpdate(
            PropertyLocationsCompanion.insert(
              id: existingLoc?.id ?? _uuid.v4(),
              propertyId: propId,
              district: Value(entity.district),
              taluk: Value(entity.taluk),
              city: Value(entity.city),
              village: Value(entity.village),
              streetArea: Value(entity.streetArea),
              pincode: Value(entity.pincode),
              landmark: Value(entity.landmark),
              surveyNumber: Value(entity.surveyNumber),
              gpsCoordinates: Value(entity.gpsCoordinates),
              latitude: Value(entity.latitude),
              longitude: Value(entity.longitude),
              mapLink: Value(entity.mapLink),
            ),
          );

      final existingMeas = await (db.select(db.propertyMeasurements)
            ..where((m) => m.propertyId.equals(propId)))
          .getSingleOrNull();
      await db.into(db.propertyMeasurements).insertOnConflictUpdate(
            PropertyMeasurementsCompanion.insert(
              id: existingMeas?.id ?? _uuid.v4(),
              propertyId: propId,
              primaryUnit: entity.primaryUnit.name,
              areaSqFtX100: Value(entity.areaSqFtX100),
              builtUpSqFtX100: Value(entity.builtUpSqFtX100),
              carpetSqFtX100: Value(entity.carpetSqFtX100),
              udsSqFtX100: Value(entity.udsSqFtX100),
              landAreaCents: Value(entity.landAreaCents),
              frontageFt: Value(entity.frontageFt),
              dimensions: Value(entity.dimensions),
              facing: Value(entity.facing.name),
              roadWidthFt: Value(entity.roadWidthFt),
              roadAccess: Value(entity.roadAccess),
              landShape: Value(entity.landShape),
              projectName: Value(entity.projectName),
              plotNumber: Value(entity.plotNumber),
              layoutName: Value(entity.layoutName),
              flatNumber: Value(entity.flatNumber),
              builderName: Value(entity.builderName),
              reraNumber: Value(entity.reraNumber),
              leaseDuration: Value(entity.leaseDuration),
              bedrooms: Value(entity.bedrooms),
              bathrooms: Value(entity.bathrooms),
              floors: Value(entity.floors),
              floorNumber: Value(entity.floor),
              totalFloors: Value(entity.totalFloors),
              buildingAgeYears: Value(entity.buildingAgeYears),
              parking: Value(entity.parking),
              furnishing: Value(entity.furnishing),
              preferredTenant: Value(entity.preferredTenant),
              commercialType: Value(entity.commercialType),
            ),
          );

      final existingPrice = await (db.select(db.propertyPrices)
            ..where((pr) => pr.propertyId.equals(propId)))
          .getSingleOrNull();
      await db.into(db.propertyPrices).insertOnConflictUpdate(
            PropertyPricesCompanion.insert(
              id: existingPrice?.id ?? _uuid.v4(),
              propertyId: propId,
              askingPricePaise: Value(entity.askingPricePaise),
              negotiationPricePaise: Value(entity.negotiationPricePaise ?? 0),
              guidelineValuePaise: Value(entity.guidelineValuePaise),
              marketValuePaise: Value(entity.marketValuePaise),
              brokeragePercent: Value(entity.brokeragePercent),
              advancePaise: Value(entity.advancePaise),
              maintenancePaise: Value(entity.maintenancePaise),
              securityDepositPaise: Value(entity.securityDepositPaise),
              expectedRentPaise: Value(entity.expectedRentPaise),
              bankLoanAvailable: Value(entity.bankLoanAvailable),
              bankName: Value(entity.bankName),
              loanNotes: Value(entity.loanNotes),
            ),
          );

      final priceChanged = existingPrice == null ||
          existingPrice.askingPricePaise != entity.askingPricePaise;
      if (priceChanged && entity.askingPricePaise > 0) {
        if (existingPrice == null && entity.priceHistory.isNotEmpty) {
          for (final item in entity.priceHistory) {
            await db.into(db.priceHistory).insert(
                  PriceHistoryCompanion.insert(
                    id: _uuid.v4(),
                    propertyId: propId,
                    pricePaise: item.pricePaise,
                    statusSnapshot: Value(entity.status.name),
                    recordedAtUtc: createdAt,
                  ),
                );
          }
        } else {
          await db.into(db.priceHistory).insert(
                PriceHistoryCompanion.insert(
                  id: _uuid.v4(),
                  propertyId: propId,
                  pricePaise: entity.askingPricePaise,
                  statusSnapshot: Value(entity.status.name),
                  recordedAtUtc: now,
                ),
              );
        }
      }

      // Sync documents
      await (db.delete(db.propertyDocuments)
            ..where((d) => d.propertyId.equals(propId)))
          .go();
      for (final entry in entity.documents.entries) {
        await db.into(db.propertyDocuments).insert(
              PropertyDocumentsCompanion.insert(
                id: _uuid.v4(),
                propertyId: propId,
                docName: entry.key,
                status: entry.value.name,
              ),
            );
      }

      // Sync features
      await (db.delete(db.propertyFeatures)
            ..where((f) => f.propertyId.equals(propId)))
          .go();
      for (final feat in entity.facilities) {
        if (feat.trim().isEmpty) continue;
        await db.into(db.propertyFeatures).insert(
              PropertyFeaturesCompanion.insert(
                id: _uuid.v4(),
                propertyId: propId,
                featureName: feat.trim(),
              ),
              mode: InsertMode.insertOrIgnore,
            );
      }

      // Sync private remarks note
      await (db.delete(db.propertyNotes)
            ..where((n) => n.propertyId.equals(propId) & n.isPrivate.equals(true)))
          .go();
      if (entity.internalRemarks.trim().isNotEmpty) {
        await db.into(db.propertyNotes).insert(
              PropertyNotesCompanion.insert(
                id: _uuid.v4(),
                propertyId: propId,
                noteText: Value(entity.internalRemarks),
                isPrivate: const Value(true),
                createdAtUtc: createdAt,
                updatedAtUtc: now,
              ),
            );
      }

      // Sync custom field values
      await (db.delete(db.customFieldValues)
            ..where((v) => v.propertyId.equals(propId)))
          .go();
      for (final entry in entity.customFieldValues.entries) {
        if (entry.value.trim().isEmpty) continue;
        await db.into(db.customFieldValues).insert(
              CustomFieldValuesCompanion.insert(
                id: _uuid.v4(),
                propertyId: propId,
                fieldId: entry.key,
                valueText: Value(entry.value.trim()),
              ),
              mode: InsertMode.insertOrIgnore,
            );
      }

      // Sync owner link
      if (entity.ownerName.trim().isNotEmpty ||
          entity.ownerPhone.trim().isNotEmpty) {
        PropertyOwner? owner;
        if (entity.ownerPhone.trim().isNotEmpty) {
          owner = await (db.select(db.propertyOwners)
                ..where((o) => o.phone.equals(entity.ownerPhone.trim()))
                ..limit(1))
              .getSingleOrNull();
        }
        owner ??= await (db.select(db.propertyOwners)
              ..where((o) => o.name.equals(entity.ownerName.trim()))
              ..limit(1))
            .getSingleOrNull();

        final ownerId = owner?.id ?? _uuid.v4();
        await db.into(db.propertyOwners).insertOnConflictUpdate(
              PropertyOwnersCompanion.insert(
                id: ownerId,
                name: entity.ownerName.trim().isEmpty
                    ? entity.ownerPhone.trim()
                    : entity.ownerName.trim(),
                phone: Value(entity.ownerPhone.trim()),
                alternatePhone: Value(entity.ownerAltPhone.trim()),
                villageOrArea: Value(entity.village),
                district: Value(entity.district),
                createdAtUtc: owner?.createdAtUtc ?? createdAt,
                updatedAtUtc: now,
              ),
            );
        await (db.delete(db.propertyOwnerLinks)
              ..where((ol) => ol.propertyId.equals(propId)))
            .go();
        await db.into(db.propertyOwnerLinks).insert(
              PropertyOwnerLinksCompanion.insert(
                id: _uuid.v4(),
                propertyId: propId,
                ownerId: ownerId,
                isPrimary: const Value(true),
              ),
            );
      }

      // Persist seeded initial visits if inserting a brand-new property with visits
      if (existing == null && entity.visits.isNotEmpty) {
        for (final v in entity.visits) {
          await db.into(db.propertyVisits).insert(
                PropertyVisitsCompanion.insert(
                  id: _uuid.v4(),
                  propertyId: Value(propId),
                  propertyCode: Value(code),
                  customerName: v.customerName,
                  visitDateUtc: createdAt,
                  outcome: Value(v.feedback),
                  createdAtUtc: createdAt,
                ),
              );
        }
      }

      return (await getPropertyById(propId))!;
    });
  }

  Future<void> toggleFavorite(String id) async {
    await db.transaction(() async {
      final row = await (db.select(db.properties)..where((p) => p.id.equals(id)))
          .getSingleOrNull();
      if (row == null) return;
      await (db.update(db.properties)..where((p) => p.id.equals(id))).write(
        PropertiesCompanion(
          isFavorite: Value(!row.isFavorite),
          updatedAtUtc: Value(DateTime.now().toUtc()),
        ),
      );
    });
  }

  Future<void> toggleShortlisted(String id) async {
    await db.transaction(() async {
      final row = await (db.select(db.properties)..where((p) => p.id.equals(id)))
          .getSingleOrNull();
      if (row == null) return;
      await (db.update(db.properties)..where((p) => p.id.equals(id))).write(
        PropertiesCompanion(
          isShortlisted: Value(!row.isShortlisted),
          updatedAtUtc: Value(DateTime.now().toUtc()),
        ),
      );
    });
  }

  Future<void> updateStatus(String id, PropertyStatus status) async {
    await db.transaction(() async {
      final now = DateTime.now().toUtc();
      final priceRow = await (db.select(db.propertyPrices)
            ..where((p) => p.propertyId.equals(id)))
          .getSingleOrNull();
      await (db.update(db.properties)..where((p) => p.id.equals(id))).write(
        PropertiesCompanion(
          status: Value(status.name),
          updatedAtUtc: Value(now),
        ),
      );
      await db.into(db.priceHistory).insert(
            PriceHistoryCompanion.insert(
              id: _uuid.v4(),
              propertyId: id,
              pricePaise: priceRow?.askingPricePaise ?? 0,
              statusSnapshot: Value(status.name),
              recordedAtUtc: now,
            ),
          );
    });
  }

  Future<void> unarchiveProperties(List<String> ids) async {
    if (ids.isEmpty) return;
    final now = DateTime.now().toUtc();
    await (db.update(db.properties)..where((p) => p.id.isIn(ids))).write(
      PropertiesCompanion(
        archivedAt: const Value(null),
        updatedAtUtc: Value(now),
      ),
    );
  }

  Future<void> addPropertyNote(
    String propertyId,
    String text, {
    bool isPrivate = false,
  }) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    final now = DateTime.now().toUtc();
    await db.transaction(() async {
      await db.into(db.propertyNotes).insert(
            PropertyNotesCompanion.insert(
              id: _uuid.v4(),
              propertyId: propertyId,
              noteText: Value(trimmed),
              isPrivate: Value(isPrivate),
              createdAtUtc: now,
              updatedAtUtc: now,
            ),
          );
      await (db.update(db.properties)..where((p) => p.id.equals(propertyId)))
          .write(PropertiesCompanion(updatedAtUtc: Value(now)));
    });
  }

  Future<void> deletePropertyNote(String noteId) async {
    await db.transaction(() async {
      final existing = await (db.select(db.propertyNotes)
            ..where((n) => n.id.equals(noteId)))
          .getSingleOrNull();
      await (db.delete(db.propertyNotes)..where((n) => n.id.equals(noteId))).go();
      if (existing != null) {
        await (db.update(db.properties)
              ..where((p) => p.id.equals(existing.propertyId)))
            .write(PropertiesCompanion(updatedAtUtc: Value(DateTime.now().toUtc())));
      }
    });
  }

  Future<PropertyEntity> duplicateProperty(String id) async {
    final original = await getPropertyById(id);
    if (original == null) {
      throw StateError('Property $id not found');
    }
    final copy = original.copyWith(
      id: '',
      code: '',
      name: '${original.name} (Copy)',
      photoCount: 0,
      visits: const <PropertyVisitItem>[],
      priceHistory: const <PropertyPriceHistoryItem>[],
    );
    return savePropertyGraph(copy);
  }

  Future<void> archiveProperties(List<String> ids) async {
    if (ids.isEmpty) return;
    final now = DateTime.now().toUtc();
    await (db.update(db.properties)..where((p) => p.id.isIn(ids))).write(
      PropertiesCompanion(
        archivedAt: Value(now),
        updatedAtUtc: Value(now),
      ),
    );
  }

  /// Deletes the property in a transaction (`ON DELETE CASCADE`) and returns relative media paths.
  Future<List<String>> deletePropertyAndCollectMediaPaths(String id) {
    return db.transaction(() async {
      final mediaRows = await (db.select(db.propertyMedia)
            ..where((m) => m.propertyId.equals(id)))
          .get();
      final paths = mediaRows
          .expand((m) => <String>[m.relativePath, m.thumbnailPath])
          .where((p) => p.isNotEmpty)
          .toList();
      await (db.delete(db.properties)..where((p) => p.id.equals(id))).go();
      return paths;
    });
  }

  Stream<DashboardSummary> watchDashboardSummary() {
    final activePropsStream =
        watchActiveProperties(sortOrder: PropertySortOrder.newest);
    return activePropsStream.asyncMap((active) async {
      final customerCount = await db.customers.count().getSingle();
      final pendingReminders = await (db.select(db.reminders)
            ..where((r) => r.isDone.equals(false))
            ..orderBy([(r) => OrderingTerm.asc(r.dueDateUtc)])
            ..limit(3))
          .get();

      final agentSetting = await (db.select(db.appSettings)
            ..where((s) => s.settingKey.equals('agent_name')))
          .getSingleOrNull();
      final agentName = agentSetting?.settingValue.trim() ?? '';

      return DashboardSummary(
        agentName: agentName,
        totalCount: active.length,
        availableCount:
            active.where((p) => p.status == PropertyStatus.available).length,
        soldCount: active.where((p) => p.status == PropertyStatus.sold).length,
        shortlistedCount: active.where((p) => p.isShortlisted).length,
        customerCount: customerCount,
        recentProperties: active.take(3).toList(),
        upcomingReminders: pendingReminders
            .map(
              (r) => ReminderSummary(
                id: r.id,
                title: r.title,
                subtitle: [
                  DateFormat('dd MMM yyyy').format(r.dueDateUtc.toLocal()),
                  if (r.dueTime != null && r.dueTime!.isNotEmpty) r.dueTime!,
                ].join(' · '),
              ),
            )
            .toList(),
      );
    });
  }
}
