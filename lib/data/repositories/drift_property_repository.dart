import '../../core/errors/app_exception.dart';
import '../../core/utils/app_logger.dart';
import '../../domain/entities/property.dart';
import '../../domain/entities/property_enums.dart';
import '../../domain/repositories/property_repository.dart';
import '../daos/property_dao.dart';
import '../services/media_storage_service.dart';

/// Offline SQLite-backed implementation of [PropertyRepository].
class DriftPropertyRepository implements PropertyRepository {
  DriftPropertyRepository(
    this._dao, {
    MediaStorageService? storageService,
  }) : _storageService = storageService ?? MediaStorageService();

  final PropertyDao _dao;
  final MediaStorageService _storageService;

  @override
  Stream<List<PropertyEntity>> watchProperties({
    PropertyCategoryType? category,
    PropertySortOrder sortOrder = PropertySortOrder.newest,
    bool archivedOnly = false,
  }) {
    return _dao.watchActiveProperties(
      category: category,
      sortOrder: sortOrder,
      archivedOnly: archivedOnly,
    );
  }

  @override
  Stream<PropertyEntity?> watchPropertyById(String id) {
    return _dao.watchPropertyById(id);
  }

  @override
  Stream<DashboardSummary> watchDashboardSummary() {
    return _dao.watchDashboardSummary();
  }

  @override
  Future<PropertyEntity?> getPropertyById(String id) async {
    try {
      return await _dao.getPropertyById(id);
    } catch (e, st) {
      AppLogger.error('PropertyRepo', 'getPropertyById failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not load property record.', cause: e);
    }
  }

  @override
  Future<PropertyEntity> saveProperty(PropertyEntity property) async {
    try {
      return await _dao.savePropertyGraph(property);
    } catch (e, st) {
      AppLogger.error('PropertyRepo', 'saveProperty failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not save property record.', cause: e);
    }
  }

  @override
  Future<void> toggleFavorite(String id) async {
    try {
      await _dao.toggleFavorite(id);
    } catch (e, st) {
      AppLogger.error('PropertyRepo', 'toggleFavorite failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not update favourite flag.', cause: e);
    }
  }

  @override
  Future<void> toggleShortlisted(String id) async {
    try {
      await _dao.toggleShortlisted(id);
    } catch (e, st) {
      AppLogger.error('PropertyRepo', 'toggleShortlisted failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not update shortlist flag.', cause: e);
    }
  }

  @override
  Future<void> updateStatus(String id, PropertyStatus status) async {
    try {
      await _dao.updateStatus(id, status);
    } catch (e, st) {
      AppLogger.error('PropertyRepo', 'updateStatus failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not update property status.', cause: e);
    }
  }

  @override
  Future<PropertyEntity> duplicateProperty(String id) async {
    try {
      return await _dao.duplicateProperty(id);
    } catch (e, st) {
      AppLogger.error('PropertyRepo', 'duplicateProperty failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not duplicate property.', cause: e);
    }
  }

  @override
  Future<void> archiveProperties(List<String> ids) async {
    try {
      await _dao.archiveProperties(ids);
    } catch (e, st) {
      AppLogger.error('PropertyRepo', 'archiveProperties failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not archive properties.', cause: e);
    }
  }

  @override
  Future<void> unarchiveProperties(List<String> ids) async {
    try {
      await _dao.unarchiveProperties(ids);
    } catch (e, st) {
      AppLogger.error('PropertyRepo', 'unarchiveProperties failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not unarchive properties.', cause: e);
    }
  }

  @override
  Future<void> addPropertyNote(
    String propertyId,
    String text, {
    bool isPrivate = false,
  }) async {
    try {
      await _dao.addPropertyNote(propertyId, text, isPrivate: isPrivate);
    } catch (e, st) {
      AppLogger.error('PropertyRepo', 'addPropertyNote failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not save property note.', cause: e);
    }
  }

  @override
  Future<void> deletePropertyNote(String noteId) async {
    try {
      await _dao.deletePropertyNote(noteId);
    } catch (e, st) {
      AppLogger.error('PropertyRepo', 'deletePropertyNote failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not delete property note.', cause: e);
    }
  }

  @override
  Future<void> deleteProperty(String id) async {
    try {
      final relativePaths = await _dao.deletePropertyAndCollectMediaPaths(id);
      for (final rel in relativePaths) {
        try {
          await _storageService.deleteRelativeFile(rel);
        } catch (_) {
          // Ignore missing files or headless test bindings during cleanup.
        }
      }
    } catch (e, st) {
      AppLogger.error('PropertyRepo', 'deleteProperty failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not delete property.', cause: e);
    }
  }
}
