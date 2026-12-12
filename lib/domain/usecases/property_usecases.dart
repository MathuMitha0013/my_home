import '../entities/property.dart';
import '../entities/property_enums.dart';
import '../repositories/property_repository.dart';

class WatchPropertiesUseCase {
  const WatchPropertiesUseCase(this._repository);
  final PropertyRepository _repository;

  Stream<List<PropertyEntity>> call({
    PropertyCategoryType? category,
    PropertySortOrder sortOrder = PropertySortOrder.newest,
    bool archivedOnly = false,
  }) =>
      _repository.watchProperties(
        category: category,
        sortOrder: sortOrder,
        archivedOnly: archivedOnly,
      );
}

class WatchPropertyDetailUseCase {
  const WatchPropertyDetailUseCase(this._repository);
  final PropertyRepository _repository;

  Stream<PropertyEntity?> call(String id) => _repository.watchPropertyById(id);
}

class WatchDashboardSummaryUseCase {
  const WatchDashboardSummaryUseCase(this._repository);
  final PropertyRepository _repository;

  Stream<DashboardSummary> call() => _repository.watchDashboardSummary();
}

class GetPropertyByIdUseCase {
  const GetPropertyByIdUseCase(this._repository);
  final PropertyRepository _repository;

  Future<PropertyEntity?> call(String id) => _repository.getPropertyById(id);
}

class SavePropertyUseCase {
  const SavePropertyUseCase(this._repository);
  final PropertyRepository _repository;

  Future<PropertyEntity> call(PropertyEntity property) =>
      _repository.saveProperty(property);
}

class ToggleFavoriteUseCase {
  const ToggleFavoriteUseCase(this._repository);
  final PropertyRepository _repository;

  Future<void> call(String id) => _repository.toggleFavorite(id);
}

class ToggleShortlistedUseCase {
  const ToggleShortlistedUseCase(this._repository);
  final PropertyRepository _repository;

  Future<void> call(String id) => _repository.toggleShortlisted(id);
}

class UpdatePropertyStatusUseCase {
  const UpdatePropertyStatusUseCase(this._repository);
  final PropertyRepository _repository;

  Future<void> call(String id, PropertyStatus status) =>
      _repository.updateStatus(id, status);
}

class DuplicatePropertyUseCase {
  const DuplicatePropertyUseCase(this._repository);
  final PropertyRepository _repository;

  Future<PropertyEntity> call(String id) => _repository.duplicateProperty(id);
}

class ArchivePropertiesUseCase {
  const ArchivePropertiesUseCase(this._repository);
  final PropertyRepository _repository;

  Future<void> call(List<String> ids) => _repository.archiveProperties(ids);
}

class UnarchivePropertiesUseCase {
  const UnarchivePropertiesUseCase(this._repository);
  final PropertyRepository _repository;

  Future<void> call(List<String> ids) => _repository.unarchiveProperties(ids);
}

class AddPropertyNoteUseCase {
  const AddPropertyNoteUseCase(this._repository);
  final PropertyRepository _repository;

  Future<void> call(
    String propertyId,
    String text, {
    bool isPrivate = false,
  }) =>
      _repository.addPropertyNote(propertyId, text, isPrivate: isPrivate);
}

class DeletePropertyNoteUseCase {
  const DeletePropertyNoteUseCase(this._repository);
  final PropertyRepository _repository;

  Future<void> call(String noteId) => _repository.deletePropertyNote(noteId);
}

class DeletePropertyUseCase {
  const DeletePropertyUseCase(this._repository);
  final PropertyRepository _repository;

  Future<void> call(String id) => _repository.deleteProperty(id);
}
