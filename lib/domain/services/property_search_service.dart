import 'dart:math' as math;

import 'package:flutter/foundation.dart';

import '../../core/utils/area_converter.dart';
import '../entities/property.dart';
import '../entities/property_enums.dart';

/// Multi-criteria search filter criteria for properties.
@immutable
class PropertyFilterCriteria {
  const PropertyFilterCriteria({
    this.categories = const <PropertyCategoryType>[],
    this.districts = const <String>[],
    this.locationQuery = '',
    this.statuses = const <PropertyStatus>[],
    this.minPricePaise,
    this.maxPricePaise,
    this.minAreaSqFtX100,
    this.maxAreaSqFtX100,
    this.areaUnit = AreaUnit.sqft,
    this.facings = const <PropertyFacing>[],
    this.bankLoanOnly = false,
    this.legalDocsAvailableOnly = false,
    this.addedFromUtc,
    this.addedToUtc,
  });

  static const PropertyFilterCriteria empty = PropertyFilterCriteria();

  final List<PropertyCategoryType> categories;
  final List<String> districts;
  final String locationQuery;
  final List<PropertyStatus> statuses;
  final int? minPricePaise;
  final int? maxPricePaise;
  final int? minAreaSqFtX100;
  final int? maxAreaSqFtX100;
  final AreaUnit areaUnit;
  final List<PropertyFacing> facings;
  final bool bankLoanOnly;
  final bool legalDocsAvailableOnly;
  final DateTime? addedFromUtc;
  final DateTime? addedToUtc;

  bool get hasPriceFilter =>
      (minPricePaise != null && minPricePaise! > 0) ||
      (maxPricePaise != null && maxPricePaise! > 0);

  bool get hasAreaFilter =>
      (minAreaSqFtX100 != null && minAreaSqFtX100! > 0) ||
      (maxAreaSqFtX100 != null && maxAreaSqFtX100! > 0);

  bool get hasDateFilter => addedFromUtc != null || addedToUtc != null;

  bool get hasLocationQuery => locationQuery.trim().isNotEmpty;

  int get activeFilterCount =>
      categories.length +
      districts.length +
      statuses.length +
      facings.length +
      (hasLocationQuery ? 1 : 0) +
      (hasPriceFilter ? 1 : 0) +
      (hasAreaFilter ? 1 : 0) +
      (bankLoanOnly ? 1 : 0) +
      (legalDocsAvailableOnly ? 1 : 0) +
      (hasDateFilter ? 1 : 0);

  bool get isEmpty => activeFilterCount == 0;

  PropertyFilterCriteria copyWith({
    List<PropertyCategoryType>? categories,
    List<String>? districts,
    String? locationQuery,
    List<PropertyStatus>? statuses,
    int? Function()? minPricePaise,
    int? Function()? maxPricePaise,
    int? Function()? minAreaSqFtX100,
    int? Function()? maxAreaSqFtX100,
    AreaUnit? areaUnit,
    List<PropertyFacing>? facings,
    bool? bankLoanOnly,
    bool? legalDocsAvailableOnly,
    DateTime? Function()? addedFromUtc,
    DateTime? Function()? addedToUtc,
  }) {
    return PropertyFilterCriteria(
      categories: categories ?? this.categories,
      districts: districts ?? this.districts,
      locationQuery: locationQuery ?? this.locationQuery,
      statuses: statuses ?? this.statuses,
      minPricePaise:
          minPricePaise != null ? minPricePaise() : this.minPricePaise,
      maxPricePaise:
          maxPricePaise != null ? maxPricePaise() : this.maxPricePaise,
      minAreaSqFtX100:
          minAreaSqFtX100 != null ? minAreaSqFtX100() : this.minAreaSqFtX100,
      maxAreaSqFtX100:
          maxAreaSqFtX100 != null ? maxAreaSqFtX100() : this.maxAreaSqFtX100,
      areaUnit: areaUnit ?? this.areaUnit,
      facings: facings ?? this.facings,
      bankLoanOnly: bankLoanOnly ?? this.bankLoanOnly,
      legalDocsAvailableOnly:
          legalDocsAvailableOnly ?? this.legalDocsAvailableOnly,
      addedFromUtc:
          addedFromUtc != null ? addedFromUtc() : this.addedFromUtc,
      addedToUtc: addedToUtc != null ? addedToUtc() : this.addedToUtc,
    );
  }
}

