import '../entities/media.dart';

/// Repository contract for property photos, videos, and PDF documents.
abstract class MediaRepository {
  /// Streams grouped photos, videos, and documents for [propertyId].
  Stream<PropertyMediaBundle> watchMediaForProperty(String propertyId);

  /// Persists imported media items for [propertyId].
  Future<void> addMediaItems(String propertyId, List<PropertyMediaItem> items);

  /// Promotes [mediaId] as cover photo (first photo in the gallery).
  Future<void> setCoverPhoto(String propertyId, String mediaId);

  /// Updates the user caption or document label on a media item.
  Future<void> updateCaption(String propertyId, String mediaId, String caption);

  /// Removes a media record and any backing app-private files.
  Future<void> deleteMediaItem(String propertyId, String mediaId);

  /// Relinks a missing media record to a newly picked local path.
  Future<void> relinkMissingFile({
    required String propertyId,
    required String mediaId,
    required String relativePath,
    required int sizeBytes,
    String? fileName,
  });
}
