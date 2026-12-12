import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/database_providers.dart';
import '../../../domain/entities/property.dart';
import '../../../domain/entities/property_enums.dart';
import '../../../domain/services/property_search_service.dart';
import '../../properties/providers/property_providers.dart';

final propertySearchServiceProvider = Provider<PropertySearchService>(
  (_) => const PropertySearchService(),
);

class SearchQueryNotifier extends Notifier<String> {
  @override
  String build() => '';

  void setQuery(String value) => state = value;

  void clear() => state = '';
}

final searchQueryProvider = NotifierProvider<SearchQueryNotifier, String>(
  SearchQueryNotifier.new,
);

class SearchFiltersNotifier extends Notifier<PropertyFilterCriteria> {
  @override
  PropertyFilterCriteria build() => PropertyFilterCriteria.empty;

  void setFilters(PropertyFilterCriteria value) => state = value;

  void removeCategory(PropertyCategoryType cat) {
    state = state.copyWith(
      categories: state.categories.where((c) => c != cat).toList(),
    );
  }

  void removeDistrict(String dist) {
    state = state.copyWith(
      districts: state.districts.where((d) => d != dist).toList(),
    );
  }

  void removeStatus(PropertyStatus status) {
    state = state.copyWith(
      statuses: state.statuses.where((s) => s != status).toList(),
    );
  }

  void clearPrice() {
    state = state.copyWith(
      minPricePaise: () => null,
      maxPricePaise: () => null,
    );
  }

  void clearArea() {
    state = state.copyWith(
      minAreaSqFtX100: () => null,
      maxAreaSqFtX100: () => null,
    );
  }

  void removeFacing(PropertyFacing facing) {
    state = state.copyWith(
      facings: state.facings.where((f) => f != facing).toList(),
    );
  }

  void clearLocationQuery() {
    state = state.copyWith(locationQuery: '');
  }

  void clearBankLoanOnly() {
    state = state.copyWith(bankLoanOnly: false);
  }

  void clearLegalDocsOnly() {
    state = state.copyWith(legalDocsAvailableOnly: false);
  }

  void clearDateRange() {
    state = state.copyWith(
      addedFromUtc: () => null,
      addedToUtc: () => null,
    );
  }

  void resetAll() => state = PropertyFilterCriteria.empty;
}

final searchFiltersProvider =
    NotifierProvider<SearchFiltersNotifier, PropertyFilterCriteria>(
  SearchFiltersNotifier.new,
);

class SearchSortOrderNotifier extends Notifier<PropertySortOrder> {
  @override
  PropertySortOrder build() => PropertySortOrder.newest;

  void select(PropertySortOrder order) => state = order;
}

final searchSortOrderProvider =
    NotifierProvider<SearchSortOrderNotifier, PropertySortOrder>(
  SearchSortOrderNotifier.new,
);

class RecentSearchesNotifier extends Notifier<List<String>> {
  StreamSubscription<List<String>>? _sub;

  @override
  List<String> build() {
    final dao = ref.watch(searchAndSettingsDaoProvider);
    _sub?.cancel();
    _sub = dao.watchRecentSearches().listen((items) {
      state = items;
    });
    ref.onDispose(() => _sub?.cancel());
    return const <String>[];
  }

  void addQuery(String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;
    final next = <String>[
      trimmed,
      ...state.where((q) => q.toLowerCase() != trimmed.toLowerCase()),
    ];
    state = next.take(6).toList();
    unawaited(ref.read(searchAndSettingsDaoProvider).addRecentSearch(trimmed));
  }

  void removeAt(int index) {
    if (index < 0 || index >= state.length) return;
    final copy = List<String>.from(state);
    final removed = copy.removeAt(index);
    state = copy;
    unawaited(
      ref.read(searchAndSettingsDaoProvider).removeRecentSearch(removed),
    );
  }

  void clearAll() {
    state = const <String>[];
    unawaited(ref.read(searchAndSettingsDaoProvider).clearRecentSearches());
  }
}

final recentSearchesProvider =
    NotifierProvider<RecentSearchesNotifier, List<String>>(
  RecentSearchesNotifier.new,
);

/// Selected property IDs for side-by-side comparison (2..5 items).
class CompareSelectionNotifier extends Notifier<List<String>> {
  @override
  List<String> build() => const <String>[];

  /// Toggles [propertyId]. Returns `false` if blocked by the 5-property limit.
  bool toggle(String propertyId) {
    if (state.contains(propertyId)) {
      state = state.where((id) => id != propertyId).toList();
      return true;
    }
    if (state.length >= PropertySearchService.maxCompareCount) {
      return false;
    }
    state = <String>[...state, propertyId];
    return true;
  }

  void setAll(Iterable<String> ids) {
    state = ids.take(PropertySearchService.maxCompareCount).toList();
  }

  void remove(String propertyId) {
    state = state.where((id) => id != propertyId).toList();
  }

  void clear() => state = const <String>[];
}

final compareSelectionProvider =
    NotifierProvider<CompareSelectionNotifier, List<String>>(
  CompareSelectionNotifier.new,
);

/// Queries SQLite `property_search_fts` for BM25-ranked property IDs.
final searchFtsIdsProvider =
    FutureProvider.family<Set<String>?, String>((ref, query) async {
  final trimmed = query.trim();
  if (trimmed.isEmpty) return null;
  final dao = ref.read(searchAndSettingsDaoProvider);
  final ids = await dao.searchPropertyIdsFts(trimmed, limit: 1000);
  return ids.toSet();
});

/// Filtered & sorted search results computed from SQLite FTS5 + active properties.
final searchResultsProvider = Provider<AsyncValue<List<PropertyEntity>>>((ref) {
  final allAsync = ref.watch(propertiesListProvider);
  final query = ref.watch(searchQueryProvider);
  final filters = ref.watch(searchFiltersProvider);
  final sortOrder = ref.watch(searchSortOrderProvider);
  final service = ref.watch(propertySearchServiceProvider);
  final ftsIds = ref.watch(searchFtsIdsProvider(query)).asData?.value;

  return allAsync.whenData(
    (items) => service.search(
      properties: items,
      query: query,
      filters: filters,
      sortOrder: sortOrder,
      ftsMatchedIds: ftsIds,
    ),
  );
});

/// Properties selected for comparison in selection order.
final comparedPropertiesProvider = Provider<List<PropertyEntity>>((ref) {
  final selectedIds = ref.watch(compareSelectionProvider);
  final all =
      ref.watch(propertiesListProvider).asData?.value ?? const <PropertyEntity>[];
  final byId = <String, PropertyEntity>{for (final p in all) p.id: p};
  return selectedIds
      .map((id) => byId[id])
      .whereType<PropertyEntity>()
      .toList();
});