/// Pure property search, filter, sort, and comparison calculator.
class PropertySearchService {
  const PropertySearchService();

  static const int maxCompareCount = 5;
  static const int minCompareCount = 2;

  /// Filters and sorts [properties] matching all whitespace-separated query tokens and [filters].
  ///
  /// When [ftsMatchedIds] is supplied from SQLite `property_search_fts`, matches in FTS5
  /// are accepted directly alongside indexed numeric/text attribute matches.
  List<PropertyEntity> search({
    required List<PropertyEntity> properties,
    required String query,
    required PropertyFilterCriteria filters,
    required PropertySortOrder sortOrder,
    Set<String>? ftsMatchedIds,
  }) {
    final tokens = query
        .trim()
        .toLowerCase()
        .split(RegExp(r'\s+'))
        .where((t) => t.isNotEmpty)
        .toList();

    final distSet = filters.districts.map((d) => d.trim().toLowerCase()).toSet();
    final locQ = filters.locationQuery.trim().toLowerCase();

    final matches = properties.where((p) {
      if (p.isArchived) return false;

      if (tokens.isNotEmpty) {
        final ftsHit = ftsMatchedIds != null && ftsMatchedIds.contains(p.id);
        if (!ftsHit) {
          final searchable = <String>[
            p.code,
            p.name,
            p.village,
            p.taluk,
            p.district,
            p.city,
            p.streetArea,
            p.landmark,
            p.category.name,
            _categoryWords(p.category),
            p.ownerName,
            p.ownerPhone,
            p.surveyNumber,
            p.description,
            p.internalRemarks,
            p.notes.map((n) => n.text).join(' '),
            (p.askingPricePaise ~/ 100).toString(),
            AreaConverter.formatUnitValue(p.effectiveAreaSqFtX100, p.primaryUnit),
          ].join(' ').toLowerCase();

          for (final token in tokens) {
            if (!searchable.contains(token)) return false;
          }
        }
      }

      if (filters.categories.isNotEmpty &&
          !filters.categories.contains(p.category)) {
        return false;
      }

      if (distSet.isNotEmpty &&
          !distSet.contains(p.district.trim().toLowerCase())) {
        return false;
      }

      if (locQ.isNotEmpty) {
        final locBlob =
            '${p.village} ${p.city} ${p.taluk} ${p.streetArea} ${p.district}'
                .toLowerCase();
        if (!locBlob.contains(locQ)) return false;
      }

      if (filters.statuses.isNotEmpty && !filters.statuses.contains(p.status)) {
        return false;
      }

      if (filters.minPricePaise != null &&
          filters.minPricePaise! > 0 &&
          p.askingPricePaise < filters.minPricePaise!) {
        return false;
      }

      if (filters.maxPricePaise != null &&
          filters.maxPricePaise! > 0 &&
          p.askingPricePaise > filters.maxPricePaise!) {
        return false;
      }

      final area = p.effectiveAreaSqFtX100;
      if (filters.minAreaSqFtX100 != null &&
          filters.minAreaSqFtX100! > 0 &&
          area < filters.minAreaSqFtX100!) {
        return false;
      }

      if (filters.maxAreaSqFtX100 != null &&
          filters.maxAreaSqFtX100! > 0 &&
          area > filters.maxAreaSqFtX100!) {
        return false;
      }

      if (filters.facings.isNotEmpty && !filters.facings.contains(p.facing)) {
        return false;
      }

      if (filters.bankLoanOnly && !p.bankLoanAvailable) {
        return false;
      }

      if (filters.legalDocsAvailableOnly) {
        final hasLegalDocs = p.documents.values.any(
          (d) => d == DocumentStatus.verified || d == DocumentStatus.available,
        );
        if (!hasLegalDocs) return false;
      }

      if (filters.addedFromUtc != null &&
          p.createdAtUtc.isBefore(filters.addedFromUtc!)) {
        return false;
      }

      if (filters.addedToUtc != null &&
          p.createdAtUtc.isAfter(filters.addedToUtc!)) {
        return false;
      }

      return true;
    }).toList();

    switch (sortOrder) {
      case PropertySortOrder.newest:
        matches.sort((a, b) => b.createdAtUtc.compareTo(a.createdAtUtc));
      case PropertySortOrder.oldest:
        matches.sort((a, b) => a.createdAtUtc.compareTo(b.createdAtUtc));
      case PropertySortOrder.priceLowToHigh:
        matches.sort((a, b) => a.askingPricePaise.compareTo(b.askingPricePaise));
      case PropertySortOrder.priceHighToLow:
        matches.sort((a, b) => b.askingPricePaise.compareTo(a.askingPricePaise));
      case PropertySortOrder.areaLargeToSmall:
        matches.sort(
          (a, b) => b.effectiveAreaSqFtX100.compareTo(a.effectiveAreaSqFtX100),
        );
      case PropertySortOrder.nameAscending:
        matches.sort(
          (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
        );
    }

    return matches;
  }

  static String _categoryWords(PropertyCategoryType cat) {
    return switch (cat) {
      PropertyCategoryType.land => 'land agricultural',
      PropertyCategoryType.plots => 'plots layout',
      PropertyCategoryType.houses => 'independent houses house',
      PropertyCategoryType.apartments => 'apartments flat',
      PropertyCategoryType.rentals => 'rental houses rent',
      PropertyCategoryType.commercial => 'commercial shop office',
      PropertyCategoryType.custom => 'custom',
    };
  }
}

/// Metrics & best-value highlights across 2–5 compared properties.
@immutable
class PropertyComparisonMetrics {
  const PropertyComparisonMetrics({
    required this.items,
    required this.pricePerSqFtPaise,
    required this.verifiedDocsCount,
    required this.waterAvailable,
    required this.electricityAvailable,
    required this.minPricePaise,
    required this.minPricePerSqFtPaise,
    required this.maxAreaSqFtX100,
    required this.maxVerifiedDocs,
  });

