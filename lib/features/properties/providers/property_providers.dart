import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/database_providers.dart';
import '../../../data/repositories/drift_property_repository.dart';
import '../../../domain/entities/property.dart';
import '../../../domain/entities/property_enums.dart';
import '../../../domain/repositories/property_repository.dart';
import '../../../domain/usecases/property_usecases.dart';

/// Repository provider backed by Drift SQLite (`Stage 3`).
final propertyRepositoryProvider = Provider<PropertyRepository>((ref) {
  return DriftPropertyRepository(ref.watch(propertyDaoProvider));
});

final watchPropertiesUseCaseProvider = Provider<WatchPropertiesUseCase>(
  (ref) => WatchPropertiesUseCase(ref.watch(propertyRepositoryProvider)),
);

final watchPropertyDetailUseCaseProvider = Provider<WatchPropertyDetailUseCase>(
  (ref) => WatchPropertyDetailUseCase(ref.watch(propertyRepositoryProvider)),
);

final watchDashboardSummaryUseCaseProvider =
    Provider<WatchDashboardSummaryUseCase>(
  (ref) => WatchDashboardSummaryUseCase(ref.watch(propertyRepositoryProvider)),
);

final getPropertyByIdUseCaseProvider = Provider<GetPropertyByIdUseCase>(
  (ref) => GetPropertyByIdUseCase(ref.watch(propertyRepositoryProvider)),
);

final savePropertyUseCaseProvider = Provider<SavePropertyUseCase>(
  (ref) => SavePropertyUseCase(ref.watch(propertyRepositoryProvider)),
);

final toggleFavoriteUseCaseProvider = Provider<ToggleFavoriteUseCase>(
  (ref) => ToggleFavoriteUseCase(ref.watch(propertyRepositoryProvider)),
);

final toggleShortlistedUseCaseProvider = Provider<ToggleShortlistedUseCase>(
  (ref) => ToggleShortlistedUseCase(ref.watch(propertyRepositoryProvider)),
);

final updatePropertyStatusUseCaseProvider =
    Provider<UpdatePropertyStatusUseCase>(
  (ref) => UpdatePropertyStatusUseCase(ref.watch(propertyRepositoryProvider)),
);

final duplicatePropertyUseCaseProvider = Provider<DuplicatePropertyUseCase>(
  (ref) => DuplicatePropertyUseCase(ref.watch(propertyRepositoryProvider)),
);

final archivePropertiesUseCaseProvider = Provider<ArchivePropertiesUseCase>(
  (ref) => ArchivePropertiesUseCase(ref.watch(propertyRepositoryProvider)),
);

final unarchivePropertiesUseCaseProvider = Provider<UnarchivePropertiesUseCase>(
  (ref) => UnarchivePropertiesUseCase(ref.watch(propertyRepositoryProvider)),
);

final addPropertyNoteUseCaseProvider = Provider<AddPropertyNoteUseCase>(
  (ref) => AddPropertyNoteUseCase(ref.watch(propertyRepositoryProvider)),
);

final deletePropertyNoteUseCaseProvider = Provider<DeletePropertyNoteUseCase>(
  (ref) => DeletePropertyNoteUseCase(ref.watch(propertyRepositoryProvider)),
);

final deletePropertyUseCaseProvider = Provider<DeletePropertyUseCase>(
  (ref) => DeletePropertyUseCase(ref.watch(propertyRepositoryProvider)),
);

class SelectedCategoryFilterNotifier extends Notifier<PropertyCategoryType?> {
  @override
  PropertyCategoryType? build() => null;

  void select(PropertyCategoryType? category) => state = category;
}

final selectedCategoryFilterProvider =
    NotifierProvider<SelectedCategoryFilterNotifier, PropertyCategoryType?>(
  SelectedCategoryFilterNotifier.new,
);

class PropertySortOrderNotifier extends Notifier<PropertySortOrder> {
  @override
  PropertySortOrder build() => PropertySortOrder.newest;

  void select(PropertySortOrder order) => state = order;
}

final propertySortOrderProvider =
    NotifierProvider<PropertySortOrderNotifier, PropertySortOrder>(
  PropertySortOrderNotifier.new,
);

class PropertyGridModeNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void toggle() => state = !state;
}

final propertyGridModeProvider =
    NotifierProvider<PropertyGridModeNotifier, bool>(
  PropertyGridModeNotifier.new,
);

class ShowArchivedPropertiesNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void setShowArchived(bool value) => state = value;
  void toggle() => state = !state;
}

final showArchivedPropertiesProvider =
    NotifierProvider<ShowArchivedPropertiesNotifier, bool>(
  ShowArchivedPropertiesNotifier.new,
);

final dashboardSummaryProvider = StreamProvider<DashboardSummary>((ref) {
  return ref.watch(watchDashboardSummaryUseCaseProvider)();
});

final propertiesListProvider = StreamProvider<List<PropertyEntity>>((ref) {
  final category = ref.watch(selectedCategoryFilterProvider);
  final sortOrder = ref.watch(propertySortOrderProvider);
  final archivedOnly = ref.watch(showArchivedPropertiesProvider);
  return ref.watch(watchPropertiesUseCaseProvider)(
    category: category,
    sortOrder: sortOrder,
    archivedOnly: archivedOnly,
  );
});

final propertyDetailProvider =
    StreamProvider.family<PropertyEntity?, String>((ref, id) {
  return ref.watch(watchPropertyDetailUseCaseProvider)(id);
});
