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
    this.statuses = const <PropertyStatus>[],
    this.minPricePaise,
    this.maxPricePaise,
  });

  static const PropertyFilterCriteria empty = PropertyFilterCriteria();

  final List<PropertyCategoryType> categories;
  final List<String> districts;
  final List<PropertyStatus> statuses;
  final int? minPricePaise;
  final int? maxPricePaise;

  bool get hasPriceFilter =>
      (minPricePaise != null && minPricePaise! > 0) ||
      (maxPricePaise != null && maxPricePaise! > 0);

  int get activeFilterCount =>
      categories.length +
      districts.length +
      statuses.length +
      (hasPriceFilter ? 1 : 0);

  bool get isEmpty => activeFilterCount == 0;

  PropertyFilterCriteria copyWith({
    List<PropertyCategoryType>? categories,
    List<String>? districts,
    List<PropertyStatus>? statuses,
    int? Function()? minPricePaise,
    int? Function()? maxPricePaise,
  }) {
    return PropertyFilterCriteria(
      categories: categories ?? this.categories,
      districts: districts ?? this.districts,
      statuses: statuses ?? this.statuses,
      minPricePaise:
          minPricePaise != null ? minPricePaise() : this.minPricePaise,
      maxPricePaise:
          maxPricePaise != null ? maxPricePaise() : this.maxPricePaise,
    );
  }
}

/// Pure property search, filter, sort, and comparison calculator.
class PropertySearchService {
  const PropertySearchService();

  static const int maxCompareCount = 5;
  static const int minCompareCount = 2;

  /// Filters and sorts [properties] matching all whitespace-separated query tokens and [filters].
  List<PropertyEntity> search({
    required List<PropertyEntity> properties,
    required String query,
    required PropertyFilterCriteria filters,
    required PropertySortOrder sortOrder,
  }) {
    final tokens = query
        .trim()
        .toLowerCase()
        .split(RegExp(r'\s+'))
        .where((t) => t.isNotEmpty)
        .toList();

    final distSet = filters.districts.map((d) => d.trim().toLowerCase()).toSet();

    final matches = properties.where((p) {
      if (p.isArchived) return false;

      if (tokens.isNotEmpty) {
        final searchable = <String>[
          p.code,
          p.name,
          p.village,
          p.taluk,
          p.district,
          p.category.name,
          _categoryWords(p.category),
          p.ownerName,
          p.ownerPhone,
          p.surveyNumber,
          (p.askingPricePaise ~/ 100).toString(),
          AreaConverter.formatUnitValue(p.effectiveAreaSqFtX100, p.primaryUnit),
        ].join(' ').toLowerCase();

        for (final token in tokens) {
          if (!searchable.contains(token)) return false;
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

      return true;
    }).toList();

    switch (sortOrder) {
      case PropertySortOrder.newest:
        matches.sort((a, b) => b.createdAtUtc.compareTo(a.createdAtUtc));
      case PropertySortOrder.priceLowToHigh:
        matches.sort((a, b) => a.askingPricePaise.compareTo(b.askingPricePaise));
      case PropertySortOrder.priceHighToLow:
        matches.sort((a, b) => b.askingPricePaise.compareTo(a.askingPricePaise));
      case PropertySortOrder.areaLargeToSmall:
        matches.sort(
          (a, b) => b.effectiveAreaSqFtX100.compareTo(a.effectiveAreaSqFtX100),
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

    return PropertyComparisonMetrics(
      items: items,
      pricePerSqFtPaise: perSqFt,
      verifiedDocsCount: docCounts,
      minPricePaise: items.map((p) => p.askingPricePaise).reduce(math.min),
      minPricePerSqFtPaise: perSqFt.reduce(math.min),
      maxAreaSqFtX100:
          items.map((p) => p.effectiveAreaSqFtX100).reduce(math.max),
      maxVerifiedDocs: docCounts.reduce(math.max),
    );
  }

  final List<PropertyEntity> items;
  final List<int> pricePerSqFtPaise;
  final List<int> verifiedDocsCount;
  final int minPricePaise;
  final int minPricePerSqFtPaise;
  final int maxAreaSqFtX100;
  final int maxVerifiedDocs;
}