  factory PropertyComparisonMetrics.compute(List<PropertyEntity> items) {
    if (items.isEmpty) {
      return const PropertyComparisonMetrics(
        items: <PropertyEntity>[],
        pricePerSqFtPaise: <int>[],
        verifiedDocsCount: <int>[],
        waterAvailable: <bool>[],
        electricityAvailable: <bool>[],
        minPricePaise: 0,
        minPricePerSqFtPaise: 0,
        maxAreaSqFtX100: 0,
        maxVerifiedDocs: 0,
      );
    }

    final perSqFt = items.map((p) {
      final sqFt = AreaConverter.fromCanonical(
        p.effectiveAreaSqFtX100,
        AreaUnit.sqft,
      );
      if (sqFt <= 0) return p.askingPricePaise;
      return (p.askingPricePaise / sqFt).round();
    }).toList();

    final docCounts = items.map((p) {
      return p.documents.values
          .where(
            (d) =>
                d == DocumentStatus.verified || d == DocumentStatus.available,
          )
          .length;
    }).toList();

    bool hasUtility(PropertyEntity p, List<String> keywords) {
      final joined =
          '${p.facilities.join(' ')} ${p.description} ${p.internalRemarks}'
              .toLowerCase();
      return keywords.any(joined.contains);
    }

    final water = items
        .map((p) => hasUtility(p, const ['water', 'borewell', 'well']))
        .toList();
    final electricity = items
        .map((p) => hasUtility(p, const ['electricity', 'eb', 'power']))
        .toList();

    return PropertyComparisonMetrics(
      items: items,
      pricePerSqFtPaise: perSqFt,
      verifiedDocsCount: docCounts,
      waterAvailable: water,
      electricityAvailable: electricity,
      minPricePaise: items.map((p) => p.askingPricePaise).reduce(math.min),
      minPricePerSqFtPaise: perSqFt.reduce(math.min),
      maxAreaSqFtX100:
          items.map((p) => p.effectiveAreaSqFtX100).reduce(math.max),
      maxVerifiedDocs: docCounts.reduce(math.max),
    );
  }

  /// Returns `true` when values across columns are not all identical.
  static bool valuesDiffer(List<String> values) =>
      values.length > 1 && values.toSet().length > 1;

  final List<PropertyEntity> items;
  final List<int> pricePerSqFtPaise;
  final List<int> verifiedDocsCount;
  final List<bool> waterAvailable;
  final List<bool> electricityAvailable;
  final int minPricePaise;
  final int minPricePerSqFtPaise;
  final int maxAreaSqFtX100;
  final int maxVerifiedDocs;
}
