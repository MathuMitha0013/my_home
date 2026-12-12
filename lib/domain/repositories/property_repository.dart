import '../entities/property.dart';
import '../entities/property_enums.dart';

/// Repository contract for properties and dashboard summary.
///
/// Implemented in Stage 2A by `DemoPropertyRepository` and replaced in Stage 3 by Drift.
abstract interface class PropertyRepository {
  Stream<List<PropertyEntity>> watchProperties({
    PropertyCategoryType? category,
    PropertySortOrder sortOrder = PropertySortOrder.newest,
    bool archivedOnly = false,
  });

  Stream<PropertyEntity?> watchPropertyById(String id);

  Stream<DashboardSummary> watchDashboardSummary();

  Future<PropertyEntity?> getPropertyById(String id);

  Future<PropertyEntity> saveProperty(PropertyEntity property);

  Future<void> toggleFavorite(String id);

  Future<void> toggleShortlisted(String id);

  Future<void> updateStatus(String id, PropertyStatus status);

  Future<PropertyEntity> duplicateProperty(String id);

  Future<void> archiveProperties(List<String> ids);

  Future<void> unarchiveProperties(List<String> ids);

  Future<void> addPropertyNote(
    String propertyId,
    String text, {
    bool isPrivate = false,
  });

  Future<void> deletePropertyNote(String noteId);

  Future<void> deleteProperty(String id);
}
